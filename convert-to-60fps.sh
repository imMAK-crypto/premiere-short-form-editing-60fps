#!/bin/bash
# Re-creates the 60fps file from the original 25fps webm. Needs ffmpeg with libsvtav1.
# Every original frame is kept untouched (repeated to fill 60fps), audio is copied without re-encoding.
IN="How to Edit Short Form Content in Premiere Pro.webm"
OUT="how-to-edit-short-form-content-in-premiere-pro-60fps.webm"
ffmpeg -i "$IN" -map 0:v:0 -map 0:a:0 -vf fps=60 \
  -c:v libsvtav1 -preset 4 -crf 36 -g 240 -pix_fmt yuv420p \
  -svtav1-params "tune=0:film-grain=0" \
  -colorspace bt709 -color_primaries bt709 -color_trc bt709 -color_range tv \
  -c:a copy -cues_to_front 1 "$OUT"
