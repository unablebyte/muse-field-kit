#!/bin/bash
# Probe a reference video for replication: specs, first frame, contact sheet,
# 10% grid keyframes, and 16k mono audio. Usage: probe_video.sh <video> [outdir]
set -euo pipefail

SRC="${1:?usage: probe_video.sh <video> [outdir]}"
OUT="${2:-$(dirname "$SRC")/probe_out}"
mkdir -p "$OUT"

# 1. Hard numbers: resolution, fps, exact duration, audio presence
ffprobe -v error -show_entries stream=codec_type,width,height,r_frame_rate \
  -show_entries format=duration -of default=nw=1 "$SRC" > "$OUT/specs.txt"
cat "$OUT/specs.txt"

DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$SRC")

# 2. Clean first frame, pure ASCII name (non-ASCII names can fail upload).
#    If frame 0 is black or blinking, shift -ss forward by hand and recheck.
ffmpeg -y -v error -ss 0.0 -i "$SRC" -frames:v 1 "$OUT/first_frame_clean.png"

# 3. Contact sheet, 2 fps, timestamped by tile order
ffmpeg -y -v error -i "$SRC" -vf "fps=2,scale=360:-1,tile=4x3" -frames:v 1 "$OUT/contact_sheet.jpg"

# 4. Keyframes with a 10% grid at start, middle, and near the end,
#    for reading head-top / eye-line / shoulder positions as percentages.
for label_frac in "start 0.0" "mid 0.5" "end 0.92"; do
  set -- $label_frac
  t=$(awk -v d="$DUR" -v f="$2" 'BEGIN{printf "%.2f", d*f}')
  ffmpeg -y -v error -ss "$t" -i "$SRC" -frames:v 1 \
    -vf "drawgrid=w=iw/10:h=ih/10:t=2:c=red@0.6" "$OUT/grid_$1.jpg" || true
done

# 5. Audio track for beat and voice checks, when present
if ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 "$SRC" | grep -q .; then
  ffmpeg -y -v error -i "$SRC" -vn -ac 1 -ar 16000 "$OUT/audio_16k.wav"
  echo "audio: $OUT/audio_16k.wav"
else
  echo "audio: none"
fi

echo "outputs in $OUT:"
ls -1 "$OUT"
