#!/usr/bin/env bash
# Text zu Sprache mit edge-tts (kostenlose Microsoft-Stimmen).
# Nutzung:
#   vorlesen.sh "Text" ausgabe.mp3 [stimme]     Text vorlesen und als MP3 speichern
#   vorlesen.sh -f text.txt ausgabe.mp3 [stimme] Text aus Datei
#   vorlesen.sh --stimmen                         deutsche Stimmen anzeigen
# Standardstimme: de-DE-KatjaNeural (weiblich). Männlich z. B. de-DE-ConradNeural.
# Tempo/Tonhöhe: RATE=+10% PITCH=-5Hz vorlesen.sh ...
set -euo pipefail
command -v edge-tts >/dev/null || pip install -q edge-tts
args=()
# In der Claude-Cloud läuft alles über einen Proxy
if [ -n "${https_proxy:-}" ]; then
  args+=(--proxy "$https_proxy")
  [ -f /root/.ccr/ca-bundle.crt ] && export SSL_CERT_FILE=/root/.ccr/ca-bundle.crt
fi
if [ "${1:-}" = "--stimmen" ]; then
  edge-tts "${args[@]}" --list-voices | grep -E '^(Name|de-)' | grep -E 'de-(DE|AT|CH)' ; exit
fi
if [ "${1:-}" = "-f" ]; then src=(--file "$2"); shift 2; else src=(--text "$1"); shift; fi
out="${1:?Ausgabedatei fehlt}"; voice="${2:-de-DE-KatjaNeural}"
edge-tts "${args[@]}" --voice "$voice" --rate "${RATE:-+0%}" --pitch "${PITCH:-+0Hz}" "${src[@]}" \
  --write-media "$out" --write-subtitles "${out%.*}.srt"
echo "Fertig: $out (+ Untertitel ${out%.*}.srt)"
