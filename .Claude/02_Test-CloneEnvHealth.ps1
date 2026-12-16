<#
.SYNOPSIS  Checks the machine is ready to train a clone fleet.
#>
$results = @()
function Add-Check($name, $ok, $detail) {
    $script:results += [pscustomobject]@{ Check = $name; Status = $(if ($ok) {"PASS"} else {"FAIL"}); Detail = $detail }
}

$py = Get-Command python -ErrorAction SilentlyContinue
Add-Check "Python" ([bool]$py) $(if ($py) { (python --version 2>&1) } else { "not found" })

$git = Get-Command git -ErrorAction SilentlyContinue
Add-Check "Git" ([bool]$git) $(if ($git) { (git --version) } else { "not found" })

$gpu = Get-Command nvidia-smi -ErrorAction SilentlyContinue
Add-Check "NVIDIA GPU" ([bool]$gpu) $(if ($gpu) { (nvidia-smi --query-gpu=name,memory.total --format=csv,noheader | Select-Object -First 1) } else { "nvidia-smi not found (CPU only)" })

$drive = Get-PSDrive -Name (Get-Location).Drive.Name
$freeGB = [math]::Round($drive.Free / 1GB, 1)
Add-Check "Disk free" ($freeGB -ge 20) "$freeGB GB (need >= 20 GB)"

$os = Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue
if ($os) {
    $ramGB = [math]::Round($os.FreePhysicalMemory / 1MB, 1)
    Add-Check "Free RAM" ($ramGB -ge 8) "$ramGB GB (need >= 8 GB)"
}

$results | Format-Table -AutoSize
if ($results.Status -contains "FAIL") { Write-Warning "Some checks failed."; exit 1 }
Write-Host "All checks passed." -ForegroundColor Green
