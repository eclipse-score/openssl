# *******************************************************************************
# Copyright (c) 2026 Contributors to the Eclipse Foundation
#
# See the NOTICE file(s) distributed with this work for additional
# information regarding copyright ownership.
#
# This program and the accompanying materials are made available under the
# terms of the Apache License Version 2.0 which is available at
# https://www.apache.org/licenses/LICENSE-2.0
#
# SPDX-License-Identifier: Apache-2.0
# *******************************************************************************

"""S-CORE feature reduction (Configure no-<feature> options) and its rationale.

The reduction is not applied to the BCR module currently, see README.md. The lists are
used by the targets in BUILD.bazel, by openssl_transition.bzl, which has to declare every flag
it may set.

Assembly stays active: the hand-optimized implementations are constant-time and use the CPU's
crypto instructions.
"""

# General
# The ENGINE API stays enabled for SoftHSM compatibility (deprecated in OpenSSL 3.x).
_FEATURES_GENERAL = [
    "sock",  # Socket/network BIO not needed for a crypto library, cascades to dgram, dtls, quic.
]

# Build Scope Reduction - Applications and Tools
_FEATURES_APPLICATIONS_AND_TOOLS = [
    "docs",  # Documentation not generated.
    "ui-console",  # Console UI not needed.
]

# Build Scope Reduction - Protocols
# TLS 1.2 and 1.3 are intentionally retained (feat_req__sec_crypt__tls_support).
_FEATURES_PROTOCOLS = [
    "ssl3",  # SSLv3 is insecure.
    "tls1",  # TLS 1.0 is insecure.
    "tls1_1",  # TLS 1.1 is insecure.
    "dtls",  # DTLS not in S-CORE requirements.
    "srtp",  # SRTP not in S-CORE requirements.
]

# Build Scope Reduction - High-Level Features Not Needed for Crypto
_FEATURES_HIGH_LEVEL = [
    "cms",  # Cryptographic Message Syntax not in S-CORE requirements.
    "ct",  # Certificate Transparency not in S-CORE requirements.
    "srp",  # SRP protocol not in S-CORE requirements.
    "ocsp",  # OCSP not in S-CORE requirements.
    "psk",  # Pre-shared keys not in S-CORE requirements.
    "nextprotoneg",  # NPN superseded by ALPN.
    "comp",  # TLS compression is a CRIME attack vector.
]

# Build Scope Reduction - Legacy/Obsolete Ciphers and Hashes
# DES (3DES / CKM_DES3_CBC) and MD5 (TLS PRF) stay for SoftHSM compatibility.
_FEATURES_LEGACY = [
    "md2",  # Obsolete hash.
    "md4",  # Obsolete hash.
    "mdc2",  # Obsolete hash.
    "rc2",  # Insecure, vulnerable key schedule.
    "rc4",  # Broken stream cipher.
    "rc5",  # Patented/legacy.
    "idea",  # Legacy block cipher.
    "bf",  # Blowfish, legacy, superseded by AES.
    "cast",  # Legacy block cipher.
    "seed",  # Not in S-CORE requirements.
    "camellia",  # Not in S-CORE requirements, AES is primary.
    "aria",  # Not in S-CORE requirements.
    "rmd160",  # Legacy hash.
    "whirlpool",  # Legacy hash.
]

# Build Scope Reduction - Regional/Specialized Algorithms (not in S-CORE requirements)
_FEATURES_REGIONAL = [
    "sm2",  # Chinese national standard elliptic curve algorithm.
    "sm3",  # Chinese national standard hash function.
    "sm4",  # Chinese national standard block cipher.
    "gost",  # Russian national standard cipher suite.
    "async",  # Async dispatch unused.
]

FEATURE_REDUCTION_ALL = (
    _FEATURES_GENERAL +
    _FEATURES_APPLICATIONS_AND_TOOLS +
    _FEATURES_PROTOCOLS +
    _FEATURES_HIGH_LEVEL +
    _FEATURES_LEGACY +
    _FEATURES_REGIONAL
)

# Subset of the above for which Configure drops no sources, only configuration.h changes.
FEATURE_REDUCTION_HEADER_ONLY = [
    "docs",
    "ui-console",
    "tls1",
    "tls1_1",
    "dtls",
    "srtp",
    "psk",
    "nextprotoneg",
    "gost",
    "async",
]

