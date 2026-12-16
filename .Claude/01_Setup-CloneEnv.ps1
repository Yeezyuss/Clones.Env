<#
.SYNOPSIS  Creates the Clones.Env folder layout and a Python virtual environment.
.EXAMPLE   .\01_Setup-CloneEnv.ps1 -Root C:\Clones.Env
#>
param([string]$Root = (Join-Path $PWD "Clones.Env"))

$dirs = "configs","logs","models","checkpoints","archive"
foreach ($d in $dirs) {
    $p = Join-Path $Root $d
    if (-not (Test-Path $p)) { New-Item -ItemType Directory -Path $p | Out-Null; Write-Host "[+] created $p" }
    else { Write-Host "[=] exists  $p" }
}

$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) { Write-Warning "Python not found. Install Python 3.10+ and re-run."; exit 1 }

$venv = Join-Path $Root ".venv"
if (-not (Test-Path $venv)) {
    python -m venv $venv
    Write-Host "[+] virtual environment created"
}

$req = Join-Path $Root "requirements.txt"
if (-not (Test-Path $req)) {
    "numpy`ntorch`nmujoco`npybullet`ngymnasium" | Set-Content $req
    Write-Host "[+] starter requirements.txt written"
}
Write-Host "Setup complete. Next: 02_Test-CloneEnvHealth.ps1"
