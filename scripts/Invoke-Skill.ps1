<#
.SYNOPSIS
PowerShell runner for standalone skill repository hpe-spa-aesthetic-scope-compliance.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hpe-spa-aesthetic-scope-compliance'
)

$ErrorActionPreference = 'Stop'
$SkillId = '359'
$SkillSlug = 'hpe-spa-aesthetic-scope-compliance'
$RepoUrl = 'https://github.com/vbc-official/hpe-spa-aesthetic-scope-compliance.git'

$RequiredInputs = @(
    @{ Field = 'Menu dịch vụ & Bảng giá hiện tại'; Detail = 'Danh sách toàn bộ liệu trình đang bán hoặc dự kiến triển khai (chăm sóc da, triệt lông, laser, tiêm, lăn kim, nhấn mí...).' },
    @{ Field = 'Danh sách máy móc, thiết bị thẩm mỹ'; Detail = 'Tên thiết bị, công nghệ (HIFU, Laser CO2, IPL, RF, máy hút mụn...), tài liệu hướng dẫn và phân loại thiết bị.' },
    @{ Field = 'Giấy phép hiện có của cơ sở'; Detail = 'Giấy ĐKKD (ngành nghề chăm sóc da, xăm phun) hoặc Giấy phép hoạt động khám chữa bệnh (nếu đã có).' },
    @{ Field = 'Hồ sơ nhân sự thực hiện dịch vụ'; Detail = 'Bằng cấp/chứng chỉ của kỹ thuật viên spa, bác sĩ, điều dưỡng (nếu có).' }
)
$Checklist = @(
    'Bảng phân loại toàn bộ menu dịch vụ Spa theo 3 vùng Xanh - Vàng - Đỏ kèm khuyến nghị điều chỉnh.',
    'Danh mục kiểm tra thiết bị và vật tư tiêu hao tại cơ sở (loại bỏ vật tư/thuốc cấm vượt phép).',
    'Hướng dẫn chuẩn hóa tên dịch vụ, biển hiệu, đồng phục và kịch bản tư vấn cho đội ngũ Sale/Marketing.',
    'Lộ trình hồ sơ thông báo cơ sở dịch vụ thẩm mỹ (nếu có phun xăm) hoặc nâng cấp lên Phòng khám chuyên khoa.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kiểm soát phạm vi hoạt động Spa và Thẩm mỹ viện tránh vượt phép y tế'
            Category = 'Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
