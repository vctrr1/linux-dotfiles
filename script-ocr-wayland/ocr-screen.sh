#!/usr/bin/env bash

set -o pipefail

grim -g "$(slurp)" - | tesseract stdin stdout -l por+eng 2>/dev/null | wl-copy

notify-send "OCR concluído" "Texto copiado para a área de transferência."
