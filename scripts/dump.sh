#!/bin/bash

set -euo pipefail

QMP_SOCK=/tmp/xv6-qmp.sock
OUT="$(pwd)/xv6_memdump_$(date +%Y%m%d_%H%M%S).dmp"

DUMP_CMD=$(cat <<EOF
{
  "execute": "dump-guest-memory",
  "arguments": {
    "paging": false,
    "protocol": "file:$OUT"
  }
}
EOF
)

{
  # QMP 초기 handshake
  echo '{"execute":"qmp_capabilities"}'
  # 게스트 메모리 덤프 저장
  echo "$DUMP_CMD"
} | socat - UNIX-CONNECT:"$QMP_SOCK" >/dev/null

echo "Saved dump: $OUT"