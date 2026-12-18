#!/usr/bin/env python3
"""Python runner and input validator for tax-vat-refund-export-project."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "030",
  "slug": "tax-vat-refund-export-project",
  "title": "Lập hồ sơ hoàn thuế GTGT xuất khẩu và dự án đầu tư",
  "description": "Thẩm định điều kiện, tính toán hạn mức hoàn thuế GTGT cho hoạt động xuất khẩu và dự án đầu tư mới/mở rộng theo Luật Thuế GTGT 48/2024/QH15, chuẩn bị bộ hồ sơ 01/HT tránh bị loại thuế khi kiểm tra trước hoàn.",
  "category": "Thuế & Kế toán Doanh nghiệp 2026",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Tờ khai 01/GTGT & 02/GTGT",
      "detail": "Các tờ khai GTGT qua các kỳ liên quan đến số thuế đề nghị hoàn và chỉ tiêu [42] đề nghị hoàn."
    },
    {
      "field": "Hồ sơ xuất khẩu (nếu hoàn XK)",
      "detail": "Hợp đồng ngoại thương, tờ khai hải quan đã thông quan, chứng từ thanh toán qua ngân hàng, hóa đơn thương mại/HĐĐT."
    },
    {
      "field": "Hồ sơ dự án đầu tư (nếu hoàn DAĐT)",
      "detail": "Giấy chứng nhận đăng ký đầu tư, chứng từ góp đủ vốn điều lệ, hóa đơn thiết bị máy móc xây dựng."
    },
    {
      "field": "Bảng kê hóa đơn đầu vào & công nợ",
      "detail": "Toàn bộ hóa đơn >= 5 triệu kèm ủy nhiệm chi thanh toán không dùng tiền mặt."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra điều kiện tiên quyết trước khi lập 01/HT",
      "actions": [
        "Xác minh số thuế GTGT chưa khấu trừ hết >= 300 triệu đồng và đã hạch toán tách riêng thuế đầu vào của hàng xuất khẩu hoặc dự án đầu tư.",
        "Với dự án đầu tư, kiểm tra doanh nghiệp đã góp đủ vốn điều lệ theo tiến độ đăng ký và không thuộc ngành nghề đầu tư kinh doanh có điều kiện chưa đủ điều kiện."
      ]
    },
    {
      "stepTitle": "Tính toán hạn mức thuế GTGT tối đa được hoàn (trường hợp xuất khẩu)",
      "actions": [
        "Phân bổ thuế GTGT đầu vào cho doanh thu xuất khẩu theo tỷ lệ doanh thu xuất khẩu trên tổng doanh thu các kỳ.",
        "So sánh số thuế đầu vào phân bổ cho xuất khẩu với trần 10% doanh thu hàng hóa, dịch vụ xuất khẩu của kỳ đề nghị hoàn."
      ]
    },
    {
      "stepTitle": "Rà soát 100% tính hợp pháp của bộ chứng từ hoàn",
      "actions": [
        "Đối chiếu khớp 4 yếu tố trên mỗi lô xuất khẩu: Hợp đồng - Tờ khai hải quan thông quan - Hóa đơn - Chứng từ thanh toán qua ngân hàng (đúng tên người mua, đúng số tiền, đúng hạn).",
        "Kiểm tra toàn bộ hóa đơn đầu vào >= 5 triệu phải có chứng từ thanh toán không dùng tiền mặt trước thời điểm nộp hồ sơ hoàn."
      ]
    },
    {
      "stepTitle": "Kê khai chỉ tiêu [42] trên 01/GTGT (hoặc 02/GTGT) và lập 01/HT",
      "actions": [
        "Ghi số thuế đề nghị hoàn vào chỉ tiêu [42] trên tờ khai GTGT kỳ đề nghị hoàn (lưu ý chỉ tiêu [43] sẽ giảm tương ứng).",
        "Lập Giấy đề nghị hoàn trả khoản thu NSNN Mẫu 01/HT kèm bảng kê hóa đơn, chứng từ nộp qua eTax."
      ]
    },
    {
      "stepTitle": "Chuẩn bị hồ sơ giải trình phục vụ đoàn kiểm tra hoàn thuế",
      "actions": [
        "Đóng tập hồ sơ theo từng lô xuất khẩu hoặc từng hạng mục đầu tư kèm bản đối chiếu công nợ, sao kê ngân hàng.",
        "Chuẩn bị sẵn giải trình các khoản chênh lệch tỷ giá, chi phí vận chuyển quốc tế hoặc hàng hóa xuất khẩu trả lại (nếu có)."
      ]
    }
  ],
  "rules": [
    "Hạn mức hoàn thuế xuất khẩu tối đa = 10% x Doanh thu hàng hóa, dịch vụ xuất khẩu của kỳ đề nghị hoàn.",
    "Số thuế còn lại vượt quá trần 10% (nếu có) được kết chuyển sang kỳ tiếp theo để khấu trừ hoặc hoàn tiếp.",
    "Ngưỡng đề nghị hoàn tối thiểu: >= 300.000.000 đồng."
  ],
  "pitfalls": [
    "Không kê khai riêng trên tờ khai 02/GTGT cho dự án đầu tư mà kê chung vào 01/GTGT hoạt động sản xuất kinh doanh dẫn đến bị từ chối hoàn.",
    "Chứng từ thanh toán xuất khẩu qua ngân hàng bị thiếu thông tin người trả tiền hộ hoặc quá thời hạn thanh toán trên hợp đồng mà không có phụ lục gia hạn.",
    "Chưa góp đủ vốn điều lệ đã đăng ký khi nộp hồ sơ hoàn thuế dự án đầu tư."
  ],
  "checklist": [
    "Giấy đề nghị hoàn trả khoản thu NSNN Mẫu 01/HT và tờ khai GTGT có chỉ tiêu [42].",
    "Bảng tính phân bổ thuế đầu vào xuất khẩu và kiểm tra trần 10%.",
    "Bộ hồ sơ 4 chứng từ khớp nối cho 100% lô hàng xuất khẩu hoặc hạng mục DAĐT.",
    "Báo cáo kiểm tra tình trạng pháp lý và chứng từ ngân hàng của toàn bộ hóa đơn đầu vào."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
