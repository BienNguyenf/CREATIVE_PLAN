# CREATIVE_PLAN — Quy Tắc Bắt Buộc Của Workspace (Always-On Rules)

Mọi sản phẩm sáng tạo, thiết kế (Poster, Key Visual, Slide, UI, Landing Page, Hình ảnh AI) và nội dung văn bản trong project **CREATIVE_PLAN** BẮT BUỘC phải vượt qua **5 Cổng Check-Back Trước Khi Bàn Giao (Mandatory Pre-Handoff Check-Back)** dưới đây. Tuyệt đối **KHÔNG BÀN GIAO** cho người dùng nếu chưa hoàn thành bước tự kiểm định thực tế này.

---

## Quy Trình 5 Cổng Check-Back Trước Khi Bàn Giao

### Cổng 1: Kiểm Tra Trọn Vẹn Nét Chữ & Dấu Tiếng Việt (Glyph & Diacritic Integrity — Zoom Cận Cảnh)
1. **Chống khuyết/cụt nét chữ cuối (`T, V, W, Y, A, K, M, Ơ, Ư`):**
   - Bất kỳ phần tử chữ nào dùng `-webkit-background-clip: text` / `background-clip: text`, `filter: drop-shadow(...)`, `letter-spacing < 0`, hoặc `white-space: nowrap` **BẮT BUỘC** phải đặt `width: fit-content` (hoặc `display: inline-block`) kèm đệm quang học `padding-inline-end: 0.14em; padding-block: 0.08em; margin-block: -0.08em;` để khung raster của trình duyệt không bao giờ cắt cụt cánh chữ cuối (như nét ngang phải của chữ `T`) hoặc dấu tiếng Việt.
2. **Kiểm tra tràn hộp chữ bằng thông số thật:** Mọi dòng tiêu đề phải thỏa `element.scrollWidth <= parent.clientWidth` ở mọi kích thước khung nhìn.
3. **Soi cận cảnh (Close-up Inspection):** Không chỉ nhìn ảnh chụp toàn trang thu nhỏ — bắt buộc đọc/soi kỹ ký tự đầu, ký tự cuối và toàn bộ dấu chồng tiếng Việt (`Ấ, Ẫ, Ệ, Ổ, Ứ, Ự, Ặ`) để đảm bảo không khuyết nét, không dính dòng trên/dưới (`line-height >= 1.15` cho chữ in hoa tiếng Việt).

### Cổng 2: Kiểm Tra Câu Chữ, Nhạc Tính & Ngắt Nhịp Tiếng Việt (Meaningful Copy & Phrase Breaks)
1. **Chính tả & Tên riêng tuyệt đối chính xác:** Rà từng chữ tên thương hiệu (ví dụ `Viettel`, không dư/sai dấu), con số, URL, ngày tháng.
2. **Ngắt dòng theo cụm từ ghép trọn nghĩa:** Tuyệt đối không để đứt đôi từ ghép tiếng Việt qua 2 dòng (`huyết / mạch`, `tỉnh / thành`, `sức / mạnh`) và không để rớt 1 chữ lẻ mồ côi xuống dòng cuối.
3. **Luật đối & Nhạc tính:** Khi viết tiêu đề đối xứng hoặc câu đối, kiểm tra chặt chẽ đối thanh Bằng – Trắc, đối từ loại và không lặp từ vô ý.

### Cổng 3: Kiểm Tra Tọa Độ Quang Học & Chống Đè Hình (Spatial Coordinates & Zero Collision)
1. **Không đè chủ thể Key Visual:** Khối chữ phải nằm trọn trong vùng khoảng âm (negative space) đã quy hoạch; tuyệt đối không đè lên vật thể trung tâm (vi mạch, sản phẩm, gương mặt, biểu tượng chính).
2. **Đo khung bao thực tế trên cả Desktop (`1280px+`) và Mobile/Khung hẹp (`390px–471px`):** Mọi thành phần phải nằm trọn bên trong khung lề an toàn (`safe-margin` / `corner marks`), `0px` tràn ngang (`scrollWidth <= innerWidth`), kiểm tra đủ tất cả các chế độ chuyển đổi (ví dụ cả khổ Ngang `16:9` lẫn khổ Dọc `4:5`, các tab tương tác).

### Cổng 4: Kiểm Tra Độ Sáng & Đánh Màu (Luminance & Color Grading)
1. **Độ tương phản đo thực tế:** Văn bản trên nền ảnh phải có lớp đệm sáng đa điểm (`luminance scrim`) đạt tương phản WCAG `>= 4.5:1` (ưu tiên `>= 7:1` cho tiêu đề), đồng thời không làm mờ đục vùng sáng điểm nhấn của artwork.
2. **Chuyển sắc sạch (`in oklab`):** Dải gradient nhiều màu phải có màu cầu nối tương đồng và nội suy `in oklab` / `in oklch`, tuân thủ tỷ lệ bão hòa `60–30–10`.

### Cổng 5: Kiểm Tra Đồng Bộ Đa File (Cross-File Consistency)
- Khi thay đổi chủ đề, thông điệp hoặc thông số ở một ấn phẩm (ví dụ `poster.html`), bắt buộc rà soát và đồng bộ toàn bộ các file liên quan (`index.html`, `<title>`, `alt`, FAQ, Footer, `.agents/design-context.md`) để không tồn tại hai phiên bản câu chữ lệch nhau.

---

## Hệ Thống Định Tuyến Kỹ Năng PRISM (303 Skills — Tier 1 & Cold Vault)

- **Tier 1 Active (`.agents/skills/` — 20 skills nòng cốt):** Luôn sẵn sàng với chi phí khởi động siêu nhẹ (`~787 tokens`).
- **Tier 2 Cold Vault (`.agents/vault/` — 283 skills chuyên biệt, `0` startup tokens):** Khi nhiệm vụ cần chuyên môn sâu ngoài 20 skill Tier 1 (ví dụ SEO/AEO, After Effects, 3D, sự kiện chi tiết, quảng cáo đa kênh, UX/CRO...), hãy tra bảng chỉ mục gọn tại [`.agents/skills/prism/references/_INDEX.md`](.agents/skills/prism/references/_INDEX.md) hoặc chạy `powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/prism/scripts/prism.ps1 route "<mô tả nhiệm vụ>"` để nạp đúng `SKILL.md` từ `.agents/vault/<skill>/SKILL.md` (`INLINE` nếu `< 8KB`, hoặc ủy quyền qua `invoke_subagent` theo cơ chế **Subagent Firewall** nếu gói tài liệu `>= 8KB`).
