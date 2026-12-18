import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
