#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="030"
SKILL_SLUG="tax-vat-refund-export-project"
REPO_URL="https://github.com/vbc-official/tax-vat-refund-export-project.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Tờ khai 01/GTGT & 02/GTGT" "Các tờ khai GTGT qua các kỳ liên quan đến số thuế đề nghị hoàn và chỉ tiêu [42] đề nghị hoàn."
  printf '  - %s: %s\n' "Hồ sơ xuất khẩu (nếu hoàn XK)" "Hợp đồng ngoại thương, tờ khai hải quan đã thông quan, chứng từ thanh toán qua ngân hàng, hóa đơn thương mại/HĐĐT."
  printf '  - %s: %s\n' "Hồ sơ dự án đầu tư (nếu hoàn DAĐT)" "Giấy chứng nhận đăng ký đầu tư, chứng từ góp đủ vốn điều lệ, hóa đơn thiết bị máy móc xây dựng."
  printf '  - %s: %s\n' "Bảng kê hóa đơn đầu vào & công nợ" "Toàn bộ hóa đơn >= 5 triệu kèm ủy nhiệm chi thanh toán không dùng tiền mặt."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Giấy đề nghị hoàn trả khoản thu NSNN Mẫu 01/HT và tờ khai GTGT có chỉ tiêu [42]."
  printf '%s\n' "2. [ ] Bảng tính phân bổ thuế đầu vào xuất khẩu và kiểm tra trần 10%."
  printf '%s\n' "3. [ ] Bộ hồ sơ 4 chứng từ khớp nối cho 100% lô hàng xuất khẩu hoặc hạng mục DAĐT."
  printf '%s\n' "4. [ ] Báo cáo kiểm tra tình trạng pháp lý và chứng từ ngân hàng của toàn bộ hóa đơn đầu vào."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
