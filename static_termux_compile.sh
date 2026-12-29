#!/data/data/com.termux/files/usr/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# 1. Static libraries
pkg install -y libplist-static libimobiledevice-glue-static libusb-static

# 2. Building patched libirecovery
LIBIREV_DIR="${LIBIREV_DIR:-$HOME/libirecovery}"
if [ ! -d "$LIBIREV_DIR/.git" ]; then
    pkg install -y autoconf automake libtool pkg-config git
    git clone https://github.com/libimobiledevice/libirecovery.git "$LIBIREV_DIR"
fi
cd "$LIBIREV_DIR"
NEED_REBUILD=0
if git apply --reverse --check "$SCRIPT_DIR/libirecovery-refresh-context.patch" >/dev/null 2>&1; then
    : # patch already applied
else
    git apply "$SCRIPT_DIR/libirecovery-refresh-context.patch"
    NEED_REBUILD=1
fi
if [ "$NEED_REBUILD" = "1" ] || [ ! -f "$PREFIX/lib/libirecovery-1.0.a" ] || [ ! -f "$LIBIREV_DIR/src/.libs/libirecovery-1.0.a" ]; then
    ./autogen.sh --prefix="$PREFIX" --enable-static --disable-shared --without-udev
    make -j"$(nproc)"
    make install
fi

# 3. Building primepwn
cd "$SCRIPT_DIR"
clang primepwn.c -o primepwn \
  -I"$PREFIX/include" \
  -I"$PREFIX/include/libusb-1.0" \
  -L"$PREFIX/lib" \
  -Wl,--as-needed \
  "$PREFIX/lib/libirecovery-1.0.a" \
  "$PREFIX/lib/libimobiledevice-glue-1.0.a" \
  "$PREFIX/lib/libplist-2.0.a" \
  "$PREFIX/lib/libusb-1.0.a" \
  -Wl,--pack-dyn-relocs=none \
  -lm -ldl \
  -Wl,--no-as-needed \
  && strip primepwn
