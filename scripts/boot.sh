#!/bin/bash

# -e: 명령어가 하나라도 실패하면 즉시 중단
# -u: 정의되지 않은 변수 사용 시 에러 후 중단
# -o pipefail: 파이프 연결 중 하나라도 실패하면 전체 명령 실패로 간주
# 의미: 스크립트 실행 중 발생할 수 있는 예기치 못한 동작을 방지
set -euo pipefail

ROOT_DIR=$(dirname $(dirname $(readlink -f "$0")))
CPUS=${CPUS:-1}

# QMP (QEMU Machine Protocol) 설정
# QMP란 외부 프로그램이 QEMU에게 명령을 보낼 수 있는 통로
# Unix Socket (/tmp/xv6-qmp.sock) 파일을 통해 통신
# 사용 목적: xv6를 테스트할 때 파이썬 스크립트 등으로 자동 제어하거나, 커널 스냅샷
QMP_SOCK=/tmp/xv6-qmp.sock

# 이전 소켓이 남아있으면 삭제
rm -f "$QMP_SOCK"

# -serial mon:stdio: QEMU 모니터와 xv6의 시리얼 입출력을 현재 터미널(stdio)에 합쳐서 보여줌
# Ctrl -a c를 누르면 xv6 화면과 QEMU 제어 화면 전환 가능 
qemu-system-i386 \
  -nographic \
  -serial mon:stdio \
  -drive file="$ROOT_DIR/kernel/xv6.img",index=0,media=disk,format=raw \
  -drive file="$ROOT_DIR/kernel/fs.img",index=1,media=disk,format=raw \
  -smp "$CPUS" \
  -m 512 \
  -no-reboot -no-shutdown \
  -qmp unix:"$QMP_SOCK",server,nowait