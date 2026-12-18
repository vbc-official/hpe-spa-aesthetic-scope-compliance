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
