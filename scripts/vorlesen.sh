#!/usr/bin/env bash
# Text zu Sprache mit edge-tts (kostenlose Microsoft-Stimmen) + Stimmungs-Profile.
# Nutzung:
#   vorlesen.sh "Text" ausgabe.mp3 [stimme] [stimmung]
#   vorlesen.sh -f text.txt ausgabe.mp3 [stimme] [stimmung]
#   vorlesen.sh --stimmen        deutsche Stimmen anzeigen
#   vorlesen.sh --stimmungen     Stimmungs-Profile anzeigen
# Standard: de-DE-KatjaNeural, Stimmung "normal". Eigene Werte: RATE=+10% PITCH=-5Hz VOLUME=+10%
set -euo pipefail
command -v edge-tts >/dev/null || pip install -q edge-tts

# Stimmung -> Tempo | Tonhöhe | Lautstärke | ffmpeg-Nachbearbeitung
profil() {
  case "$1" in
    normal)      echo "+0%|+0Hz|+0%|" ;;
    erzaehler)   echo "-8%|-6Hz|+0%|bass=g=4,acompressor=threshold=-18dB:ratio=3:makeup=3" ;;
    verfolgung)  echo "+28%|-4Hz|+25%|highpass=f=90,acompressor=threshold=-22dB:ratio=6:attack=5:release=60:makeup=6,volume=1.3" ;;
    wuetend)     echo "+12%|-10Hz|+35%|acompressor=threshold=-24dB:ratio=8:attack=3:release=50:makeup=8,asoftclip=type=tanh,volume=1.2" ;;
    panik)       echo "+35%|+12Hz|+20%|acompressor=threshold=-20dB:ratio=5:makeup=5,vibrato=f=6:d=0.15" ;;
    fluestern)   echo "-12%|-2Hz|-30%|highpass=f=300,lowpass=f=6000,acompressor=threshold=-30dB:ratio=4:makeup=10" ;;
    unheimlich)  echo "-18%|-18Hz|+0%|bass=g=6,aecho=0.8:0.6:60|120:0.35|0.2" ;;
    cool)        echo "-5%|-12Hz|+5%|bass=g=5,acompressor=threshold=-20dB:ratio=3:makeup=4" ;;
    funk)        echo "+5%|-6Hz|+10%|highpass=f=400,lowpass=f=3200,acrusher=bits=10:mode=log:aa=1,volume=1.4" ;;
    *) echo "Unbekannte Stimmung: $1" >&2; exit 1 ;;
  esac
}

args=()
if [ -n "${https_proxy:-}" ]; then   # Claude-Cloud: über Proxy
  args+=(--proxy "$https_proxy")
  [ -f /root/.ccr/ca-bundle.crt ] && export SSL_CERT_FILE=/root/.ccr/ca-bundle.crt
fi
case "${1:-}" in
  --stimmen) edge-tts "${args[@]}" --list-voices | grep -E '^de-(DE|AT|CH)'; exit ;;
  --stimmungen) echo "normal erzaehler verfolgung wuetend panik fluestern unheimlich cool funk"; exit ;;
esac
if [ "${1:-}" = "-f" ]; then src=(--file "$2"); shift 2; else src=(--text "$1"); shift; fi
out="${1:?Ausgabedatei fehlt}"; voice="${2:-de-DE-KatjaNeural}"; mood="${3:-normal}"
IFS='|' read -r r p v fx <<<"$(profil "$mood")"
tmp="$(mktemp --suffix=.mp3)"; trap 'rm -f "$tmp"' EXIT
edge-tts "${args[@]}" --voice "$voice" --rate="${RATE:-$r}" --pitch="${PITCH:-$p}" --volume="${VOLUME:-$v}" \
  "${src[@]}" --write-media "$tmp" --write-subtitles "${out%.*}.srt"
if [ -n "$fx" ] && command -v ffmpeg >/dev/null; then
  ffmpeg -nostdin -loglevel error -y -i "$tmp" -af "$fx,alimiter=limit=0.89" -ar 44100 -b:a 192k "$out"
else
  cp "$tmp" "$out"
fi
echo "Fertig: $out ($voice, $mood) + Untertitel ${out%.*}.srt"
