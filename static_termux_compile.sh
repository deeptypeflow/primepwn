clang primepwn.c -o primepwn \
  -I$PREFIX/include \
  -I$PREFIX/include/libusb-1.0 \
  -L$PREFIX/lib \
  -Wl,--as-needed \
  -Ilibirecovery/include ~/libirecovery/src/.libs/libirecovery-1.0.a \
  $PREFIX/lib/libimobiledevice-glue-1.0.a \
  $PREFIX/lib/libplist-2.0.a \
  $PREFIX/lib/libusb-1.0.a \
  -lm -ldl \
  -Wl,--no-as-needed \
  && strip primepwn