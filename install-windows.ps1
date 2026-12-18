# Installiert alle Skills für Claude Code auf Windows (ersetzt alte Versionen).
# Aufruf in PowerShell:
#   irm https://raw.githubusercontent.com/hdbsugwt/laden-website-kit/main/install-windows.ps1 | iex
$ErrorActionPreference = 'Continue'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Host "Git fehlt. Installiere es mit:  winget install --id Git.Git -e" -ForegroundColor Yellow
  Write-Host "Danach PowerShell neu öffnen und den Befehl nochmal ausführen."
  return
}

$Claude = Join-Path $env:USERPROFILE '.claude'
$S = Join-Path $Claude 'skills'
$T = Join-Path ([IO.Path]::GetTempPath()) ("skills-" + [guid]::NewGuid())
New-Item -ItemType Directory -Force -Path $S, $T | Out-Null

function Clone($repo, $name) {
  git clone -q --depth 1 "https://github.com/$repo" (Join-Path $T $name) 2>$null
  return ($LASTEXITCODE -eq 0)
}
function Put($src) {
  $dst = Join-Path $S (Split-Path $src -Leaf)
  if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
  Copy-Item -Recurse $src $dst
  Write-Host "  + $(Split-Path $src -Leaf)"
}

try {
  Write-Host "Lade Skills ..."
  if (Clone 'anthropics/skills' 'a') {
    'frontend-design','web-artifacts-builder','theme-factory','webapp-testing','canvas-design' |
      ForEach-Object { Put (Join-Path $T "a\skills\$_") }
  }
  if (Clone 'mattpocock/skills' 'mp') {
    'grill-me','grilling' | ForEach-Object { Put (Join-Path $T "mp\skills\productivity\$_") }
  }
  if (Clone 'DietrichGebert/ponytail' 'pt') {
    Get-ChildItem -Directory (Join-Path $T 'pt\skills') | ForEach-Object { Put $_.FullName }
  }
  if (Clone 'multica-ai/andrej-karpathy-skills' 'k') { Put (Join-Path $T 'k\skills\karpathy-guidelines') }
  if (Clone 'Jakeschincariol/instagram-agent-skill' 'ig') { Get-ChildItem (Join-Path $T 'ig\skills') -Directory | ForEach-Object { Put $_.FullName } }
  if (Clone 'Leonxlnx/taste-skill' 'ts') { Put (Join-Path $T 'ts\skills\taste-skill') }
  if (Clone 'nextlevelbuilder/ui-ux-pro-max-skill' 'ux') {
    'ui-ux-pro-max','ui-styling','design-system','brand','banner-design','design' |
      ForEach-Object { Put (Join-Path $T "ux\.claude\skills\$_") }
  }
  if (Clone 'vercel-labs/agent-skills' 'v') {
    'web-design-guidelines','react-best-practices' | ForEach-Object { Put (Join-Path $T "v\skills\$_") }
  }
  if (Clone 'supabase/agent-skills' 'sb') {
    'supabase','supabase-postgres-best-practices' | ForEach-Object { Put (Join-Path $T "sb\skills\$_") }
  }
  $ecc = Join-Path $T 'ecc'
  git clone -q --depth 1 --filter=blob:none --sparse https://github.com/affaan-m/ECC $ecc 2>$null
  if ($LASTEXITCODE -eq 0) {
    $E = 'seo','frontend-a11y','make-interfaces-feel-better','motion-foundations','motion-patterns','brand-discovery','marketing-campaign','market-research'
    git -C $ecc sparse-checkout set ($E | ForEach-Object { "skills/$_" }) 2>$null
    $E | ForEach-Object { Put (Join-Path $ecc "skills\$_") }
  }
  if (Clone 'D4Vinci/Scrapling' 'scr') {
    $d = Join-Path $T 'scrapling-official'
    Copy-Item -Recurse (Join-Path $T 'scr\agent-skill\Scrapling-Skill') $d
    Put $d
  }
  if (Clone 'JCodesMore/ai-website-cloner-template' 'cl') { Put (Join-Path $T 'cl\.agents\skills\clone-website') }
  $od = Join-Path $T 'od'
  git clone -q --depth 1 --filter=blob:none --sparse https://github.com/nexu-io/open-design $od 2>$null
  if ($LASTEXITCODE -eq 0) {
    $L = 'saas-landing','pricing-page','waitlist-page','web-prototype','web-prototype-taste-editorial','web-prototype-taste-soft','web-prototype-taste-brutalist'
    git -C $od sparse-checkout set ($L | ForEach-Object { "design-templates/$_" }) 2>$null
    $L | ForEach-Object { Put (Join-Path $od "design-templates\$_") }
  }
  if (Clone 'hdbsugwt/laden-website-kit' 'lwk') {
    $k = Join-Path $T 'laden-website-kit'
    New-Item -ItemType Directory -Force -Path $k | Out-Null
    'SKILL.md','references','assets','scripts' | ForEach-Object { Copy-Item -Recurse (Join-Path $T "lwk\$_") $k }
    Put $k
  }

  # edge-tts (Text zu Sprache)
  $py = Get-Command python -ErrorAction SilentlyContinue
  if ($py) { python -m pip install -q --user --upgrade edge-tts; Write-Host "  + edge-tts" }
  else { Write-Host "  (edge-tts übersprungen: Python fehlt – winget install Python.Python.3.12)" -ForegroundColor Yellow }

  # Notiz für jeden Chat (wird angehängt, bestehender Inhalt bleibt)
  $md = Join-Path $Claude 'CLAUDE.md'
  $marker = '<!-- laden-website-kit -->'
  if (-not ((Test-Path $md) -and (Select-String -Path $md -SimpleMatch $marker -Quiet))) {
    @"

$marker
# Über den Nutzer
- Antworte auf Deutsch, kurz und direkt. Lange Texte mag der Nutzer nicht.
- Der Nutzer baut Websites und verkauft sie an lokale Läden (Cafés, Friseure, Werkstätten usw.).
- Dafür den Skill ``laden-website-kit`` nutzen, zusammen mit taste-skill, ui-ux-pro-max, frontend-design, web-design-guidelines und webapp-testing.
- Skills aktualisieren: irm https://raw.githubusercontent.com/hdbsugwt/laden-website-kit/main/install-windows.ps1 | iex
"@ | Add-Content -Path $md -Encoding UTF8
  }

  $n = (Get-ChildItem -Directory $S).Count
  Write-Host "`nFertig: $n Skills in $S" -ForegroundColor Green
  Write-Host "Claude Code neu starten, damit sie geladen werden."
}
finally {
  if (Test-Path $T) { Remove-Item -Recurse -Force $T -ErrorAction SilentlyContinue }
}
