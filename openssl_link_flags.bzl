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

"""Forwards the link flags of an OpenSSL implementation as a separately owned linker input.

cc_shared_library drops the linker inputs of the libraries it owns from every consumer's link
line, including their linkopts. For a source-built OpenSSL that is correct, the shared library
contains the code. A prebuilt OpenSSL (QNX SDP) is only its linkopts (-lssl -lcrypto), which the
consumer still has to link directly. This rule repeats those flags under its own label, which the
shared library does not own, so no provider specific handling is needed.

The implementation has to be a target the shared library owns and exports (:openssl_code),
otherwise cc_shared_library reports its libraries as linked but not exported.
"""

load("@rules_cc//cc/common:cc_common.bzl", "cc_common")
load("@rules_cc//cc/common:cc_info.bzl", "CcInfo")

def _impl(ctx):
    flags = []
    for linker_input in ctx.attr.library[CcInfo].linking_context.linker_inputs.to_list():
        for flag in linker_input.user_link_flags:
            if flag not in flags:
                flags.append(flag)
    return [CcInfo(linking_context = cc_common.create_linking_context(
        linker_inputs = depset([cc_common.create_linker_input(
            owner = ctx.label,
            user_link_flags = flags,
        )]),
    ))]

openssl_link_flags = rule(
    implementation = _impl,
    # Not named "implementation": score_coverage's aspect traverses an attribute of that name and
    # expects a label list.
    attrs = {"library": attr.label(mandatory = True, providers = [CcInfo])},
    provides = [CcInfo],
)
