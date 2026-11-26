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

"""Generate OpenSSL FFI metadata from the selected implementation's CcInfo."""

load("@rules_cc//cc:action_names.bzl", "ACTION_NAMES")
load("@rules_cc//cc:find_cc_toolchain.bzl", "find_cpp_toolchain", "use_cc_toolchain")
load("@rules_cc//cc/common:cc_common.bzl", "cc_common")
load("@rules_cc//cc/common:cc_info.bzl", "CcInfo")

# Flow of openssl_build_info
#
#   1. A probe source includes <openssl/opensslv.h> and <openssl/configuration.h>.
#   2. The C compiler of the target toolchain preprocesses it (-E -dM, dump all macros) with
#      the include paths and defines of the implementation's CcInfo. This is what a consumer
#      sees, including headers that are system headers of the toolchain (QNX SDP) and the
#      platform specific configuration.h they include (e.g. openssl/x86_64/configuration.h).
#   3. The macros are parsed: OPENSSL_VERSION_STR gives the version, every OPENSSL_NO_*
#      gives a disabled feature.
#
# This relies on parsing OpenSSL's headers, so it assumes:
#   - OPENSSL_VERSION_STR is a "x.y.z" string literal (OpenSSL 3.x; the build fails otherwise),
#   - features are reported by OPENSSL_NO_* macros visible to consumers. Macros which are not
#     features (e.g. OPENSSL_NO_ASAN) are included, and a feature that is only disabled by a
#     private compiler flag of the library is not reported,
#   - the toolchain's C compiler supports -E -dM (GCC, Clang, QCC).
# The result is the same for the same headers and toolchain; it does not check the libraries.

# Preprocessed like a consumer would, so that the toolchain's include paths and the
# platform specific configuration.h (e.g. of the QNX SDP) are resolved as for any user.
_PROBE = """#include <openssl/opensslv.h>
#include <openssl/configuration.h>
"""

def _openssl_build_info_impl(ctx):
    """Register actions extracting metadata from the macros a consumer of the implementation sees."""
    cc_toolchain = find_cpp_toolchain(ctx)
    feature_configuration = cc_common.configure_features(
        ctx = ctx,
        cc_toolchain = cc_toolchain,
        requested_features = ctx.features,
        unsupported_features = ctx.disabled_features,
    )
    compilation_context = ctx.attr.implementation[CcInfo].compilation_context

    probe = ctx.actions.declare_file(ctx.label.name + "_probe.c")
    ctx.actions.write(probe, _PROBE)
    macros = ctx.actions.declare_file(ctx.label.name + "_macros.txt")
    variables = cc_common.create_compile_variables(
        cc_toolchain = cc_toolchain,
        feature_configuration = feature_configuration,
        source_file = probe.path,
        output_file = macros.path,
        user_compile_flags = ["-E", "-dM"],
        include_directories = compilation_context.includes,
        quote_include_directories = compilation_context.quote_includes,
        system_include_directories = compilation_context.system_includes,
        framework_include_directories = compilation_context.framework_includes,
        preprocessor_defines = compilation_context.defines,
    )
    ctx.actions.run(
        executable = cc_common.get_tool_for_action(
            feature_configuration = feature_configuration,
            action_name = ACTION_NAMES.c_compile,
        ),
        arguments = cc_common.get_memory_inefficient_command_line(
            feature_configuration = feature_configuration,
            action_name = ACTION_NAMES.c_compile,
            variables = variables,
        ),
        env = cc_common.get_environment_variables(
            feature_configuration = feature_configuration,
            action_name = ACTION_NAMES.c_compile,
            variables = variables,
        ),
        inputs = depset([probe], transitive = [compilation_context.headers, cc_toolchain.all_files]),
        outputs = [macros],
        # As for compile actions: --action_env, e.g. the QNX license.
        use_default_shell_env = True,
        mnemonic = "OpenSSLBuildInfoMacros",
    )

    output = ctx.actions.declare_file(ctx.label.name + ".txt")
    ctx.actions.run_shell(
        inputs = [macros],
        outputs = [output],
        arguments = [macros.path, output.path],
        command = """
set -eu
export LC_ALL=C
awk '$1 == "#define" && $2 == "OPENSSL_VERSION_STR" && $3 ~ /^"[0-9]+[.][0-9]+[.][0-9]+"$/ {
    gsub(/"/, "", $3)
    print $3
    found = 1
}
END {
    if (!found) {
        print "ERROR: OPENSSL_VERSION_STR missing or invalid in selected OpenSSL implementation" > "/dev/stderr"
        exit 1
    }
}' "$1" > "$2"
features=$(awk '$1 == "#define" && $2 ~ /^OPENSSL_NO_[A-Z0-9_]+$/ { print $2 }' "$1")
printf '%s\n' "$features" | sort -u | paste -sd, >> "$2"
""",
        mnemonic = "OpenSSLBuildInfo",
    )
    return [DefaultInfo(files = depset([output]))]

openssl_build_info = rule(
    implementation = _openssl_build_info_impl,
    attrs = {
        "implementation": attr.label(
            mandatory = True,
            providers = [CcInfo],
        ),
    },
    fragments = ["cpp"],
    toolchains = use_cc_toolchain(),
)
