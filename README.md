# Kiểm soát phạm vi hoạt động Spa và Thẩm mỹ viện tránh vượt phép y tế

> **Nhóm chuyên môn:** Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục | **Kho độc lập:** `vbc-official/hpe-spa-aesthetic-scope-compliance` | **Giấy phép:** MIT

Phân định rạch ròi giữa dịch vụ chăm sóc da/làm đẹp thông thường (Spa) với các kỹ thuật xâm lấn bắt buộc phải có Giấy phép hoạt động Phòng khám chuyên khoa Da liễu hoặc Phẫu thuật thẩm mỹ.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Kiểm soát phạm vi hoạt động Spa và Thẩm mỹ viện tránh vượt phép y tế** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Chủ đầu tư mở Spa, Viện chăm sóc da (Skin Clinic) muốn rà soát menu dịch vụ để không vi phạm hành nghề y tế trái phép.
- Cơ sở làm đẹp có nhu cầu nâng cấp lên Phòng khám chuyên khoa Da liễu hoặc Thẩm mỹ và cần biết ranh giới pháp lý từng dịch vụ.
- Đội ngũ tư vấn và Marketing cần kiểm soát nội dung bài viết, biển hiệu, đồng phục tránh bị thanh tra Sở Y tế xử phạt.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `hpe-spa-aesthetic-scope-compliance` để thực hiện: Kiểm soát phạm vi hoạt động Spa và Thẩm mỹ viện tránh vượt phép y tế."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Kiểm soát phạm vi hoạt động Spa và Thẩm mỹ viện tránh vượt phép y tế."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Kiểm soát phạm vi hoạt động Spa và Thẩm mỹ viện tránh vượt phép y tế."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Khám bệnh, chữa bệnh 15/2023/QH15 và Nghị định 96/2023/NĐ-CP quy định về điều kiện cấp phép đối với cơ sở dịch vụ thẩm mỹ và phòng khám chuyên khoa.
- Nghị định 117/2020/NĐ-CP (sửa đổi bởi Nghị định 124/2021/NĐ-CP) về xử phạt hành chính hành nghề khám chữa bệnh không có giấy phép.
- Quy định của Sở Y tế về phân loại thiết bị thẩm mỹ (thiết bị y tế vs máy chăm sóc da thông thường).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Menu dịch vụ & Bảng giá hiện tại** | Danh sách toàn bộ liệu trình đang bán hoặc dự kiến triển khai (chăm sóc da, triệt lông, laser, tiêm, lăn kim, nhấn mí...). |
| **Danh sách máy móc, thiết bị thẩm mỹ** | Tên thiết bị, công nghệ (HIFU, Laser CO2, IPL, RF, máy hút mụn...), tài liệu hướng dẫn và phân loại thiết bị. |
| **Giấy phép hiện có của cơ sở** | Giấy ĐKKD (ngành nghề chăm sóc da, xăm phun) hoặc Giấy phép hoạt động khám chữa bệnh (nếu đã có). |
| **Hồ sơ nhân sự thực hiện dịch vụ** | Bằng cấp/chứng chỉ của kỹ thuật viên spa, bác sĩ, điều dưỡng (nếu có). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Menu dịch vụ & Bảng giá hiện tại": "<Danh sách toàn bộ liệu trình đang bán hoặc dự ki>",
  "Danh sách máy móc, thiết bị thẩm mỹ": "<Tên thiết bị, công nghệ (HIFU, Laser CO2, IPL, R>",
  "Giấy phép hiện có của cơ sở": "<Giấy ĐKKD (ngành nghề chăm sóc da, xăm phun) hoặ>",
  "Hồ sơ nhân sự thực hiện dịch vụ": "<Bằng cấp/chứng chỉ của kỹ thuật viên spa, bác sĩ>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân loại toàn bộ dịch vụ theo 3 vùng ranh giới pháp lý
  - Vùng Xanh (Spa được phép làm khi chỉ có ĐKKD): Chăm sóc da bề mặt không xâm lấn, massage, xông hơi, đắp mặt nạ, gội đầu dưỡng sinh, làm sạch da cơ bản.
  - Vùng Vàng (Cơ sở dịch vụ thẩm mỹ có điều kiện): Phun xăm thẩm mỹ, thêu không sử dụng thuốc gây tê dạng tiêm (phải gửi văn bản thông báo đủ điều kiện tới Sở Y tế trước 10 ngày).
  - Vùng Đỏ (Bắt buộc có Giấy phép hoạt động Phòng khám chuyên khoa & Bác sĩ): Mọi thủ thuật có xâm lấn, gây chảy máu, sử dụng thuốc gây tê dạng tiêm, tiêm Filler/Botox/Mesotherapy, Laser xâm lấn/bắn xóa sắc tố sâu, căng chỉ, cắt mí.

### Bước 2: Kiểm tra phân loại thiết bị và thuốc sử dụng tại cơ sở
  - Rà soát các máy công nghệ cao (Laser, HIFU, RF): nếu máy được phân loại là Trang thiết bị y tế có tác động xâm lấn hoặc điều trị bệnh lý da, Spa không được tự ý sử dụng.
  - Loại bỏ hoàn toàn thuốc kê đơn, thuốc gây tê dạng tiêm (Lidocaine tiêm), dịch truyền trắng, chất làm đầy khỏi cơ sở nếu chưa có Giấy phép phòng khám.

### Bước 3: Chuẩn hóa tên gọi dịch vụ, biển hiệu và truyền thông
  - Sửa tên gọi menu dịch vụ: không dùng chữ 'Phòng khám', 'Bác sĩ da liễu', 'Điều trị nám/mụn/sẹo rỗ chuẩn y khoa' khi chỉ là Spa; chuyển sang 'Chăm sóc da mụn/nám', 'Thư giãn'.
  - Không mặc áo blouse trắng, không treo bảng tên 'Bác sĩ/Y sĩ' cho kỹ thuật viên spa để tránh gây hiểu nhầm cho khách hàng và cơ quan thanh tra.

### Bước 4: Lập lộ trình nâng cấp pháp lý (nếu muốn làm dịch vụ Vùng Đỏ)
  - Nếu muốn cung cấp dịch vụ tiêm chất làm đầy, laser điều trị hoặc tiểu phẫu thẩm mỹ, lập kế hoạch tách lập Phòng khám chuyên khoa Da liễu hoặc Thẩm mỹ có Bác sĩ đứng tên chuyên môn.
  - Nếu có làm phun xăm thẩm mỹ, thực hiện tập huấn phòng chống lây nhiễm qua đường máu/dịch sinh học và nộp văn bản thông báo đủ điều kiện lên Sở Y tế.

### Bước 5: Thiết lập kiểm tra tuân thủ định kỳ tại cơ sở
  - Đào tạo đội ngũ tư vấn viên (Sale) không tư vấn sai sự thật hoặc hứa hẹn thực hiện dịch vụ xâm lấn 'chui' ngoài danh mục được phép.
  - Kiểm tra kho vật tư định kỳ hàng tháng để đảm bảo không tồn trữ kim tiêm, thuốc tiêm hoặc mỹ phẩm không rõ nguồn gốc xuất xứ.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc nhận diện ranh giới y tế: Có xâm lấn qua lớp thượng bì (gây chảy máu) HOẶC Có dùng thuốc tiêm/thuốc kê đơn HOẶC Có dùng thiết bị y tế điều trị bệnh lý -> BẮT BUỘC có Giấy phép hoạt động Khám chữa bệnh.
- Cơ sở phun xăm thẩm mỹ: Chỉ được dùng thuốc tê bôi ngoài da, không dùng tê tiêm; phải thông báo đủ điều kiện tới Sở Y tế trước khi hoạt động ít nhất 10 ngày.
- Mức phạt hành nghề không phép theo Nghị định 117/2020/NĐ-CP rất nặng (lên tới 40-50 triệu đồng cá nhân / 80-100 triệu đồng tổ chức và đình chỉ hoạt động 12-24 tháng).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Tin rằng chỉ cần thuê 'bác sĩ dạo' đến tiêm Filler/Botox tại Spa mà không cần Giấy phép hoạt động phòng khám cho địa điểm đó.
- [!] Tồn trữ sẵn kim tiêm, ống thuốc tê Lidocaine hoặc tinh chất tiêm Mesotherapy trong tủ Spa dù không ghi trên menu công khai.
- [!] Quảng cáo trên Facebook/TikTok dùng từ 'điều trị dứt điểm', 'chuẩn y khoa', 'bác sĩ thăm khám' trong khi giấy phép chỉ là hộ kinh doanh Spa chăm sóc da.

### Checklist đầu ra bắt buộc
- [ ] Bảng phân loại toàn bộ menu dịch vụ Spa theo 3 vùng Xanh - Vàng - Đỏ kèm khuyến nghị điều chỉnh.
- [ ] Danh mục kiểm tra thiết bị và vật tư tiêu hao tại cơ sở (loại bỏ vật tư/thuốc cấm vượt phép).
- [ ] Hướng dẫn chuẩn hóa tên dịch vụ, biển hiệu, đồng phục và kịch bản tư vấn cho đội ngũ Sale/Marketing.
- [ ] Lộ trình hồ sơ thông báo cơ sở dịch vụ thẩm mỹ (nếu có phun xăm) hoặc nâng cấp lên Phòng khám chuyên khoa.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/hpe-spa-aesthetic-scope-compliance.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\hpe-spa-aesthetic-scope-compliance` (Windows) hoặc `~/.gemini/config/plugins/hpe-spa-aesthetic-scope-compliance` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/hpe-spa-aesthetic-scope-compliance/` vào `.agents/skills/hpe-spa-aesthetic-scope-compliance` hoặc `.claude/skills/hpe-spa-aesthetic-scope-compliance`.

### Cấu trúc tệp trong Repository
```text
hpe-spa-aesthetic-scope-compliance/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/hpe-spa-aesthetic-scope-compliance/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
