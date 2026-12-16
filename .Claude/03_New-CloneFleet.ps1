<#
.SYNOPSIS  Generates one JSON config per clone with unique ids and random seeds.
.EXAMPLE   .\03_New-CloneFleet.ps1 -Count 24 -Root .\Clones.Env
#>
param(
    [int]$Count = 24,
    [string]$Root = (Join-Path $PWD "Clones.Env"),
    [int]$MaxSteps = 10000,
    [double]$LearningRate = 0.0003
)

$cfgDir = Join-Path $Root "configs"
New-Item -ItemType Directory -Force -Path $cfgDir | Out-Null

1..$Count | ForEach-Object {
    $id = "clone_{0:D3}" -f $_
    $cfg = [ordered]@{
        id            = $id
        seed          = Get-Random -Minimum 1 -Maximum 1000000
        max_steps     = $MaxSteps
        learning_rate = $LearningRate
        task          = "arm_reach_grasp"
        created       = (Get-Date).ToString("s")
    }
    $cfg | ConvertTo-Json | Set-Content (Join-Path $cfgDir "$id.json")
}
Write-Host "Generated $Count clone configs in $cfgDir"
