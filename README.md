# CREATIVE_PLAN

Workspace dự án Sáng tạo, Thương hiệu, Sự kiện, Thiết kế, Art Direction, Video/Motion & Đề xuất Quảng cáo — vận hành bởi kiến trúc định tuyến kỹ năng **PRISM 4-Layer Architecture** và quy trình **5 Cổng Check-Back Bắt Buộc (`AGENTS.md`)**.

---

## 1. Kiến Trúc Quản Lý & Định Tuyến 303 Agent Skills (`PRISM`)

- **Tier 1 — Core Active (`.agents/skills/` — 20 skills nòng cốt, `100%` chuẩn SDO `"Use when..."`):**
  - Chi phí khởi động siêu nhẹ chỉ **`~787 tokens/lượt`** (tiết kiệm **97.7%** so với nạp phẳng toàn bộ 303 skills, không bao giờ chạm ngưỡng cắt cụt `20KB Compaction Cliff`).
  - Bao gồm: `prism`, `pre-handoff-checkback`, `meaningful-typography`, `spatial-coordinate-layout`, `lighting-luminance-direction`, `color-grading-artistry`, `design-context`, `brand-context`, `creative-direction`, `art-direction`, `ad-proposal-orchestrator`, `ad-creative-methods`, `event-orchestrator`, `poster-design`, `landing-page-design`, `presentation-design`, `motion-design`, `scenario-kinetic-film`, `scenario-motion-loops`, `editorial-qa`.
- **Tier 2 — Workspace Cold Vault (`.agents/vault/` — 283 skills chuyên biệt, `0` startup tokens):**
  - Lưu trữ toàn bộ các kho `ilexlyu/ad-proposal-skills`, `simonkoehler/event-skills`, `ArnavPuri/designskills`, `harveyiam/brand-building-skills`, `anthropics/skills`, `jakubkrehel/skills`, `rampstackco/claude-skills`, và `scenario-labs/skills` (gồm cả bộ After Effects & Video/3D).
  - Được lập chỉ mục TF-IDF tại [`.agents/prism_index.json`](.agents/prism_index.json) và bảng Hub gọn tại [`.agents/skills/prism/references/_INDEX.md`](.agents/skills/prism/references/_INDEX.md).
  - Tra cứu & định tuyến tức thì trên Windows:
    ```powershell
    powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/prism/scripts/prism.ps1 audit
    powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/prism/scripts/prism.ps1 route "<mô tả công việc>"
    ```

---

## 2. Dự Án Chiến Dịch Mẫu: Viettel (`projects/viettel-mo-mach-so/`)

Chủ đề chiến lược năm: **“KHƠI MẠCH TỪ TIM — BẬT SỨC MẠNH VIỆT”** *(Technology with Heart · Theo cách của bạn)*:
- **`index.html`:** Trang Landing Page chiến dịch đa phân khúc (B2C / SME / B2B-B2G) tích hợp khu vực Video & Animation trực tiếp.
- **`poster.html`:** Key Visual Master đa khổ (`16:9` OOH/Slide & `4:5` Poster A3 với ảnh nền khoảng âm riêng biệt, xuất in PDF 300 DPI).
- **`film/index.html`:** Phim ngắn **Kinetic Brand Launch Film 25.6 giây (60 FPS, 64 phách @ 150 BPM)** dựng trên engine `scenario-kinetic-film` kèm nhạc nền tổng hợp Web Audio.
- **`motion-loop.html`:** Studio **Motion Loop 12 giây khép kín (`scenario-motion-loops`)** với 3 cảnh 3D/Canvas, 3 tông màu, 3 tỷ lệ khung (`16:9`, `9:16 Reels`, `4:5`) và nút **Xuất file video `.WEBM` HD** ngay trên trình duyệt.
