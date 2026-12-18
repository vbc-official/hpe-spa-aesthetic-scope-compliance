#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="359"
SKILL_SLUG="hpe-spa-aesthetic-scope-compliance"
REPO_URL="https://github.com/vbc-official/hpe-spa-aesthetic-scope-compliance.git"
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
  printf '  - %s: %s\n' "Menu dịch vụ & Bảng giá hiện tại" "Danh sách toàn bộ liệu trình đang bán hoặc dự kiến triển khai (chăm sóc da, triệt lông, laser, tiêm, lăn kim, nhấn mí...)."
  printf '  - %s: %s\n' "Danh sách máy móc, thiết bị thẩm mỹ" "Tên thiết bị, công nghệ (HIFU, Laser CO2, IPL, RF, máy hút mụn...), tài liệu hướng dẫn và phân loại thiết bị."
  printf '  - %s: %s\n' "Giấy phép hiện có của cơ sở" "Giấy ĐKKD (ngành nghề chăm sóc da, xăm phun) hoặc Giấy phép hoạt động khám chữa bệnh (nếu đã có)."
  printf '  - %s: %s\n' "Hồ sơ nhân sự thực hiện dịch vụ" "Bằng cấp/chứng chỉ của kỹ thuật viên spa, bác sĩ, điều dưỡng (nếu có)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng phân loại toàn bộ menu dịch vụ Spa theo 3 vùng Xanh - Vàng - Đỏ kèm khuyến nghị điều chỉnh."
  printf '%s\n' "2. [ ] Danh mục kiểm tra thiết bị và vật tư tiêu hao tại cơ sở (loại bỏ vật tư/thuốc cấm vượt phép)."
  printf '%s\n' "3. [ ] Hướng dẫn chuẩn hóa tên dịch vụ, biển hiệu, đồng phục và kịch bản tư vấn cho đội ngũ Sale/Marketing."
  printf '%s\n' "4. [ ] Lộ trình hồ sơ thông báo cơ sở dịch vụ thẩm mỹ (nếu có phun xăm) hoặc nâng cấp lên Phòng khám chuyên khoa."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Phân loại toàn bộ dịch vụ theo 3 vùng ranh giới pháp lý"
  printf '   - %s\n' "Vùng Xanh (Spa được phép làm khi chỉ có ĐKKD): Chăm sóc da bề mặt không xâm lấn, massage, xông hơi, đắp mặt nạ, gội đầu dưỡng sinh, làm sạch da cơ bản."
  printf '   - %s\n' "Vùng Vàng (Cơ sở dịch vụ thẩm mỹ có điều kiện): Phun xăm thẩm mỹ, thêu không sử dụng thuốc gây tê dạng tiêm (phải gửi văn bản thông báo đủ điều kiện tới Sở Y tế trước 10 ngày)."
  printf '   - %s\n' "Vùng Đỏ (Bắt buộc có Giấy phép hoạt động Phòng khám chuyên khoa & Bác sĩ): Mọi thủ thuật có xâm lấn, gây chảy máu, sử dụng thuốc gây tê dạng tiêm, tiêm Filler/Botox/Mesotherapy, Laser xâm lấn/bắn xóa sắc tố sâu, căng chỉ, cắt mí."
  printf '%s\n' "2. Kiểm tra phân loại thiết bị và thuốc sử dụng tại cơ sở"
  printf '   - %s\n' "Rà soát các máy công nghệ cao (Laser, HIFU, RF): nếu máy được phân loại là Trang thiết bị y tế có tác động xâm lấn hoặc điều trị bệnh lý da, Spa không được tự ý sử dụng."
  printf '   - %s\n' "Loại bỏ hoàn toàn thuốc kê đơn, thuốc gây tê dạng tiêm (Lidocaine tiêm), dịch truyền trắng, chất làm đầy khỏi cơ sở nếu chưa có Giấy phép phòng khám."
  printf '%s\n' "3. Chuẩn hóa tên gọi dịch vụ, biển hiệu và truyền thông"
  printf '   - %s\n' "Sửa tên gọi menu dịch vụ: không dùng chữ 'Phòng khám', 'Bác sĩ da liễu', 'Điều trị nám/mụn/sẹo rỗ chuẩn y khoa' khi chỉ là Spa; chuyển sang 'Chăm sóc da mụn/nám', 'Thư giãn'."
  printf '   - %s\n' "Không mặc áo blouse trắng, không treo bảng tên 'Bác sĩ/Y sĩ' cho kỹ thuật viên spa để tránh gây hiểu nhầm cho khách hàng và cơ quan thanh tra."
  printf '%s\n' "4. Lập lộ trình nâng cấp pháp lý (nếu muốn làm dịch vụ Vùng Đỏ)"
  printf '   - %s\n' "Nếu muốn cung cấp dịch vụ tiêm chất làm đầy, laser điều trị hoặc tiểu phẫu thẩm mỹ, lập kế hoạch tách lập Phòng khám chuyên khoa Da liễu hoặc Thẩm mỹ có Bác sĩ đứng tên chuyên môn."
  printf '   - %s\n' "Nếu có làm phun xăm thẩm mỹ, thực hiện tập huấn phòng chống lây nhiễm qua đường máu/dịch sinh học và nộp văn bản thông báo đủ điều kiện lên Sở Y tế."
  printf '%s\n' "5. Thiết lập kiểm tra tuân thủ định kỳ tại cơ sở"
  printf '   - %s\n' "Đào tạo đội ngũ tư vấn viên (Sale) không tư vấn sai sự thật hoặc hứa hẹn thực hiện dịch vụ xâm lấn 'chui' ngoài danh mục được phép."
  printf '   - %s\n' "Kiểm tra kho vật tư định kỳ hàng tháng để đảm bảo không tồn trữ kim tiêm, thuốc tiêm hoặc mỹ phẩm không rõ nguồn gốc xuất xứ."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc nhận diện ranh giới y tế: Có xâm lấn qua lớp thượng bì (gây chảy máu) HOẶC Có dùng thuốc tiêm/thuốc kê đơn HOẶC Có dùng thiết bị y tế điều trị bệnh lý -> BẮT BUỘC có Giấy phép hoạt động Khám chữa bệnh."
  printf '  * %s\n' "Cơ sở phun xăm thẩm mỹ: Chỉ được dùng thuốc tê bôi ngoài da, không dùng tê tiêm; phải thông báo đủ điều kiện tới Sở Y tế trước khi hoạt động ít nhất 10 ngày."
  printf '  * %s\n' "Mức phạt hành nghề không phép theo Nghị định 117/2020/NĐ-CP rất nặng (lên tới 40-50 triệu đồng cá nhân / 80-100 triệu đồng tổ chức và đình chỉ hoạt động 12-24 tháng)."
    ;;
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
