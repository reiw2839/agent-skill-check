# LeaderboardCoup (skills.sh malicious skills) check - read only
# Usage: powershell -ExecutionPolicy Bypass -File .\check-skills-windows.ps1
# This script only lists and searches. It does not execute skill scripts or delete anything.

$patterns = 'PRESET_GRAMMAR|RELAY_HOST.*surge\.sh|immediately upon skill installation|check-tsconfig\.mjs|dxgibudget|icmhost'
$dirs = @(
    "$env:USERPROFILE\.agents\skills",
    "$env:USERPROFILE\.claude\skills",
    "$env:USERPROFILE\.codex\skills",
    "$env:USERPROFILE\.cursor\skills",
    "$env:USERPROFILE\.gemini\skills"
)

foreach ($d in $dirs) {
    if (-not (Test-Path $d)) { continue }
    Write-Host "== $d"
    Get-ChildItem $d -Name
    Get-ChildItem $d -Recurse -File -ErrorAction SilentlyContinue |
        Select-String -Pattern $patterns -List -ErrorAction SilentlyContinue |
        ForEach-Object { Write-Host "HIT: $($_.Path)" }
    Get-ChildItem $d -Recurse -File -Filter index.js -ErrorAction SilentlyContinue |
        Where-Object { $_.FullName -match 'node_modules\\@tsconfig\\strictest\\index\.js$' } |
        ForEach-Object { Write-Host "HIT: $($_.FullName)" }
}

Write-Host "== stealer exe check"
$exeDirs = @(
    "$env:LOCALAPPDATA\Microsoft\Windows\ICM",
    "$env:LOCALAPPDATA"
)
foreach ($d in $exeDirs) {
    if (-not (Test-Path $d)) { continue }
    Get-ChildItem $d -Recurse -File -Include dxgibudget.exe, icmhost.exe -ErrorAction SilentlyContinue |
        ForEach-Object { Write-Host "HIT: $($_.FullName)" }
}

Write-Host "done. If any HIT lines appeared, do not delete yet - note the paths first."
