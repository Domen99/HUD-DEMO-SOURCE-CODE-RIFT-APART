#!/bin/sh
# winhttp.dll = LEVELUP 3D (MinGW-w64). Mod separata: non tocca faultrep.dll (ARSENAL)
set -e
cd "$(dirname "$0")"
MH="third_party/minhook/src/hook.c third_party/minhook/src/buffer.c third_party/minhook/src/trampoline.c third_party/minhook/src/hde/hde64.c"
mkdir -p out
x86_64-w64-mingw32-windres version.rc -O coff -o out/version.o
x86_64-w64-mingw32-gcc -O2 -shared -Wall -Wno-unused-function -Ithird_party/minhook/include -static-libgcc -s \
  -o out/winhttp.dll src/levelup3d.c proxy/winhttp_stubs.S $MH out/version.o proxy/winhttp.def
rm -f out/version.o
ls -la out
