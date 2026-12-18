# Lập hồ sơ hoàn thuế GTGT xuất khẩu và dự án đầu tư

> **Nhóm chuyên môn:** Thuế & Kế toán Doanh nghiệp 2026 | **Kho độc lập:** `vbc-official/tax-vat-refund-export-project` | **Giấy phép:** MIT

Thẩm định điều kiện, tính toán hạn mức hoàn thuế GTGT cho hoạt động xuất khẩu và dự án đầu tư mới/mở rộng theo Luật Thuế GTGT 48/2024/QH15, chuẩn bị bộ hồ sơ 01/HT tránh bị loại thuế khi kiểm tra trước hoàn.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Lập hồ sơ hoàn thuế GTGT xuất khẩu và dự án đầu tư** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp có số thuế GTGT đầu vào chưa khấu trừ hết từ 300 triệu đồng trở lên đối với hàng hóa, dịch vụ xuất khẩu.
- Doanh nghiệp đang trong giai đoạn đầu tư dự án mới hoặc dự án mở rộng có số thuế GTGT đầu vào lũy kế từ 300 triệu đồng trở lên.
- Cần chuẩn bị hồ sơ hoàn thuế Mẫu 01/HT và bộ chứng từ giải trình phục vụ kiểm tra trước hoàn thuế.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `tax-vat-refund-export-project` để thực hiện: Lập hồ sơ hoàn thuế GTGT xuất khẩu và dự án đầu tư."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Lập hồ sơ hoàn thuế GTGT xuất khẩu và dự án đầu tư."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Lập hồ sơ hoàn thuế GTGT xuất khẩu và dự án đầu tư."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Thuế GTGT 48/2024/QH15 và Nghị định 181/2025/NĐ-CP quy định điều kiện hoàn thuế xuất khẩu, dự án đầu tư và trường hợp sản xuất HHDV chịu thuế 5%.
- Luật Quản lý thuế 108/2025/QH15 về phân loại hồ sơ hoàn thuế trước kiểm tra sau và kiểm tra trước hoàn thuế sau.
- Quy định về điều kiện góp đủ vốn điều lệ, giấy phép kinh doanh ngành nghề đầu tư có điều kiện đối với dự án đầu tư.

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
| **Tờ khai 01/GTGT & 02/GTGT** | Các tờ khai GTGT qua các kỳ liên quan đến số thuế đề nghị hoàn và chỉ tiêu [42] đề nghị hoàn. |
| **Hồ sơ xuất khẩu (nếu hoàn XK)** | Hợp đồng ngoại thương, tờ khai hải quan đã thông quan, chứng từ thanh toán qua ngân hàng, hóa đơn thương mại/HĐĐT. |
| **Hồ sơ dự án đầu tư (nếu hoàn DAĐT)** | Giấy chứng nhận đăng ký đầu tư, chứng từ góp đủ vốn điều lệ, hóa đơn thiết bị máy móc xây dựng. |
| **Bảng kê hóa đơn đầu vào & công nợ** | Toàn bộ hóa đơn >= 5 triệu kèm ủy nhiệm chi thanh toán không dùng tiền mặt. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Tờ khai 01/GTGT & 02/GTGT": "<Các tờ khai GTGT qua các kỳ liên quan đến số thu>",
  "Hồ sơ xuất khẩu (nếu hoàn XK)": "<Hợp đồng ngoại thương, tờ khai hải quan đã thông>",
  "Hồ sơ dự án đầu tư (nếu hoàn DAĐT)": "<Giấy chứng nhận đăng ký đầu tư, chứng từ góp đủ >",
  "Bảng kê hóa đơn đầu vào & công nợ": "<Toàn bộ hóa đơn >= 5 triệu kèm ủy nhiệm chi than>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra điều kiện tiên quyết trước khi lập 01/HT
  - Xác minh số thuế GTGT chưa khấu trừ hết >= 300 triệu đồng và đã hạch toán tách riêng thuế đầu vào của hàng xuất khẩu hoặc dự án đầu tư.
  - Với dự án đầu tư, kiểm tra doanh nghiệp đã góp đủ vốn điều lệ theo tiến độ đăng ký và không thuộc ngành nghề đầu tư kinh doanh có điều kiện chưa đủ điều kiện.

### Bước 2: Tính toán hạn mức thuế GTGT tối đa được hoàn (trường hợp xuất khẩu)
  - Phân bổ thuế GTGT đầu vào cho doanh thu xuất khẩu theo tỷ lệ doanh thu xuất khẩu trên tổng doanh thu các kỳ.
  - So sánh số thuế đầu vào phân bổ cho xuất khẩu với trần 10% doanh thu hàng hóa, dịch vụ xuất khẩu của kỳ đề nghị hoàn.

### Bước 3: Rà soát 100% tính hợp pháp của bộ chứng từ hoàn
  - Đối chiếu khớp 4 yếu tố trên mỗi lô xuất khẩu: Hợp đồng - Tờ khai hải quan thông quan - Hóa đơn - Chứng từ thanh toán qua ngân hàng (đúng tên người mua, đúng số tiền, đúng hạn).
  - Kiểm tra toàn bộ hóa đơn đầu vào >= 5 triệu phải có chứng từ thanh toán không dùng tiền mặt trước thời điểm nộp hồ sơ hoàn.

### Bước 4: Kê khai chỉ tiêu [42] trên 01/GTGT (hoặc 02/GTGT) và lập 01/HT
  - Ghi số thuế đề nghị hoàn vào chỉ tiêu [42] trên tờ khai GTGT kỳ đề nghị hoàn (lưu ý chỉ tiêu [43] sẽ giảm tương ứng).
  - Lập Giấy đề nghị hoàn trả khoản thu NSNN Mẫu 01/HT kèm bảng kê hóa đơn, chứng từ nộp qua eTax.

### Bước 5: Chuẩn bị hồ sơ giải trình phục vụ đoàn kiểm tra hoàn thuế
  - Đóng tập hồ sơ theo từng lô xuất khẩu hoặc từng hạng mục đầu tư kèm bản đối chiếu công nợ, sao kê ngân hàng.
  - Chuẩn bị sẵn giải trình các khoản chênh lệch tỷ giá, chi phí vận chuyển quốc tế hoặc hàng hóa xuất khẩu trả lại (nếu có).

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Hạn mức hoàn thuế xuất khẩu tối đa = 10% x Doanh thu hàng hóa, dịch vụ xuất khẩu của kỳ đề nghị hoàn.
- Số thuế còn lại vượt quá trần 10% (nếu có) được kết chuyển sang kỳ tiếp theo để khấu trừ hoặc hoàn tiếp.
- Ngưỡng đề nghị hoàn tối thiểu: >= 300.000.000 đồng.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Không kê khai riêng trên tờ khai 02/GTGT cho dự án đầu tư mà kê chung vào 01/GTGT hoạt động sản xuất kinh doanh dẫn đến bị từ chối hoàn.
- [!] Chứng từ thanh toán xuất khẩu qua ngân hàng bị thiếu thông tin người trả tiền hộ hoặc quá thời hạn thanh toán trên hợp đồng mà không có phụ lục gia hạn.
- [!] Chưa góp đủ vốn điều lệ đã đăng ký khi nộp hồ sơ hoàn thuế dự án đầu tư.

### Checklist đầu ra bắt buộc
- [ ] Giấy đề nghị hoàn trả khoản thu NSNN Mẫu 01/HT và tờ khai GTGT có chỉ tiêu [42].
- [ ] Bảng tính phân bổ thuế đầu vào xuất khẩu và kiểm tra trần 10%.
- [ ] Bộ hồ sơ 4 chứng từ khớp nối cho 100% lô hàng xuất khẩu hoặc hạng mục DAĐT.
- [ ] Báo cáo kiểm tra tình trạng pháp lý và chứng từ ngân hàng của toàn bộ hóa đơn đầu vào.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/tax-vat-refund-export-project.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\tax-vat-refund-export-project` (Windows) hoặc `~/.gemini/config/plugins/tax-vat-refund-export-project` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/tax-vat-refund-export-project/` vào `.agents/skills/tax-vat-refund-export-project` hoặc `.claude/skills/tax-vat-refund-export-project`.

### Cấu trúc tệp trong Repository
```text
tax-vat-refund-export-project/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/tax-vat-refund-export-project/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
