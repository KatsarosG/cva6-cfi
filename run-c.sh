#!/bin/bash
# usage: ./run-c.sh <target> <path/to/test.c>     (from the repository root)
TARGET=$1; TEST=$(readlink -f "$2")
cd verif/sim
CC_OPTS="-static -mcmodel=medany -fvisibility=hidden -nostdlib -nostartfiles -g \
  ../tests/custom/common/syscalls.c ../tests/custom/common/crt.S \
  -I../tests/custom/env -I../tests/custom/common -lgcc"
python3 cva6.py --target "$TARGET" --iss="$DV_SIMULATORS" --iss_yaml cva6.yaml \
  --c_tests "$TEST" \
  --linker=../../config/gen_from_riscv_config/$TARGET/linker/link.ld \
  --isa rv32im_zicsr_zifencei_zba_zbb_zbs_zbc \
  --gcc_opts="$CC_OPTS"
