# Installs the AdSense Claude Code skill into $env:USERPROFILE\.claude\skills\adsense
$ErrorActionPreference = "Stop"

$repo = "https://github.com/<your-username>/adsense-skill.git"
$dest = Join-Path $env:USERPROFILE ".claude\skills"
$tmp  = Join-Path $env:TEMP ("adsense-skill-" + [System.Guid]::NewGuid().ToString())

Write-Host "Cloning AdSense skill..."
git clone --depth 1 $repo $tmp

New-Item -ItemType Directory -Force -Path $dest | Out-Null
$target = Join-Path $dest "adsense"
if (Test-Path $target) { Remove-Item -Recurse -Force $target }
Copy-Item -Recurse (Join-Path $tmp "adsense") $target
Remove-Item -Recurse -Force $tmp

Write-Host "Installed to $target"
Write-Host "Restart Claude Code, then run: /adsense https://example.com"
