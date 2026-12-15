# Premiere Pro short-form editing: 60fps video + Ameen clips

## 1. How to Edit Short Form Content in Premiere Pro (60fps)

File: `how-to-edit-short-form-content-in-premiere-pro-60fps.webm`

| | Original | This file |
|---|---|---|
| Frame rate | 25 fps | **60 fps, constant** |
| Size | 1080 x 1920 | 1080 x 1920 (same) |
| Video codec | VP9 | AV1 (SVT-AV1, preset 4, CRF 36) |
| Audio | Opus | **Same Opus stream, copied untouched** (identical checksum) |
| File size | 2.78 MB | **2.65 MB** |
| Length | 21.98 s | 21.99 s (1318 video frames) |

How the 60fps was made: every original frame is kept exactly as it is and repeated to fill the 60fps timeline. No new frames are invented, so nothing is blurred or warped. Because 25 does not divide into 60 evenly, frames repeat in a 2-3-2-3 pattern.

Checked against the original, frame by frame:
- PSNR: average 53.4 dB, worst frame 48.9 dB (above about 45 dB, differences are not visible)
- SSIM: average 0.9982, worst frame 0.9967 (1.0 = identical)

`convert-to-60fps.sh` has the exact command.

## 2. Ameen clips (`ameen/`)

Each folder holds one video and its audio, numbered in the same order as the Google Drive folders (`#1` to `#5`). Files are the untouched originals from Drive, only renamed.

| Folder | Video (was) | Audio (was) |
|---|---|---|
| `ameen/01/` | `01-video.MOV` (IMG_9570.MOV) | `01-audio.m4a` (#1 ameen.m4a) |
| `ameen/02/` | `02-video.MOV` (IMG_9574.MOV) | `02-audio.m4a` (#2 ameen.m4a) |
| `ameen/03/` | `03-video.MOV` (IMG_9576.MOV) | `03-audio.m4a` (#3 ameen.m4a) |
| `ameen/04/` | `04-video.MOV` (IMG_9579.MOV) | `04-audio.m4a` (#4 ameen.m4a) |
| `ameen/05/` | `05-video.MOV` (IMG_9580.MOV) | `05-audio.m4a` (Ameen #5.m4a) |

Source: Google Drive folder "Xplico 1" > "Ameen".

## 3. Reference video (`ref/`)

| File | Frame rate | Notes |
|---|---|---|
| `ref/ref-30fps.mp4` | 30 fps | The original phone video (VID_20261215_095555_633.mp4), untouched. 1080 x 1920, HEVC, 39.7 s, 38.4 MB |
| `ref/ref-45fps.mp4` | **45 fps, constant** | AV1 (SVT-AV1, preset 8, CRF 26), 1781 frames, 31.8 MB. Audio is the same AAC stream, copied untouched (identical checksum) |

How the 45fps was made: every original frame is kept and every second frame is repeated (1-2-1-2 pattern), so nothing is invented, blurred or warped.

Checked against the original, frame by frame:
- PSNR: average 45.8 dB, worst frame 42.1 dB
- SSIM: average 0.9888, worst frame 0.9788

This is camera footage with fine detail, so it does not compress as cleanly as the tutorial above. Differences from the original are tiny and not visible by eye, but the file is not bit-identical. `ref/ref-30fps.mp4` is the exact original.
