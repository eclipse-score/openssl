# OpenSSL: QNX SDP

`:openssl` links the OpenSSL libraries of the QNX SDP sysroot (`-lssl -lcrypto`). Nothing is
built. The headers (`<openssl/ssl.h>`, ...) are not part of the target: they are system headers
of the QNX toolchain, which `qcc` finds in `$QNX_TARGET/usr/include`. The platform independent
`openssl/configuration.h` only includes the one of the target architecture
(`openssl/x86_64/configuration.h`, `openssl/aarch64le/configuration.h`). It is only compatible
with `os:qnx`.

QNX SDP 8.0.4 (as used by `score_bazel_cpp_toolchains`) provides **OpenSSL 3.0.15**
(`libcrypto.so.3` / `libssl.so.3`, shared only). Its `configuration.h` disables only 25 features,
essentially the upstream defaults (plus `no-async`). No feature reduction is applied.
