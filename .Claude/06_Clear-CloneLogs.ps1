<#
.SYNOPSIS  Archives logs older than N days into a zip, then removes the originals.
.EXAMPLE   .\06_Clear-CloneLogs.ps1 -OlderThanDays 7 -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$Root = (Join-Path $PWD "Clones.Env"),
    [int]$OlderThanDays = 7
)

$logDir = Join-Path $Root "logs"
$old = Get-ChildItem $logDir -Filter *.log | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$OlderThanDays) }
if (-not $old) { Write-Host "No logs older than $OlderThanDays days."; return }

$zip = Join-Path $Root ("archive\logs_{0}.zip" -f (Get-Date -Format yyyyMMdd_HHmm))
if ($PSCmdlet.ShouldProcess($zip, "Archive $($old.Count) logs")) {
    New-Item -ItemType Directory -Force -Path (Split-Path $zip) | Out-Null
    Compress-Archive -Path $old.FullName -DestinationPath $zip
    $old | Remove-Item
    Write-Host "Archived $($old.Count) logs to $zip"
}
