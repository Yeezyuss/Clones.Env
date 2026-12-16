<#
.SYNOPSIS  Shows an ASCII progress bar per clone by reading the last 'step X/Y' line of each log.
#>
param(
    [string]$Root = (Join-Path $PWD "Clones.Env"),
    [int]$RefreshSeconds = 5
)

function Get-Bar($pct) {
    $filled = [int]($pct / 5)
    "[" + ("#" * $filled) + ("-" * (20 - $filled)) + "]"
}

while ($true) {
    Clear-Host
    Write-Host "CLONES.ENV FLEET MONITOR  $(Get-Date -Format s)`n"
    Get-ChildItem (Join-Path $Root "logs") -Filter "clone_*.log" |
        Where-Object { $_.Name -notlike "*.err.log" } | ForEach-Object {
        $last = Get-Content $_.FullName -Tail 20 | Where-Object { $_ -match "step\s+(\d+)\s*/\s*(\d+)" } | Select-Object -Last 1
        if ($last -match "step\s+(\d+)\s*/\s*(\d+)") {
            $pct = [math]::Round(100 * [int]$Matches[1] / [int]$Matches[2])
            "{0,-10} {1} {2,3}%  step {3}/{4}" -f $_.BaseName, (Get-Bar $pct), $pct, $Matches[1], $Matches[2]
        } else { "{0,-10} waiting for data..." -f $_.BaseName }
    }
    Write-Host "`nCtrl+C to exit"
    Start-Sleep -Seconds $RefreshSeconds
}
