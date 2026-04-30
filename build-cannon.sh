#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/toolchains/clang-r377782b/bin:$PATH"

ARGS=(
  CC=clang
  O=out
  ARCH=arm64
  LD=ld.lld
  CLANG_TRIPLE=aarch64-linux-gnu-
  CROSS_COMPILE="$HOME/toolchains/gcc64/bin/aarch64-linux-android-"
  CROSS_COMPILE_ARM32="$HOME/toolchains/gcc32/bin/arm-linux-androideabi-"
  CONFIG_WLAN_DRV_BUILD_IN=y
)

make -j"$(nproc)" "${ARGS[@]}" cannon_user_defconfig
make -j"$(nproc)" "${ARGS[@]}"
