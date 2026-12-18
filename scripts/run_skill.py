#!/usr/bin/env python3
"""Python runner and input validator for hpe-spa-aesthetic-scope-compliance."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "359",
  "slug": "hpe-spa-aesthetic-scope-compliance",
  "title": "Kiểm soát phạm vi hoạt động Spa và Thẩm mỹ viện tránh vượt phép y tế",
  "description": "Phân định rạch ròi giữa dịch vụ chăm sóc da/làm đẹp thông thường (Spa) với các kỹ thuật xâm lấn bắt buộc phải có Giấy phép hoạt động Phòng khám chuyên khoa Da liễu hoặc Phẫu thuật thẩm mỹ.",
  "category": "Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Menu dịch vụ & Bảng giá hiện tại",
      "detail": "Danh sách toàn bộ liệu trình đang bán hoặc dự kiến triển khai (chăm sóc da, triệt lông, laser, tiêm, lăn kim, nhấn mí...)."
    },
    {
      "field": "Danh sách máy móc, thiết bị thẩm mỹ",
      "detail": "Tên thiết bị, công nghệ (HIFU, Laser CO2, IPL, RF, máy hút mụn...), tài liệu hướng dẫn và phân loại thiết bị."
    },
    {
      "field": "Giấy phép hiện có của cơ sở",
      "detail": "Giấy ĐKKD (ngành nghề chăm sóc da, xăm phun) hoặc Giấy phép hoạt động khám chữa bệnh (nếu đã có)."
    },
    {
      "field": "Hồ sơ nhân sự thực hiện dịch vụ",
      "detail": "Bằng cấp/chứng chỉ của kỹ thuật viên spa, bác sĩ, điều dưỡng (nếu có)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân loại toàn bộ dịch vụ theo 3 vùng ranh giới pháp lý",
      "actions": [
        "Vùng Xanh (Spa được phép làm khi chỉ có ĐKKD): Chăm sóc da bề mặt không xâm lấn, massage, xông hơi, đắp mặt nạ, gội đầu dưỡng sinh, làm sạch da cơ bản.",
        "Vùng Vàng (Cơ sở dịch vụ thẩm mỹ có điều kiện): Phun xăm thẩm mỹ, thêu không sử dụng thuốc gây tê dạng tiêm (phải gửi văn bản thông báo đủ điều kiện tới Sở Y tế trước 10 ngày).",
        "Vùng Đỏ (Bắt buộc có Giấy phép hoạt động Phòng khám chuyên khoa & Bác sĩ): Mọi thủ thuật có xâm lấn, gây chảy máu, sử dụng thuốc gây tê dạng tiêm, tiêm Filler/Botox/Mesotherapy, Laser xâm lấn/bắn xóa sắc tố sâu, căng chỉ, cắt mí."
      ]
    },
    {
      "stepTitle": "Kiểm tra phân loại thiết bị và thuốc sử dụng tại cơ sở",
      "actions": [
        "Rà soát các máy công nghệ cao (Laser, HIFU, RF): nếu máy được phân loại là Trang thiết bị y tế có tác động xâm lấn hoặc điều trị bệnh lý da, Spa không được tự ý sử dụng.",
        "Loại bỏ hoàn toàn thuốc kê đơn, thuốc gây tê dạng tiêm (Lidocaine tiêm), dịch truyền trắng, chất làm đầy khỏi cơ sở nếu chưa có Giấy phép phòng khám."
      ]
    },
    {
      "stepTitle": "Chuẩn hóa tên gọi dịch vụ, biển hiệu và truyền thông",
      "actions": [
        "Sửa tên gọi menu dịch vụ: không dùng chữ 'Phòng khám', 'Bác sĩ da liễu', 'Điều trị nám/mụn/sẹo rỗ chuẩn y khoa' khi chỉ là Spa; chuyển sang 'Chăm sóc da mụn/nám', 'Thư giãn'.",
        "Không mặc áo blouse trắng, không treo bảng tên 'Bác sĩ/Y sĩ' cho kỹ thuật viên spa để tránh gây hiểu nhầm cho khách hàng và cơ quan thanh tra."
      ]
    },
    {
      "stepTitle": "Lập lộ trình nâng cấp pháp lý (nếu muốn làm dịch vụ Vùng Đỏ)",
      "actions": [
        "Nếu muốn cung cấp dịch vụ tiêm chất làm đầy, laser điều trị hoặc tiểu phẫu thẩm mỹ, lập kế hoạch tách lập Phòng khám chuyên khoa Da liễu hoặc Thẩm mỹ có Bác sĩ đứng tên chuyên môn.",
        "Nếu có làm phun xăm thẩm mỹ, thực hiện tập huấn phòng chống lây nhiễm qua đường máu/dịch sinh học và nộp văn bản thông báo đủ điều kiện lên Sở Y tế."
      ]
    },
    {
      "stepTitle": "Thiết lập kiểm tra tuân thủ định kỳ tại cơ sở",
      "actions": [
        "Đào tạo đội ngũ tư vấn viên (Sale) không tư vấn sai sự thật hoặc hứa hẹn thực hiện dịch vụ xâm lấn 'chui' ngoài danh mục được phép.",
        "Kiểm tra kho vật tư định kỳ hàng tháng để đảm bảo không tồn trữ kim tiêm, thuốc tiêm hoặc mỹ phẩm không rõ nguồn gốc xuất xứ."
      ]
    }
  ],
  "rules": [
    "Quy tắc nhận diện ranh giới y tế: Có xâm lấn qua lớp thượng bì (gây chảy máu) HOẶC Có dùng thuốc tiêm/thuốc kê đơn HOẶC Có dùng thiết bị y tế điều trị bệnh lý -> BẮT BUỘC có Giấy phép hoạt động Khám chữa bệnh.",
    "Cơ sở phun xăm thẩm mỹ: Chỉ được dùng thuốc tê bôi ngoài da, không dùng tê tiêm; phải thông báo đủ điều kiện tới Sở Y tế trước khi hoạt động ít nhất 10 ngày.",
    "Mức phạt hành nghề không phép theo Nghị định 117/2020/NĐ-CP rất nặng (lên tới 40-50 triệu đồng cá nhân / 80-100 triệu đồng tổ chức và đình chỉ hoạt động 12-24 tháng)."
  ],
  "pitfalls": [
    "Tin rằng chỉ cần thuê 'bác sĩ dạo' đến tiêm Filler/Botox tại Spa mà không cần Giấy phép hoạt động phòng khám cho địa điểm đó.",
    "Tồn trữ sẵn kim tiêm, ống thuốc tê Lidocaine hoặc tinh chất tiêm Mesotherapy trong tủ Spa dù không ghi trên menu công khai.",
    "Quảng cáo trên Facebook/TikTok dùng từ 'điều trị dứt điểm', 'chuẩn y khoa', 'bác sĩ thăm khám' trong khi giấy phép chỉ là hộ kinh doanh Spa chăm sóc da."
  ],
  "checklist": [
    "Bảng phân loại toàn bộ menu dịch vụ Spa theo 3 vùng Xanh - Vàng - Đỏ kèm khuyến nghị điều chỉnh.",
    "Danh mục kiểm tra thiết bị và vật tư tiêu hao tại cơ sở (loại bỏ vật tư/thuốc cấm vượt phép).",
    "Hướng dẫn chuẩn hóa tên dịch vụ, biển hiệu, đồng phục và kịch bản tư vấn cho đội ngũ Sale/Marketing.",
    "Lộ trình hồ sơ thông báo cơ sở dịch vụ thẩm mỹ (nếu có phun xăm) hoặc nâng cấp lên Phòng khám chuyên khoa."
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
