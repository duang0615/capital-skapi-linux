#!/usr/bin/env bash
# 安裝群益 Linux 版 API 到自己的家目錄，不需要 sudo。不處理帳號、密碼或憑證。
# 用法：bash setup.sh <Linux_1.2.1.12.zip> [安裝資料夾]
set -euo pipefail

ZIP="${1:?請給壓縮檔路徑，例如 bash setup.sh Linux_1.2.1.12.zip}"
DEST="${2:-$HOME/capital-skapi}"

[ "$(uname -s)" = "Linux" ] && [ "$(uname -m)" = "x86_64" ] || { echo "只支援 x86-64 的 Linux"; exit 1; }
[ -f "$ZIP" ] || { echo "找不到檔案：$ZIP"; exit 1; }
command -v unzip >/dev/null || { echo "請先安裝 unzip"; exit 1; }
[ -e "$DEST" ] && { echo "資料夾已存在，請換一個：$DEST"; exit 1; }

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
unzip -q "$ZIP" -d "$TMP"
LIB="$(find "$TMP" -name 'libSKAPI.so.1.2.0' -print -quit)"
[ -n "$LIB" ] || { echo "壓縮檔裡沒有 libSKAPI.so.1.2.0，版本可能不同"; exit 1; }

mkdir -p "$DEST/bin"
cp -R "$(dirname "$LIB")/." "$DEST/"
chmod +x "$DEST/SKAPITester" "$DEST/SKCert"

# 登入時會呼叫 uuidgen，沒有的話用 python3 補一個
if ! command -v uuidgen >/dev/null; then
  command -v python3 >/dev/null || { echo "缺少 uuidgen 與 python3，請先安裝其中一個"; exit 1; }
  printf '#!/bin/sh\nexec python3 -c "import uuid; print(uuid.uuid4())"\n' > "$DEST/bin/uuidgen"
  chmod +x "$DEST/bin/uuidgen"
fi

cat > "$DEST/env.sh" <<EOF
export LD_LIBRARY_PATH="$DEST:\${LD_LIBRARY_PATH:-}"
export PATH="$DEST/bin:\$PATH"
EOF

. "$DEST/env.sh"
if ldd "$DEST/SKAPITester" | grep "not found"; then
  echo "上面這些系統函式庫還沒安裝，請先補齊"
  exit 1
fi
echo "安裝完成。下一步：cd \"$DEST\" && source env.sh && ./SKCert"
