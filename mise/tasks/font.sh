#!/usr/bin/env bash
set -euo pipefail

ZIP_URL="https://github.com/yuru7/PlemolJP/releases/download/v3.1.0/PlemolJP_NF_v3.1.0.zip"
FONT_DIR="${HOME}/.local/share/fonts/PlemolJP"
TMP_ZIP="$(mktemp --suffix=.zip)"

trap 'rm -f "${TMP_ZIP}"' EXIT

curl -fL "${ZIP_URL}" -o "${TMP_ZIP}"

mkdir -p "${FONT_DIR}"
unzip -jo "${TMP_ZIP}" \
  "*/PlemolJP35ConsoleNF-Regular.ttf" \
  "*/PlemolJP35ConsoleNF-Italic.ttf" \
  "*/PlemolJP35ConsoleNF-Bold.ttf" \
  "*/PlemolJP35ConsoleNF-BoldItalic.ttf" \
  -d "${FONT_DIR}"

fc-cache -fv "${FONT_DIR}" >/dev/null
