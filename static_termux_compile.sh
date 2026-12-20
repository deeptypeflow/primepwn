#!/data/data/com.termux/files/usr/bin/bash
set -e

# 1. Static libraries
pkg install -y libplist-static libimobiledevice-glue-static libusb-static

# 2. Building libirecovery
if [ ! -f "$PREFIX/lib/libirecovery-1.0.a" ]; then
    pkg install -y autoconf automake libtool pkg-config git
    git clone https://github.com/libimobiledevice/libirecovery.git ~/libirecovery
    cd ~/libirecovery
    ./autogen.sh --prefix=$PREFIX --enable-static --disable-shared --without-udev
    make -j$(nproc)
    make install
    cd ~/primepwn
fi

# 3. Building primepwn
clang primepwn.c -o primepwn \
  -I$PREFIX/include \
  -I$PREFIX/include/libusb-1.0 \
  -L$PREFIX/lib \
  -Wl,--as-needed \
  $PREFIX/lib/libirecovery-1.0.a \
  $PREFIX/lib/libimobiledevice-glue-1.0.a \
  $PREFIX/lib/libplist-2.0.a \
  $PREFIX/lib/libusb-1.0.a \
  -Wl,--pack-dyn-relocs=none \
  -lm -ldl \
  -Wl,--no-as-needed \
  && strip primepwn