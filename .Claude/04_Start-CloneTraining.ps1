<#
.SYNOPSIS  Launches training for every clone config, limited to N parallel jobs.
.NOTES     Expects train.py in the root: python train.py --config <file.json>
#>
param(
    [string]$Root = (Join-Path $PWD "Clones.Env"),
    [int]$MaxParallel = 4
)

$cfgs = Get-ChildItem (Join-Path $Root "configs") -Filter *.json
$logs = Join-Path $Root "logs"
New-Item -ItemType Directory -Force -Path $logs | Out-Null
$running = @()

foreach ($c in $cfgs) {
    while (($running | Where-Object { -not $_.HasExited }).Count -ge $MaxParallel) { Start-Sleep -Seconds 2 }
    $name = $c.BaseName
    $p = Start-Process python -ArgumentList "train.py --config `"$($c.FullName)`"" `
         -WorkingDirectory $Root -NoNewWindow -PassThru `
         -RedirectStandardOutput (Join-Path $logs "$name.log") `
         -RedirectStandardError  (Join-Path $logs "$name.err.log")
    $running += $p
    Write-Host "[>] started $name (PID $($p.Id))"
}
$running | Wait-Process
Write-Host "All clones finished."
