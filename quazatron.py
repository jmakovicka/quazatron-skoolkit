# SkoolKit HTML writer extension for Quazatron (Hewson Consultants, 1986)
# Provides custom graphic extractors, 3D isometric & 2D level map renderers,
# font/text-encoding decoders, and droid/component/lift/SFX reference tables.

import html
from skoolkit.graphics import Frame, Udg
from skoolkit.skoolhtml import HtmlWriter


# Custom Quazatron text encoding decoder (bytes in $00..$28, $67, $FF)
def decode_quazatron_bytes(bs, keep_newline=False):
    out = []
    i = 0
    n = len(bs)
    while i < n:
        b = bs[i]
        if 0x00 <= b <= 0x09:
            out.append(chr(ord('0') + b))
        elif 0x0A <= b <= 0x23:
            out.append(chr(ord('A') + (b - 0x0A)))
            # Wide glyphs M ($16 $26) and W ($20 $28) use two 8x8 cells
            if (b == 0x16 and i + 1 < n and bs[i + 1] == 0x26) or \
               (b == 0x20 and i + 1 < n and bs[i + 1] == 0x28):
                i += 1
        elif b == 0x24:
            out.append('.')
        elif b == 0x25:
            out.append(' ')
        elif b == 0x27:
            out.append('[NODE]')
        elif b == 0x67:
            out.append('-')
        elif b == 0xFF:
            out.append('\n' if keep_newline else ' / ')
        else:
            out.append(f'[${b:02X}]')
        i += 1
    return ''.join(out)


def _decode_sprite_strips(mem, addr):
    cnt = mem[addr]
    if cnt == 0 or cnt > 20:
        return []
    p = addr + 1
    strips = []
    for _ in range(cnt):
        if p + 3 > 65536:
            break
        xo = mem[p]
        p += 1
        if xo >= 128:
            xo -= 256
        yo = mem[p]
        p += 1
        if yo >= 128:
            yo -= 256
        fh = mem[p]
        p += 1
        mode = 'AND' if (fh & 0x80) else ('COPY' if (fh & 0x40) else 'OR')
        h = fh & 0x3F
        data = list(mem[p:p + h])
        p += h
        strips.append((xo, yo, mode, data))
    return strips


def _render_strips_to_udgs(strips, cw, ch, ox, oy, attr=0x70, arch_tile=False):
    w, h = cw * 8, ch * 8
    if arch_tile:
        # Architectural tiles ($9603) are composited by $BE38 onto a solid ink ($FF = 1)
        # canvas: AND clears bits to lit paper (0), OR sets bits back to ink (1).
        # Compositing on bg=1 first preserves all AND geometry in mixed OR+AND tiles
        # (ramps #35-#36, computer terminals #40-#41), then inverting displays them as
        # dark ink on bright yellow/cyan cells to match the rest of Graphics.html.
        pix = [[1] * w for _ in range(h)]
        for xo, yo, mode, data in strips:
            for r, byte in enumerate(data):
                y = oy + yo + r
                if not (0 <= y < h):
                    continue
                for bit in range(8):
                    x = ox + xo + bit
                    if not (0 <= x < w):
                        continue
                    b = (byte >> (7 - bit)) & 1
                    if mode == 'AND':
                        if b:
                            pix[y][x] = 0
                    elif mode == 'OR':
                        if b:
                            pix[y][x] = 1
                    else:
                        pix[y][x] = b
        pix = [[1 - p for p in row] for row in pix]
    else:
        all_and = strips and all(m == 'AND' for _, _, m, _ in strips)
        pix = [[0] * w for _ in range(h)]
        for xo, yo, mode, data in strips:
            for r, byte in enumerate(data):
                y = oy + yo + r
                if not (0 <= y < h):
                    continue
                for bit in range(8):
                    x = ox + xo + bit
                    if not (0 <= x < w):
                        continue
                    b = (byte >> (7 - bit)) & 1
                    if all_and:
                        if b:
                            pix[y][x] = 1
                    elif mode == 'AND':
                        if b:
                            pix[y][x] = 0
                    elif mode == 'OR':
                        if b:
                            pix[y][x] = 1
                    else:
                        pix[y][x] = b
    udgs = []
    for cy in range(ch):
        row = []
        for cx in range(cw):
            udata = []
            for py in range(8):
                byte = 0
                for px in range(8):
                    if pix[cy * 8 + py][cx * 8 + px]:
                        byte |= (0x80 >> px)
                udata.append(byte)
            row.append(Udg(attr, udata))
        udgs.append(row)
    return udgs


class QuazatronHtmlWriter(HtmlWriter):
    def _font_udg(self, glyph_idx, attr=0x47):
        base = 0x6DF9 + glyph_idx * 8
        return Udg(attr, list(self.snapshot[base:base + 8]))

    def _get_dictionary(self):
        mem = self.snapshot
        words = []
        a = 0x77C0
        while a < 0x7E9C:
            l = mem[a]
            raw = list(mem[a + 1:a + 1 + l])
            words.append((len(words) + 1, a, l, raw, decode_quazatron_bytes(raw)))
            a += 1 + l
        return words

    def _get_sentences(self):
        mem = self.snapshot
        words = {idx: txt for idx, _, _, _, txt in self._get_dictionary()}
        sentences = []
        a = 0x73B9
        idx = 1
        while a < 0x772C:
            cnt = mem[a]
            toks = list(mem[a + 1:a + 1 + cnt])
            parts = []
            cur = []
            for t in toks:
                if t == 0x45:
                    parts.append(' '.join(cur))
                    cur = []
                else:
                    cur.append(words.get(t, f'[${t:02X}]'))
            if cur:
                parts.append(' '.join(cur))
            sentences.append((idx, a, cnt, toks, ' / '.join(parts)))
            a += 1 + cnt
            idx += 1
        return sentences

    def _get_droid_name(self, droid_idx):
        mem = self.snapshot
        words = {idx: txt for idx, _, _, _, txt in self._get_dictionary()}
        if droid_idx == 0:
            return ('KLP2', 'MEKNOTECH KLP 2')
        b0 = mem[0x6BBE + droid_idx * 2]
        b1 = mem[0x6BBE + droid_idx * 2 + 1]
        c0 = mem[0xBA6D + (b0 - 0x7A)] if 0x7A <= b0 < 0x90 else b0
        c1 = mem[0xBA6D + (b1 - 0x7A)] if 0x7A <= b1 < 0x90 else b1
        code = decode_quazatron_bytes([c0, c1])
        t = (b0 + 0x8B) & 0xFF
        if t in (0x11, 0x13) and b1 == 0x7A:
            desc = words.get(0x42, 'PROGRAMMER')
        elif t in (0x11, 0x13) and b1 == 0x7B:
            desc = words.get(0x43, 'ANDREWOID')
        elif t == 0x11:
            desc = words.get(0x0B, 'AUTOMATON')
        else:
            w1 = words.get(t, f'${t:02X}')
            w2 = words.get(mem[0xBA60 + (b1 - 0x7C)], '') if b1 >= 0x7C else ''
            desc = f'{w1} {w2}'.strip()
        return (code, desc)

    # ------------------------------------------------------------------
    # Image generators callable via #CALL(...)
    # ------------------------------------------------------------------

    def game_logo(self, cwd, fname='logo'):
        """Render the metallic white/yellow QUAZATRON title logo from $6BA0/$6BAF."""
        mem = self.snapshot
        top_tiles = list(mem[0x6BA1:0x6BAF])  # 14 glyphs $9C..$A9
        bot_tiles = list(mem[0x6BB0:0x6BBE])  # 14 glyphs $AA..$B7
        udgs = [
            [self._font_udg(g, 0x47) for g in top_tiles],
            [self._font_udg(g, 0x46) for g in bot_tiles],
        ]
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt='Quazatron')

    def loading_screen(self, cwd, fname='loading_screen'):
        """Render the 256x192 screen stored in RAM at $4000..$5AFF (falls back to snapshot file)."""
        mem = self.snapshot
        if not any(mem[0x4000:0x5B00]):
            import os
            from skoolkit.snapshot import get_snapshot
            z80_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'quazatron.z80')
            if os.path.exists(z80_path):
                mem = get_snapshot(z80_path)
        udgs = []
        for row in range(24):
            r = []
            for col in range(32):
                attr = mem[0x5800 + row * 32 + col]
                base = 0x4000 + ((row & 0x18) << 8) + ((row & 0x07) << 5) + col
                data = [mem[base + (y << 8)] for y in range(8)]
                r.append(Udg(attr, data))
            udgs.append(r)
        return self.handle_image(Frame(udgs, 1), fname, cwd, alt='Loading screen (KLP 2 dossier)')

    def briefing_page(self, cwd, page_num, fname):
        """Render one of the 3 tape-loading briefing dossier pages from $7F00..$84FF."""
        mem = self.snapshot
        # Split $7F00..$84FF by $FE page breaks and $FF line breaks
        pages = []
        cur_lines = []
        cur_line = []
        for a in range(0x7F00, 0x8500):
            b = mem[a]
            if b == 0xFF:
                cur_lines.append(cur_line)
                cur_line = []
            elif b == 0xFE:
                cur_lines.append(cur_line)
                pages.append(cur_lines)
                cur_lines = []
                cur_line = []
            else:
                cur_line.append(b)
        lines = pages[page_num] if 0 <= page_num < len(pages) else []
        rows = max(len(lines), 18)
        udgs = []
        for r_i in range(rows):
            line = lines[r_i] if r_i < len(lines) else []
            row = []
            for c_i in range(32):
                g = line[c_i] if c_i < len(line) else 0x25
                row.append(self._font_udg(g, 0x60))  # bright green paper, black ink
            udgs.append(row)
        return self.handle_image(Frame(udgs, 1), fname, cwd, alt=f'Briefing page {page_num + 1}')

    def hud_panel(self, cwd, fname='hud_panel'):
        """Render the bottom 5-row red HUD control panel from $69D3 and $B8AF."""
        mem = self.snapshot
        tiles = list(mem[0x69D4:0x69D4 + 160])  # 5 rows x 32 cols
        attrs = [[0x17] * 32 for _ in range(5)]
        # Apply attribute rectangles from $B8AF..$B8FA (target $5A60..$5AFF -> rows 19..23)
        p = 0xB8AF
        while p < 0xB8FB and mem[p] != 0xFF:
            w = mem[p]
            h = mem[p + 1]
            addr = mem[p + 2] | (mem[p + 3] << 8)
            attr = mem[p + 4]
            p += 5
            off = addr - 0x5A60
            r0, c0 = off // 32, off % 32
            for dy in range(h):
                for dx in range(w):
                    if 0 <= r0 + dy < 5 and 0 <= c0 + dx < 32:
                        attrs[r0 + dy][c0 + dx] = attr
        udgs = []
        for r in range(5):
            row = []
            for c in range(32):
                row.append(self._font_udg(tiles[r * 32 + c], attrs[r][c]))
            udgs.append(row)
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt='HUD status panel')

    def font_sheet(self, cwd, fname='font_sheet'):
        """Render all 184 8x8 custom font & UI glyphs ($6DF9..$73B8) in a 16x12 grid."""
        udgs = []
        for row in range(12):
            r = []
            for col in range(16):
                idx = row * 16 + col
                if idx < 184:
                    attr = 0x47 if (row + col) % 2 == 0 else 0x07
                    r.append(self._font_udg(idx, attr))
                else:
                    r.append(Udg(0x00, [0] * 8))
            udgs.append(r)
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt='Quazatron 184-glyph font and UI tile set')

    def font_text_sample(self, cwd, fname='font_text'):
        """Render alphanumeric glyphs $00..$28 at 2x scale."""
        udgs = []
        for row in range(3):
            r = []
            for col in range(16):
                idx = row * 16 + col
                if idx <= 0x28:
                    attr = 0x47 if (row + col) % 2 == 0 else 0x45
                    r.append(self._font_udg(idx, attr))
                else:
                    r.append(Udg(0x00, [0] * 8))
            udgs.append(r)
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt='Quazatron alphanumeric character glyphs')

    def sprite_sheet(self, cwd, table_name, fname):
        """Render full sprite sheet for 'tiles' ($9603) or 'sprites' ($A403)."""
        mem = self.snapshot
        is_tiles = (table_name == 'tiles')
        if is_tiles:
            # Uniform 24x32 cells with oy=11 so all 46 tiles (y=-7..15, including
            # tall ramps #34-#37 and computer terminals #40-#41) share the exact
            # same isometric baseline with zero vertical cropping.
            table_addr, count, cols, cw, ch, ox, oy = 0x9603, 46, 10, 3, 4, 12, 11
        else:
            table_addr, count, cols, cw, ch, ox, oy = 0xA403, 85, 9, 3, 4, 12, 24
        valid_entries = []
        for idx in range(count):
            ptr = mem[table_addr + idx * 2] | (mem[table_addr + idx * 2 + 1] << 8)
            if 0x6000 <= ptr < 0xB000:
                strips = _decode_sprite_strips(mem, ptr)
                if strips:
                    valid_entries.append((idx, ptr, strips))
        rows = (len(valid_entries) + cols - 1) // cols
        udgs = [[Udg(0x70, [0] * 8) for _ in range(cols * cw)] for _ in range(rows * ch)]
        for k, (idx, ptr, strips) in enumerate(valid_entries):
            r0, c0 = (k // cols) * ch, (k % cols) * cw
            attr = 0x70 if ((k // cols) + (k % cols)) % 2 == 0 else 0x68
            # Auto-center vertically & horizontally only if a sprite would exceed cell bounds
            min_y = min((yo for _, yo, _, _ in strips), default=0)
            max_y = max((yo + len(d) for _, yo, _, d in strips), default=0)
            min_x = min((xo for xo, _, _, _ in strips), default=0)
            max_x = max((xo + 8 for xo, _, _, _ in strips), default=8)
            local_oy = oy
            if oy + min_y < 0 or oy + max_y > ch * 8:
                local_oy = (ch * 8 - (max_y - min_y)) // 2 - min_y
            local_ox = ox
            if ox + min_x < 0 or ox + max_x > cw * 8:
                local_ox = (cw * 8 - (max_x - min_x)) // 2 - min_x
            cell_udgs = _render_strips_to_udgs(strips, cw, ch, local_ox, local_oy, attr, arch_tile=is_tiles)
            for cy in range(ch):
                for cx in range(cw):
                    udgs[r0 + cy][c0 + cx] = cell_udgs[cy][cx]
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt=f'Quazatron {table_name} sheet')

    def sprite_group(self, cwd, group_name, fname):
        """Render a named logical subset of $A403 sprites with tight, uncropped framing."""
        mem = self.snapshot
        GROUPS = {
            'klp2_body':   ([0, 1, 2, 3, 7], 5, 3, 4, 2),
            'klp2_eyes':   ([8, 9, 10, 11, 12], 5, 3, 2, 3),
            'klp2_brows':  ([15, 16, 17, 18, 19, 21, 22, 23], 8, 3, 2, 3),
            'klp2_smile':  ([79, 80, 81, 82], 4, 3, 2, 3),
            'klp2_hat':    ([83, 84], 2, 3, 2, 3),
            'minimap':     (list(range(24, 38)), 7, 2, 2, 3),
            'term_icons':  ([38, 39, 40, 41], 4, 3, 3, 2),
            'enemy_shell': ([42, 43], 2, 3, 4, 2),
            'teleport':    ([46, 47, 48], 3, 3, 3, 2),
            'weapons':     ([50, 51, 54, 55, 56, 57, 58, 59, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71], 6, 3, 3, 2),
            'explosion':   ([72, 73, 74, 75, 76, 77, 78], 7, 3, 3, 2),
        }
        indices, cols, cw, ch, scale = GROUPS[group_name]
        rows = (len(indices) + cols - 1) // cols
        udgs = [[Udg(0x70, [0] * 8) for _ in range(cols * cw)] for _ in range(rows * ch)]
        w, h = cw * 8, ch * 8
        for k, idx in enumerate(indices):
            ptr = mem[0xA403 + idx * 2] | (mem[0xA403 + idx * 2 + 1] << 8)
            strips = _decode_sprite_strips(mem, ptr)
            if not strips:
                continue
            min_y = min(yo for _, yo, _, _ in strips)
            max_y = max(yo + len(d) for _, yo, _, d in strips)
            min_x = min(xo for xo, _, _, _ in strips)
            max_x = max(xo + 8 for xo, _, _, _ in strips)
            ox = (w - (max_x - min_x)) // 2 - min_x
            oy = (h - (max_y - min_y)) // 2 - min_y
            attr = 0x70 if ((k // cols) + (k % cols)) % 2 == 0 else 0x68
            cell = _render_strips_to_udgs(strips, cw, ch, ox, oy, attr)
            r0, c0 = (k // cols) * ch, (k % cols) * cw
            for cy in range(ch):
                for cx in range(cw):
                    udgs[r0 + cy][c0 + cx] = cell[cy][cx]
        return self.handle_image(Frame(udgs, scale), fname, cwd, alt=f'Quazatron sprite group: {group_name}')

    def klp2_composite(self, cwd, fname='gfx_klp2_composite'):
        """Render 4 assembled KLP 2 sprites combining Body + Smile + Brows + Spinning Hat + Eyes."""
        mem = self.snapshot
        # Each tuple: (body, smile, brows, hat, hat_dy, eyes)
        configs = [
            (0, 79, 17, 83, 0, 8),   # Full power (happy smile, hat raised, wide eyes)
            (0, 80, 16, 84, 2, 9),   # Good power (slight smile, hat spinning, glancing)
            (0, 81, 22, 83, 4, 10),  # Low power (wavy mouth, hat lowered, squinted)
            (0, 82, 23, 84, 0, 12),  # Critical power (frown, alarmed eyes)
        ]
        cw, ch = 3, 5
        w, h = cw * 8, ch * 8
        ox, oy = 12, 34
        udgs = [[Udg(0x70, [0] * 8) for _ in range(len(configs) * cw)] for _ in range(ch)]
        for k, (body, smile, brows, hat, hat_dy, eyes) in enumerate(configs):
            pix = [[0] * w for _ in range(h)]
            layers = [(body, 0), (smile, 0), (brows, 0), (hat, hat_dy), (eyes, 0)]
            for idx, dy in layers:
                ptr = mem[0xA403 + idx * 2] | (mem[0xA403 + idx * 2 + 1] << 8)
                for xo, yo, mode, data in _decode_sprite_strips(mem, ptr):
                    for r, byte in enumerate(data):
                        y = oy + yo + dy + r
                        if not (0 <= y < h):
                            continue
                        for bit in range(8):
                            x = ox + xo + bit
                            if not (0 <= x < w):
                                continue
                            b = (byte >> (7 - bit)) & 1
                            if mode == 'AND' and b:
                                pix[y][x] = 0
                            elif mode == 'OR' and b:
                                pix[y][x] = 1
                            elif mode == 'COPY':
                                pix[y][x] = b
            attr = 0x70 if k % 2 == 0 else 0x68
            for cy in range(ch):
                for cx in range(cw):
                    udata = []
                    for py in range(8):
                        byte = 0
                        for px in range(8):
                            if pix[cy * 8 + py][cx * 8 + px]:
                                byte |= (0x80 >> px)
                        udata.append(byte)
                    udgs[cy][k * cw + cx] = Udg(attr, udata)
        return self.handle_image(Frame(udgs, 3), fname, cwd, alt='Assembled 5-layer KLP 2 sprites')

    def sprite(self, cwd, table_name, idx, fname):
        """Render a single sprite from 'tiles' ($9603) or 'sprites' ($A403)."""
        mem = self.snapshot
        table_addr = 0x9603 if table_name == 'tiles' else 0xA403
        ptr = mem[table_addr + idx * 2] | (mem[table_addr + idx * 2 + 1] << 8)
        strips = _decode_sprite_strips(mem, ptr)
        if table_name == 'tiles':
            cw, ch, ox, oy = 3, 3, 12, 4
        else:
            cw, ch, ox, oy = 3, 4, 12, 24
            max_y = max((yo + len(d) for _, yo, _, d in strips), default=0)
            if oy + max_y > ch * 8:
                oy = max(4, ch * 8 - max_y - 2)
        udgs = _render_strips_to_udgs(strips, cw, ch, ox, oy, 0x70)
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt=f'{table_name} #{idx}')

    def klp2_sprites(self, cwd, fname='klp2_variants'):
        """Render the 5 KLP-2 chassis/facing sprite variants side by side."""
        mem = self.snapshot
        indices = [0, 1, 2, 3, 7]
        cw, ch = 3, 4
        udgs = [[Udg(0x70, [0] * 8) for _ in range(len(indices) * cw)] for _ in range(ch)]
        for k, idx in enumerate(indices):
            ptr = mem[0xA403 + idx * 2] | (mem[0xA403 + idx * 2 + 1] << 8)
            strips = _decode_sprite_strips(mem, ptr)
            attr = 0x70 if k % 2 == 0 else 0x68
            cell = _render_strips_to_udgs(strips, cw, ch, 12, 24, attr)
            for cy in range(ch):
                for cx in range(cw):
                    udgs[cy][k * cw + cx] = cell[cy][cx]
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt='KLP-2 Klepto sprites')

    def droid_icon(self, cwd, droid_idx, fname):
        """Render an enemy droid (1..32) or KLP-2 (0) with its 2-char designation."""
        mem = self.snapshot
        cw, ch, ox, oy = 3, 4, 12, 24
        if droid_idx == 0:
            ptr = mem[0xA403] | (mem[0xA404] << 8)
            udgs = _render_strips_to_udgs(_decode_sprite_strips(mem, ptr), cw, ch, ox, oy, 0x70)
            return self.handle_image(Frame(udgs, 2), fname, cwd, alt='KLP-2')
        # Composite enemy droid shell (sprite #43 at $A9C5) + 2 designation glyphs from $6BBE
        ptr = mem[0xA403 + 43 * 2] | (mem[0xA403 + 43 * 2 + 1] << 8)
        strips = _decode_sprite_strips(mem, ptr)
        w, h = cw * 8, ch * 8
        pix = [[0] * w for _ in range(h)]
        for xo, yo, mode, data in strips:
            for r, byte in enumerate(data):
                y = oy + yo + r
                if not (0 <= y < h):
                    continue
                for bit in range(8):
                    x = ox + xo + bit
                    if not (0 <= x < w):
                        continue
                    b = (byte >> (7 - bit)) & 1
                    if mode == 'AND' and b:
                        pix[y][x] = 0
                    elif mode == 'OR' and b:
                        pix[y][x] = 1
        # Stamp the 2 designation glyphs ($6BBE + droid_idx*2) in the middle band (y=9..16)
        b0 = mem[0x6BBE + droid_idx * 2]
        b1 = mem[0x6BBE + droid_idx * 2 + 1]
        for gi, gcode in enumerate((b0, b1)):
            gbase = 0x6DF9 + gcode * 8
            gx0 = 4 + gi * 8
            for ry in range(8):
                byte = mem[gbase + ry]
                for rx in range(8):
                    # Mini-font glyphs ($7A-$8F) store letter strokes as 0-bits
                    pix[9 + ry][gx0 + rx] = 0 if (byte & (0x80 >> rx)) else 1
        udgs = []
        for cy in range(ch):
            row = []
            for cx in range(cw):
                udata = []
                for py in range(8):
                    byte = 0
                    for px in range(8):
                        if pix[cy * 8 + py][cx * 8 + px]:
                            byte |= (0x80 >> px)
                    udata.append(byte)
                row.append(Udg(0x70, udata))
            udgs.append(row)
        code, desc = self._get_droid_name(droid_idx)
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt=f'{code} ({desc})')

    def level_map_iso(self, cwd, level, fname, city=0):
        """Render a full 3D isometric map of level (0..7) using the game's $BE38 algorithm."""
        mem = self.snapshot
        base = 0x61C5 + level * 256
        style = ((city + level) & 3) * 8 + 2
        pal_idx = (level - city) & 7
        attr_void = mem[0xB014 + pal_idx * 2]
        attr_play = mem[0xB014 + pal_idx * 2 + 1]

        def get_9603(idx_1based):
            i = idx_1based - 1
            ptr = mem[0x9603 + i * 2] | (mem[0x9603 + i * 2 + 1] << 8)
            return _decode_sprite_strips(mem, ptr)

        W, H = 544, 520
        Y_ORIGIN = 268
        pix = [[1] * W for _ in range(H)]
        is_void = [[True] * W for _ in range(H)]

        def mark_solid(px, py, h_px):
            for y in range(max(0, py), min(H, py + h_px)):
                for x in range(max(0, px - 8), min(W, px + 8)):
                    is_void[y][x] = False

        def blit_tile(sprite_idx, px, py):
            for xo, yo, mode, data in get_9603(sprite_idx):
                for r, byte in enumerate(data):
                    y = py + yo + r
                    if not (0 <= y < H):
                        continue
                    for bit in range(8):
                        x = px + xo + bit
                        if not (0 <= x < W):
                            continue
                        b = (byte >> (7 - bit)) & 1
                        if mode == 'AND' and b:
                            pix[y][x] = 0
                            is_void[y][x] = False
                        elif mode == 'OR' and b:
                            pix[y][x] = 1
                            is_void[y][x] = False
                        elif mode == 'COPY':
                            pix[y][x] = b
                            is_void[y][x] = False

        for col_idx, s in enumerate(range(0, 128, 4)):
            col_x = 16 + col_idx * 16
            gx, gy = (s, 0) if s <= 62 else (62, s - 62)
            prev_h = None
            while gx >= 0 and gy <= 62:
                val = mem[base + (((gy >> 2) << 4) | (gx >> 2))]
                h = (val >> 4) & 0x0F
                feat = val & 0x07
                is_left_half = ((gy >> 1) & 1) ^ 1

                c_h = h
                eff_h = h
                extra_drop = False
                if feat == 1:
                    if (gy & 2) == 0:
                        c_h -= 1
                        eff_h = c_h
                    else:
                        extra_drop = True
                        eff_h = c_h - 1
                elif feat == 2:
                    if (gy & 2) != 0:
                        c_h -= 1
                        eff_h = c_h
                    else:
                        extra_drop = True
                        eff_h = c_h - 1

                y_base = Y_ORIGIN + ((gy - gx) // 2) * 4

                if prev_h is not None and prev_h > c_h:
                    diff = prev_h - c_h
                    wy = y_base - prev_h * 8
                    for step in range(diff):
                        sp = style + (1 if step == 0 else (5 if step == diff - 1 else 3))
                        mark_solid(col_x, wy, 16)
                        blit_tile(sp + is_left_half, col_x, wy)
                        wy += 8

                ty = y_base - c_h * 8 + (8 if extra_drop else 0)
                mark_solid(col_x, ty, 16)
                sp = (style + 7) if feat == 0 else (feat * 2 + 0x21)
                blit_tile(sp + is_left_half, col_x, ty)

                prev_h = eff_h
                gx -= 2
                gy += 2

            if prev_h is not None:
                y_base = Y_ORIGIN + ((gy - gx) // 2) * 4
                half = ((gy >> 1) & 1) ^ 1
                if prev_h > 0:
                    wy = y_base - prev_h * 8
                    for step in range(prev_h):
                        sp = style + (1 if step == 0 else (5 if step == prev_h - 1 else 3))
                        mark_solid(col_x, wy, 16)
                        blit_tile(sp + half, col_x, wy)
                        wy += 8
                mark_solid(col_x, y_base, 14)
                blit_tile(1 + half, col_x, y_base)

        # Find tight vertical crop (in 8px cell rows) with 1-row blue margin
        cw, ch = W // 8, H // 8
        min_cy, max_cy = ch, 0
        for cy in range(ch):
            if any(not is_void[cy * 8 + py][x] for py in range(8) for x in range(W)):
                min_cy = min(min_cy, cy)
                max_cy = max(max_cy, cy)
        min_cy = max(0, min_cy - 1)
        max_cy = min(ch - 1, max_cy + 1)

        udgs = []
        for cy in range(min_cy, max_cy + 1):
            row = []
            for cx in range(cw):
                any_solid = False
                all_solid = True
                for py in range(8):
                    for px in range(8):
                        if is_void[cy * 8 + py][cx * 8 + px]:
                            all_solid = False
                        else:
                            any_solid = True
                if not any_solid:
                    row.append(Udg(0x09, [0] * 8))
                else:
                    udata = []
                    for py in range(8):
                        byte = 0
                        for px in range(8):
                            if not is_void[cy * 8 + py][cx * 8 + px] and pix[cy * 8 + py][cx * 8 + px]:
                                byte |= (0x80 >> px)
                            elif is_void[cy * 8 + py][cx * 8 + px] and not all_solid:
                                byte |= (0x80 >> px)
                        udata.append(byte)
                    row.append(Udg(attr_play if all_solid else attr_void, udata))
            udgs.append(row)
        return self.handle_image(Frame(udgs, 1), fname, cwd, alt=f'Level {level} 3D isometric map')

    def level_map_2d(self, cwd, level, fname):
        """Render a 2D 16x16 overhead elevation & feature map of level (0..7)."""
        mem = self.snapshot
        base = 0x61C5 + level * 256
        # Feature icons (8x8 patterns) overlaid on elevation-tinted tiles
        ICON_PLAIN = [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01]
        ICON_RAMP_NE = [0x00, 0x0E, 0x06, 0x0A, 0x10, 0x20, 0x60, 0x70]
        ICON_RAMP_NW = [0x00, 0x70, 0x60, 0x50, 0x08, 0x04, 0x06, 0x0E]
        ICON_LIFT = [0xFF, 0x81, 0xBD, 0xA5, 0xA5, 0xBD, 0x81, 0xFF]
        ICON_TERM = [0x00, 0x7E, 0x42, 0x5A, 0x42, 0x7E, 0x18, 0x3C]
        ICON_GRATING = [0x18, 0x3C, 0x66, 0xC3, 0xC3, 0x66, 0x3C, 0x18]
        ICON_RECHARGE = [0x3C, 0x42, 0x99, 0xBD, 0xBD, 0x99, 0x42, 0x3C]
        ICONS = [ICON_PLAIN, ICON_RAMP_NE, ICON_RAMP_NW, ICON_LIFT, ICON_TERM, ICON_GRATING, ICON_RECHARGE, ICON_PLAIN]
        # Elevation colour ramp (paper colours from low=dark blue -> high=bright white)
        ELEV_ATTRS = [
            0x0F, 0x0F,  # 0-1: blue paper, bright white ink
            0x20, 0x20,  # 2-3: green paper, black ink
            0x28, 0x28,  # 4-5: cyan paper, black ink
            0x30, 0x30,  # 6-7: yellow paper, black ink
            0x60, 0x60,  # 8-9: bright green
            0x68, 0x68,  # 10-11: bright cyan
            0x70, 0x70,  # 12-13: bright yellow
            0x78, 0x78,  # 14-15: bright white
        ]
        # Special feature highlight attrs
        FEAT_ATTR = {
            3: 0x57,  # Lift: bright red paper, white ink
            4: 0x5F,  # Terminal: bright magenta paper, white ink
            5: 0x06,  # Floor grating: black paper, yellow ink
            6: 0x72,  # Energy recharger pad: bright yellow paper, red ink
        }
        udgs = []
        for ty in range(16):
            row = []
            for tx in range(16):
                val = mem[base + ty * 16 + tx]
                h = (val >> 4) & 0x0F
                feat = val & 0x07
                attr = FEAT_ATTR.get(feat, ELEV_ATTRS[h])
                if feat == 0:
                    # Show hex elevation digit 0..F cleanly using font glyphs 0..9 / A..F
                    gbase = 0x6DF9 + h * 8
                    data = list(mem[gbase:gbase + 8])
                else:
                    data = ICONS[feat]
                row.append(Udg(attr, data))
            udgs.append(row)
        return self.handle_image(Frame(udgs, 2), fname, cwd, alt=f'Level {level} 2D elevation and feature map')

    # ------------------------------------------------------------------
    # HTML Reference Table Generators callable via #CALL(...)
    # ------------------------------------------------------------------

    def decode_text_encoding_table(self, cwd):
        rows = [
            ('<code>$00–$09</code>', '<code>0</code>–<code>9</code>', 'Digits (8×8 font glyphs at <code>$6DF9–$6E48</code>)'),
            ('<code>$0A–$15</code>', '<code>A</code>–<code>L</code>', 'Uppercase letters A through L'),
            ('<code>$16, $26</code>', '<code>M</code>', 'Double-width letter <strong>M</strong>: left half <code>$16</code> + right half <code>$26</code>'),
            ('<code>$17–$1F</code>', '<code>N</code>–<code>V</code>', 'Uppercase letters N through V'),
            ('<code>$20, $28</code>', '<code>W</code>', 'Double-width letter <strong>W</strong>: left half <code>$20</code> + right half <code>$28</code>'),
            ('<code>$21–$23</code>', '<code>X</code>–<code>Z</code>', 'Uppercase letters X through Z'),
            ('<code>$24</code>', '<code>.</code>', 'Full stop / period'),
            ('<code>$25</code>', '<code>&nbsp;</code>', 'Space character'),
            ('<code>$27</code>', 'Node icon', 'Circuit-board connector symbol used in Grapple HUD'),
            ('<code>$29–$79</code>', 'UI &amp; HUD tiles', 'Circuit borders, red bottom control panel, grapple board rails and indicators'),
            ('<code>$67</code>', '<code>-</code>', 'Hyphen (used in <code>10-50</code> score string at <code>$7E41</code>)'),
            ('<code>$7A–$8F</code>', 'Mini droid font', '22 compact glyphs (<code>T B 0 1 2 3 4 5 6 7 8 9 A C S B L D R U X</code>) stamped onto enemy droid hulls'),
            ('<code>$9C–$B7</code>', 'Logo tiles', '28 chrome tiles (2 rows × 14 cols) forming the <strong>QUAZATRON</strong> title logo'),
            ('<code>$FE / $FF</code>', 'Control codes', '<code>$FF</code> = newline (advances two character rows in <code>$B1FB</code>, one line in loader); <code>$FE</code> = end of briefing page'),
        ]
        out = ['<table class="data"><tr><th>Byte Code</th><th>Character / Glyph</th><th>Description</th></tr>']
        for code, ch, desc in rows:
            out.append(f'<tr><td>{code}</td><td>{ch}</td><td>{desc}</td></tr>')
        out.append('</table>')
        return '\n'.join(out)

    def decode_dictionary_table(self, cwd):
        words = self._get_dictionary()
        out = ['<table class="data"><tr><th>Index</th><th>Address</th><th>Len</th><th>Decoded Text</th></tr>']
        for idx, addr, l, raw, txt in words:
            esc = html.escape(txt)
            out.append(f'<tr><td><code>${idx:02X}</code> ({idx})</td><td><code>${addr:04X}</code></td><td>{l}</td><td><code>{esc}</code></td></tr>')
        out.append('</table>')
        return '\n'.join(out)

    def decode_sentences_table(self, cwd):
        sentences = self._get_sentences()
        out = ['<table class="data"><tr><th>ID</th><th>Address</th><th>Tokens</th><th>Decoded Message</th></tr>']
        for idx, addr, cnt, toks, txt in sentences:
            esc = html.escape(txt)
            out.append(f'<tr><td><code>${idx:02X}</code> ({idx})</td><td><code>${addr:04X}</code></td><td>{cnt}</td><td>{esc}</td></tr>')
        out.append('</table>')
        return '\n'.join(out)

    def decode_droids_table(self, cwd):
        mem = self.snapshot
        sentences = {idx: txt for idx, _, _, _, txt in self._get_sentences()}

        def comp_name(cat, tier):
            # Component table at $6D59: 5 categories x 8 tiers x 4 bytes; byte 3 = sentence index
            sent_idx = mem[0x6D59 + (cat * 8 + tier) * 4 + 3]
            return sentences.get(sent_idx, f'Tier {tier}')

        out = ['<table class="data"><tr><th>#</th><th>Sprite</th><th>Code</th><th>Class / Name</th>'
               '<th>Spec Bytes</th><th>Drive</th><th>Power</th><th>Chassis</th><th>Weapon</th><th>Device</th></tr>']
        for i in range(33):
            code, desc = self._get_droid_name(i)
            img = self.droid_icon(cwd, i, f'droid_{i:02d}')
            # Entry 0 ($6C00) is KLP-2; enemy classes 1..32 use $6C00 + (i)*4 (or +1 for top boss)
            spec_addr = 0x6C00 + i * 4
            b0, b1, b2, b3 = mem[spec_addr:spec_addr + 4]
            drive = comp_name(0, (b0 >> 4) & 7)
            chassis = comp_name(2, (b1 >> 4) & 7)
            weapon = comp_name(3, b1 & 7)
            power = comp_name(1, (b2 >> 4) & 7)
            device = comp_name(4, b3 & 7)
            out.append(
                f'<tr><td>{i}</td><td>{img}</td><td><strong>{html.escape(code)}</strong></td>'
                f'<td>{html.escape(desc)}</td>'
                f'<td><code>{b0:02X} {b1:02X} {b2:02X} {b3:02X}</code></td>'
                f'<td>{html.escape(drive)}</td><td>{html.escape(power)}</td>'
                f'<td>{html.escape(chassis)}</td><td>{html.escape(weapon)}</td>'
                f'<td>{html.escape(device)}</td></tr>'
            )
        out.append('</table>')
        return '\n'.join(out)

    def decode_components_table(self, cwd):
        mem = self.snapshot
        sentences = {idx: txt for idx, _, _, _, txt in self._get_sentences()}
        cats = ['Drive', 'Power', 'Chassis', 'Weapon', 'Device']
        out = ['<table class="data"><tr><th>Category</th><th>Tier</th><th>Address</th>'
               '<th>Raw Bytes</th><th>Thrust/Wt</th><th>Power</th><th>Name &amp; Encyclopedia Description</th></tr>']
        for ci, cat in enumerate(cats):
            for tier in range(8):
                addr = 0x6D59 + (ci * 8 + tier) * 4
                b0, b1, b2, b3 = mem[addr:addr + 4]
                s0 = b0 - 256 if b0 >= 128 else b0
                s1 = b1 - 256 if b1 >= 128 else b1
                name = sentences.get(b3, '')
                stat1 = sentences.get(b3 + 1, '')
                stat2 = sentences.get(b3 + 2, '')
                desc = sentences.get(b3 + 3, '')
                full_desc = f'<strong>{html.escape(name)}</strong>'
                if stat1.strip() or stat2.strip():
                    full_desc += f' ({html.escape(stat1.strip())}; {html.escape(stat2.strip())})'
                if desc.strip():
                    full_desc += f'<br/>{html.escape(desc.strip())}'
                out.append(
                    f'<tr><td>{cat}</td><td>{tier}</td><td><code>${addr:04X}</code></td>'
                    f'<td><code>{b0:02X} {b1:02X} {b2:02X} {b3:02X}</code></td>'
                    f'<td>{s0:+d}</td><td>{s1:+d}</td><td>{full_desc}</td></tr>'
                )
        out.append('</table>')
        return '\n'.join(out)

    def decode_lifts_table(self, cwd):
        mem = self.snapshot
        out = ['<table class="data"><tr><th>#</th><th>Address</th><th>Level</th>'
               '<th>Tile (X, Y)</th><th>Shaft</th><th>Levels Up</th><th>Levels Down</th></tr>']
        p = 0x6C88
        idx = 0
        while mem[p] != 0xFF and p < 0x6D07:
            lvl, xhi, yhi, shaft, up, dn = mem[p:p + 6]
            out.append(
                f'<tr><td>{idx}</td><td><code>${p:04X}</code></td><td>Level {lvl}</td>'
                f'<td>({xhi >> 4}, {yhi >> 4})</td><td>Shaft {shaft}</td>'
                f'<td>{up}</td><td>{dn}</td></tr>'
            )
            p += 6
            idx += 1
        out.append('</table>')
        return '\n'.join(out)

    def decode_sfx_table(self, cwd):
        mem = self.snapshot
        notes = [
            'Ambient / background hum tick (idle heartbeat)',
            'Laser / pulse weapon shot',
            'Dual laser / heavy weapon fire',
            'Droid hit / shield impact',
            'Grapple pulse launch',
            'Grapple node capture',
            'Menu / selection click',
            'Interface / component select beep',
            'Power / grapple warning tone',
            'Disruptor / high-energy weapon',
            'Energy recharger pad tick',
            'Collision / bump thud',
            'Level / terminal access chime',
            'Lift ascending step tone',
            'Lift descending step tone',
            'City / level complete fanfare tick',
        ]
        out = ['<table class="data"><tr><th>SFX #</th><th>Address</th><th>Raw 8 Bytes</th><th>Usage / Description</th></tr>']
        for i in range(16):
            a = 0x772C + i * 8
            hx = ' '.join(f'{mem[a + k]:02X}' for k in range(8))
            out.append(f'<tr><td><code>${i + 1:02X}</code> ({i + 1})</td><td><code>${a:04X}</code></td>'
                       f'<td><code>{hx}</code></td><td>{notes[i]}</td></tr>')
        out.append('<tr><td><code>$11</code> (17)</td><td><code>$BD63</code></td>'
                   '<td><em>Procedural (PRNG)</em></td><td>White-noise droid explosion (16 frames, 48 random beeper toggles/frame)</td></tr>')
        out.append('</table>')
        return '\n'.join(out)
