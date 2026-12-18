<#
.SYNOPSIS
PowerShell runner for standalone skill repository tax-vat-refund-export-project.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/tax-vat-refund-export-project'
)

$ErrorActionPreference = 'Stop'
$SkillId = '030'
$SkillSlug = 'tax-vat-refund-export-project'
$RepoUrl = 'https://github.com/vbc-official/tax-vat-refund-export-project.git'

$RequiredInputs = @(
    @{ Field = 'Tờ khai 01/GTGT & 02/GTGT'; Detail = 'Các tờ khai GTGT qua các kỳ liên quan đến số thuế đề nghị hoàn và chỉ tiêu [42] đề nghị hoàn.' },
    @{ Field = 'Hồ sơ xuất khẩu (nếu hoàn XK)'; Detail = 'Hợp đồng ngoại thương, tờ khai hải quan đã thông quan, chứng từ thanh toán qua ngân hàng, hóa đơn thương mại/HĐĐT.' },
    @{ Field = 'Hồ sơ dự án đầu tư (nếu hoàn DAĐT)'; Detail = 'Giấy chứng nhận đăng ký đầu tư, chứng từ góp đủ vốn điều lệ, hóa đơn thiết bị máy móc xây dựng.' },
    @{ Field = 'Bảng kê hóa đơn đầu vào & công nợ'; Detail = 'Toàn bộ hóa đơn >= 5 triệu kèm ủy nhiệm chi thanh toán không dùng tiền mặt.' }
)
$Checklist = @(
    'Giấy đề nghị hoàn trả khoản thu NSNN Mẫu 01/HT và tờ khai GTGT có chỉ tiêu [42].',
    'Bảng tính phân bổ thuế đầu vào xuất khẩu và kiểm tra trần 10%.',
    'Bộ hồ sơ 4 chứng từ khớp nối cho 100% lô hàng xuất khẩu hoặc hạng mục DAĐT.',
    'Báo cáo kiểm tra tình trạng pháp lý và chứng từ ngân hàng của toàn bộ hóa đơn đầu vào.'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm tra điều kiện tiên quyết trước khi lập 01/HT'; Actions = @('Xác minh số thuế GTGT chưa khấu trừ hết >= 300 triệu đồng và đã hạch toán tách riêng thuế đầu vào của hàng xuất khẩu hoặc dự án đầu tư.', 'Với dự án đầu tư, kiểm tra doanh nghiệp đã góp đủ vốn điều lệ theo tiến độ đăng ký và không thuộc ngành nghề đầu tư kinh doanh có điều kiện chưa đủ điều kiện.') },
    @{ Step = 'Tính toán hạn mức thuế GTGT tối đa được hoàn (trường hợp xuất khẩu)'; Actions = @('Phân bổ thuế GTGT đầu vào cho doanh thu xuất khẩu theo tỷ lệ doanh thu xuất khẩu trên tổng doanh thu các kỳ.', 'So sánh số thuế đầu vào phân bổ cho xuất khẩu với trần 10% doanh thu hàng hóa, dịch vụ xuất khẩu của kỳ đề nghị hoàn.') },
    @{ Step = 'Rà soát 100% tính hợp pháp của bộ chứng từ hoàn'; Actions = @('Đối chiếu khớp 4 yếu tố trên mỗi lô xuất khẩu: Hợp đồng - Tờ khai hải quan thông quan - Hóa đơn - Chứng từ thanh toán qua ngân hàng (đúng tên người mua, đúng số tiền, đúng hạn).', 'Kiểm tra toàn bộ hóa đơn đầu vào >= 5 triệu phải có chứng từ thanh toán không dùng tiền mặt trước thời điểm nộp hồ sơ hoàn.') },
    @{ Step = 'Kê khai chỉ tiêu [42] trên 01/GTGT (hoặc 02/GTGT) và lập 01/HT'; Actions = @('Ghi số thuế đề nghị hoàn vào chỉ tiêu [42] trên tờ khai GTGT kỳ đề nghị hoàn (lưu ý chỉ tiêu [43] sẽ giảm tương ứng).', 'Lập Giấy đề nghị hoàn trả khoản thu NSNN Mẫu 01/HT kèm bảng kê hóa đơn, chứng từ nộp qua eTax.') },
    @{ Step = 'Chuẩn bị hồ sơ giải trình phục vụ đoàn kiểm tra hoàn thuế'; Actions = @('Đóng tập hồ sơ theo từng lô xuất khẩu hoặc từng hạng mục đầu tư kèm bản đối chiếu công nợ, sao kê ngân hàng.', 'Chuẩn bị sẵn giải trình các khoản chênh lệch tỷ giá, chi phí vận chuyển quốc tế hoặc hàng hóa xuất khẩu trả lại (nếu có).') }
)
$Rules = @(
    'Hạn mức hoàn thuế xuất khẩu tối đa = 10% x Doanh thu hàng hóa, dịch vụ xuất khẩu của kỳ đề nghị hoàn.',
    'Số thuế còn lại vượt quá trần 10% (nếu có) được kết chuyển sang kỳ tiếp theo để khấu trừ hoặc hoàn tiếp.',
    'Ngưỡng đề nghị hoàn tối thiểu: >= 300.000.000 đồng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lập hồ sơ hoàn thuế GTGT xuất khẩu và dự án đầu tư'
            Category = 'Thuế & Kế toán Doanh nghiệp 2026'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
