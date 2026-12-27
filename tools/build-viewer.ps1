# Build viewer.html from viewer.template.html + out/sg90-lego-fit-demo.glb
# The GLB is inlined as base64 so viewer.html works when opened directly from disk.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$template = Join-Path $root 'viewer.template.html'
$glb      = Join-Path $root 'out\sg90-lego-fit-demo.glb'
$output   = Join-Path $root 'viewer.html'

if (-not (Test-Path $glb)) { throw "Missing $glb - build the fit demo GLB with Sculta first." }
$html = Get-Content -Raw -Encoding UTF8 $template
$b64  = [Convert]::ToBase64String([IO.File]::ReadAllBytes($glb))
if ($html -notmatch '__GLB_BASE64__') { throw 'Placeholder __GLB_BASE64__ not found in viewer.template.html' }
$html = $html.Replace('__GLB_BASE64__', $b64)
[IO.File]::WriteAllText($output, $html, (New-Object System.Text.UTF8Encoding($false)))
$mb = [Math]::Round((Get-Item $output).Length / 1MB, 2)
Write-Host "Built $output ($mb MB, GLB $([Math]::Round((Get-Item $glb).Length / 1KB)) KB)"
