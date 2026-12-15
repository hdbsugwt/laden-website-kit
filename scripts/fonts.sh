#!/usr/bin/env bash
# Lädt Schriften von Fontsource (npm) und legt sie lokal ab, DSGVO-konform (kein Google-CDN).
# Nutzung: fonts.sh <zielordner> <font-slug> [<font-slug> ...]
# Beispiel: fonts.sh ./site fraunces manrope
# Ergebnis: <zielordner>/fonts/*.woff2 und <zielordner>/fonts/fonts.css (nur latin + latin-ext)
set -euo pipefail
OUT="$1"; shift
mkdir -p "$OUT/fonts"; CSS="$OUT/fonts/fonts.css"; : > "$CSS"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
for slug in "$@"; do
  d="$TMP/$slug"; mkdir -p "$d"
  if (cd "$d" && npm pack -q "@fontsource-variable/$slug" >/dev/null 2>&1); then kind=variable
  elif (cd "$d" && npm pack -q "@fontsource/$slug" >/dev/null 2>&1); then kind=static
  else echo "Nicht gefunden: $slug" >&2; continue; fi
  tar xzf "$d"/*.tgz -C "$d"
  python3 -I - "$d/package" "$OUT/fonts" "$kind" >> "$CSS" <<'PY'
import sys, re, glob, os, shutil, json
pkg, out, kind = sys.argv[1:4]
fam = json.load(open(os.path.join(pkg, "metadata.json")))["family"]
if kind == "variable":
    files = [f for f in ("wght.css", "wght-italic.css") if os.path.exists(os.path.join(pkg, f))]
else:
    files = sorted(os.path.basename(p) for p in glob.glob(os.path.join(pkg, "[0-9]*.css")))
seen = set()
for css in files:
    for block in re.findall(r"/\*\s*([^*]+?)\s*\*/\s*(@font-face\s*\{.*?\})", open(os.path.join(pkg, css)).read(), re.S):
        name, rule = block
        if not re.match(r".*-(latin|latin-ext)-", name):
            continue
        m = re.search(r"url\(\./files/([^)]+?\.woff2)\)", rule)
        if not m or m.group(1) in seen:
            continue
        seen.add(m.group(1))
        shutil.copy(os.path.join(pkg, "files", m.group(1)), out)
        rule = re.sub(r"url\(\./files/[^)]+?\.woff2\)\s*format\('[^']+'\)", f"url('{m.group(1)}') format('woff2')", rule)
        rule = re.sub(r"font-family:\s*'[^']+'", f"font-family: '{fam}'", rule)
        print(rule)
PY
  echo "OK: $slug ($kind)" >&2
done
echo "Fertig: $CSS  →  im HTML einbinden: <link rel=\"stylesheet\" href=\"fonts/fonts.css\">" >&2
