# OpenSSL: BCR module

OpenSSL of the BCR `openssl` module (`@openssl_bcr`; the version is chosen in the root
`MODULE.bazel`). `:openssl` is the default OpenSSL on Linux (`//:openssl_impl`); the BCR module
has no QNX variants, QNX uses [openssl_qnx](../openssl_qnx/README.md).

## Transition

`openssl_bcr_configured` (`openssl_transition.bzl`) builds the OpenSSL targets with an adapted
toolchain configuration, because OpenSSL does not build with the S-CORE toolchain defaults:

* `gnu11` is enabled, as OpenSSL uses GNU extensions such as the `asm` keyword that the default
  `-std=c11` rejects (e.g. `crypto/bn/asm/x86_64-gcc.c`).
* The strict warning features are disabled, as OpenSSL is third-party code.
* `_DEFAULT_SOURCE` is defined to restore libc declarations (e.g. `syscall`, `madvise`) hidden by
  the toolchain's `-D_XOPEN_SOURCE=700`.

The transition can also set the `no-<feature>` bazel bool flags of the module. They
only apply when set by the root module, and the OpenSSL repository is not visible to other
modules, so a rule has to set them for every consumer to get the same OpenSSL.

## Feature reduction

`:openssl` uses the BCR defaults (all features, assembly allowed). A feature reduction
(`openssl_features.bzl`) is not applied currently, because the BCR module does not support it
correctly. The manual targets in [BUILD.bazel](BUILD.bazel) show the problems:

* `:openssl_reduced_features_header_only` (manual) disables the features that do not need any
  source to be removed. The library builds, but the disabled features are not reflected in
  `configuration.h`, so consumers do not see the corresponding `OPENSSL_NO_*` macros.
* `:openssl_reduced_features_all` (manual) disables all features of the reduction. The library
  does not build, because the sources of the disabled features are still compiled and fail
  (e.g. `#error ARIA is disabled.`).
