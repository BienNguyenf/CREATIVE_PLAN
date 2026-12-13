---
name: meaningful-typography
description: >-
  Semantic, expressive, and Vietnamese-aware typography art direction ("dùng chữ ý nghĩa").
  Use whenever crafting headlines, Key Visual lockups, posters, slides, brand taglines,
  social graphics, or hero sections where words and letterforms must carry conceptual
  meaning, emotional tension, and flawless Vietnamese phrasing rhythm rather than generic
  typesetting. Pairs with typography and better-typography.
---

# Meaningful Typography (Nghệ Thuật Dùng Chữ Ý Nghĩa)

Typography in a creative piece is never neutral packaging — **the way a phrase is worded, broken across lines, weighted, and juxtaposed IS the visual idea**. Use this skill to ensure both the verbal construction and the typographic geometry carry deliberate meaning.

---

## 1. Verbal-Visual Lockup Principles (Chữ Mang Tầng Nghĩa)

1. **Semantic Contrast Pairing (Đối lập tạo nghĩa):**
   - Pair two contrasting ideas across two lines or two typographic voices so the tension between them tells the story at a glance:
     - *Macro vs. Micro:* `1.000 TỶ PHÉP TÍNH / CHỈ ĐỂ KHÔNG TRỄ MỘT NHỊP CƯỜI`
     - *Origin vs. Impact:* `MỞ MẠCH 5G / BẬT SỨC MẠNH VIỆT`
     - *Heritage vs. Future:* Set the human/heritage thought in an expressive editorial serif (`Playfair Display`, `Cormorant Garamond`, `Newsreader`) and the technological/proof clause in a precision geometric sans or mono (`Be Vietnam Pro`, `Plus Jakarta Sans`, `JetBrains Mono`).
2. **Phrase-Unit Line Breaking (Ngắt dòng theo cụm nghĩa tiếng Việt — BẮT BUỘC):**
   - Never let automatic wrapping split a Vietnamese compound word across two lines (`THƯƠNG / HIỆU`, `SỨC / MẠNH`, `TƯƠNG / LAI`, `CHUYỂN / ĐỔI`).
   - Control line breaks explicitly (`<br>` in display lockups or `white-space: nowrap` on compound spans) so **each line is a complete semantic beat**:
     - Bad: `CÔNG NGHỆ CHẠM TIM TƯƠNG / LAI TRONG TAY BẠN`
     - Good: `CÔNG NGHỆ CHẠM TIM / TƯƠNG LAI TRONG TAY BẠN`
3. **Earn Every Emphasis (Không nhấn chữ tùy tiện):**
   - Never italicize or colorize a random word just for decoration. If one phrase receives a focal accent color, gradient, or weight jump, reading ONLY that accented phrase + the brand logo must still communicate the core promise.
4. **Verb-Led Active Energy:**
   - Campaign themes and poster headlines open with tactile verbs or physical metaphors (*Mở mạch, Chạm, Bật, Khơi nguồn, Đánh thức*) rather than abstract corporate nouns (*Giải pháp tối ưu hóa sự phát triển...*).

---

## 2. Vietnamese Diacritic & Optical Rules (Chuẩn Dấu Tiếng Việt)

1. **Diacritic Clearance (`line-height` floor):**
   - Stacked Vietnamese diacritics (`Ẩ, Ẫ, Ấ, Ể, Ễ, Ệ, Ổ, Ỗ, Ứ, Ự`) collide vertically when `line-height < 1.0` in uppercase display lockups.
   - **Rule:** Keep uppercase Vietnamese display headlines at `line-height: 1.04`–`1.14` (never `0.85`–`0.92` copied from English-only posters). For mixed-case display headlines, `1.12`–`1.22`.
2. **Verified Full-Vietnamese Font Families:**
   - **Modern Geometric / Tech / Master Brand:** `Be Vietnam Pro`, `Plus Jakarta Sans`, `Inter`, `Manrope`, `Montserrat`
   - **Editorial / Luxury / Cultural Heritage:** `Playfair Display`, `Cormorant Garamond`, `Lora`, `Merriweather`, `Noto Serif Display`
   - **Bold Condensed / Impact Poster:** `Oswald`, `Barlow Condensed`, `Anton`, `Archivo Black`
   - **Technical Telemetry / Data Accents:** `JetBrains Mono`, `Space Mono`, `IBM Plex Mono`
   - Always load exact weights used (`400;500;700;800;900`) from Google Fonts so the browser never synthesizes fake bold/italic (which distorts Vietnamese horn marks on `Ơ, Ư`).

---

## 3. Scale Jump & Typographic Architecture

Avoid "muddy middle" hierarchy where headline (`32px`), subhead (`24px`), and body (`18px`) sit too close together. Use decisive **Scale Jumps**:

| Role | Size Ratio vs. Body | Weight | Tracking (`letter-spacing`) | Purpose |
|------|---------------------|--------|-----------------------------|---------|
| **Monumental Anchor** | `3.5x – 6.0x` | `800–900` | `-0.025em` to `-0.035em` | Primary emotional hook / single unforgettable gesture |
| **Editorial Sub-thought** | `1.25x – 1.5x` | `400–500` | `0em` | Human explanation (`max-width: 42ch–52ch`) |
| **Body / Proof** | `1.0x` (`16px`) | `400` | `0em` | Crisp readable evidence (`line-height: 1.55–1.65`) |
| **Micro-Telemetry / Kicker** | `0.72x – 0.82x` | `600–700` | `+0.10em` to `+0.16em` | Coordinates, dates, index markers (sparingly — max 1 per block) |

---

## 4. Visual Wordcraft Patterns (Mẫu Biến Chữ Thành Hình)

- **Figure-Number Monument:** Make a single verified proof number massive (`1.000 TỶ`, `63/63`, `<10ms`) in `font-variant-numeric: tabular-nums`, anchored by a razor-sharp 1-line human truth underneath.
- **Architectural Spine / Margin Coordinates:** Place quiet metadata (`CHỦ ĐỀ NĂM · VIETTEL 5G`, issue number, date) flush along canvas frame corners so the center field stays clean and monumental.
- **Code Overlay over AI Artwork:** AI raster image models frequently garble small Vietnamese diacritics. Generate clean negative space in the AI artwork, then render Vietnamese typography in crisp HTML/CSS/SVG layers on top.

---

## Quality Gate Checklist
- [ ] Does every line break land on a meaningful Vietnamese phrase boundary (zero split compound words)?
- [ ] Do stacked uppercase Vietnamese accents (`Ấ, Ệ, Ứ, Ổ`) clear the line above with zero collision?
- [ ] Is there a decisive scale jump (`>= 3x`) between the primary typographic gesture and supporting copy?
- [ ] If you read ONLY the headline and look at the Key Visual for 2 seconds, do word and image reinforce the exact same metaphor?
