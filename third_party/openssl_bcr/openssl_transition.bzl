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

"""User-defined transition for building OpenSSL with S-CORE settings.

Flags such as --@openssl//:no-aria only apply when set by the root module, and
the OpenSSL repository is not even visible to other modules. A rule made by
openssl_configured_rule sets them with a transition instead, so every consumer
gets the same OpenSSL. The disabled_features attribute is optional; without it the
OpenSSL defaults apply (all features, assembly allowed):

  - disabled_features: features to disable, each setting a no-<feature> flag.

The transition also adapts the S-CORE toolchains to OpenSSL:

  - enables  "gnu11"           OpenSSL uses GNU extensions such as the `asm`
                               keyword, which the default -std=c11 rejects.
  - disables "minimal_warnings", "strict_warnings", "warnings_as_errors"
                               OpenSSL is third-party code.
  - defines  "_DEFAULT_SOURCE" restores the libc declarations (e.g. syscall,
                               madvise) hidden by the toolchain's
                               -D_XOPEN_SOURCE=700.
"""

load("@rules_cc//cc/common:cc_common.bzl", "cc_common")
load("@rules_cc//cc/common:cc_info.bzl", "CcInfo")
load(":openssl_features.bzl", "FEATURE_REDUCTION_ALL")

_FEATURES = "//command_line_option:features"
_CONLYOPT = "//command_line_option:conlyopt"

_FEATURES_TO_DISABLE = [
    "minimal_warnings",
    "strict_warnings",
    "warnings_as_errors",
]

def _toolchain_settings(settings):
    features = [f for f in settings[_FEATURES] if f not in _FEATURES_TO_DISABLE]
    return {
        _FEATURES: features + ["gnu11"],
        _CONLYOPT: list(settings[_CONLYOPT]) + ["-D_DEFAULT_SOURCE"],
    }

def _openssl_configured_impl(ctx):
    return [
        cc_common.merge_cc_infos(cc_infos = [dep[CcInfo] for dep in ctx.attr.deps]),
        DefaultInfo(files = depset(transitive = [dep[DefaultInfo].files for dep in ctx.attr.deps])),
    ]

def openssl_configured_rule(feature_flags):
    """Makes a rule building the targets of one OpenSSL repository with its flags set.

    Args:
        feature_flags: Dict feature -> label string of the repository's no-<feature> flag.

    Returns:
        The rule. It has to be assigned to a global of the calling .bzl file.
    """
    flags = feature_flags.values()

    def _transition_impl(settings, attr):
        unknown = [f for f in attr.disabled_features if f not in feature_flags]
        if unknown:
            fail("Unknown OpenSSL features {}; known: {}".format(unknown, sorted(feature_flags)))

        # Only adds to what the build already sets (e.g. a root module's --@openssl//:no-* flags).
        result = _toolchain_settings(settings)
        for feature, flag in feature_flags.items():
            result[flag] = settings[flag] or feature in attr.disabled_features
        return result

    _transition = transition(
        implementation = _transition_impl,
        inputs = flags + [_FEATURES, _CONLYOPT],
        outputs = flags + [_FEATURES, _CONLYOPT],
    )

    return rule(
        implementation = _openssl_configured_impl,
        doc = "Forwards the CcInfo of OpenSSL targets built with the given flags set.",
        # Advertised so that cc_shared_library's aspect traverses this rule.
        provides = [CcInfo],
        attrs = {
            "deps": attr.label_list(
                cfg = _transition,
                mandatory = True,
                providers = [CcInfo],
                doc = "OpenSSL targets, e.g. @openssl//:ssl.",
            ),
            "disabled_features": attr.string_list(
                default = [],
                doc = "Features to disable, each setting the no-<feature> flag.",
            ),
        },
    )

# openssl_configured_rule for the flags of @openssl_bcr. A transition can only set flags of the repository it names,
# so each repository needs its own rule.
# The features it can disable are those of FEATURE_REDUCTION_ALL.
openssl_bcr_configured = openssl_configured_rule(
    feature_flags = {feature: str(Label("@openssl_bcr//:no-" + feature)) for feature in FEATURE_REDUCTION_ALL},
)
