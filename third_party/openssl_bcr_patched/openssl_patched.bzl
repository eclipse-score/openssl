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

"""openssl_configured rule for the patched, generated overlay (@openssl)."""

load("@openssl//bazel/constants:feature_gates.bzl", "ALL_FEATURES")
load("//third_party/openssl_bcr:openssl_transition.bzl", "openssl_configured_rule")

openssl_patched_configured = openssl_configured_rule(
    feature_flags = {feature: str(Label("@openssl//:no-" + feature)) for feature in ALL_FEATURES},
)
