#!/usr/bin/env bash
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

# Regenerates a generator output directory (overlay/ and pregen/). Run via:
#   bazel run //third_party/openssl/generator:generate      -> gen_overlay
#   bazel run //third_party/openssl/generator:generate_ref  -> gen_overlay_ref
# Arguments (set by the BUILD targets):
#   --generator=<runfiles path of a file in the generator repository>
#   --openssl=<runfiles path of VERSION.dat in the OpenSSL release>
#   --config=<runfiles path of openssl_config.json>  (optional; needs patch 0001)
#   --out=<output directory below third_party/openssl>
#   --keep=<comma separated variants>  (optional; see strip_variants below)
set -euo pipefail

if [[ -z "${BUILD_WORKSPACE_DIRECTORY:-}" ]]; then
    echo "Run this script with 'bazel run //third_party/openssl/generator:generate'" >&2
    exit 1
fi

generator_file="" openssl_file="" config_file="" out_name="" keep=""
for arg in "$@"; do
    case "${arg}" in
        --generator=*) generator_file="${arg#*=}" ;;
        --openssl=*) openssl_file="${arg#*=}" ;;
        --config=*) config_file="${arg#*=}" ;;
        --out=*) out_name="${arg#*=}" ;;
        --keep=*) keep="${arg#*=}" ;;
        *) echo "Unknown argument: ${arg}" >&2; exit 1 ;;
    esac
done
if [[ -z "${generator_file}" || -z "${openssl_file}" || -z "${out_name}" ]]; then
    echo "--generator, --openssl and --out are required" >&2
    exit 1
fi

runfiles="${RUNFILES_DIR:-$0.runfiles}"
generator_dir="$(dirname "$(readlink -f "${runfiles}/${generator_file}")")"
openssl_dir="$(dirname "$(readlink -f "${runfiles}/${openssl_file}")")"
out_dir="${BUILD_WORKSPACE_DIRECTORY}/third_party/openssl/${out_name}"
config_args=()
if [[ -n "${config_file}" ]]; then
    config_args=(--configure_options_file "$(readlink -f "${runfiles}/${config_file}")")
fi

# TEMPORARY reduction (to be decided later): removes the pre-generated data of every variant
# not listed in --keep. The generated Starlark (BUILD.bazel, bazel/constants/*.bzl, configs/)
# is left untouched, so a stripped platform (e.g. FreeBSD) is still selected but its build
# fails for lack of configdata.pm / configuration.h; kept variants are unaffected.
strip_variants() {
    local root="$1" variant flavor
    local -a kept_flavors=()
    [[ -n "${keep}" ]] || return 0
    local -a keep_list
    IFS=',' read -r -a keep_list <<<"${keep}"
    for variant in "${keep_list[@]}"; do
        if [[ ! -d "${root}/pregen/generated/${variant}" ]]; then
            echo "--keep: unknown variant '${variant}'" >&2
            exit 1
        fi
        # Pre-generated assembly flavour the variant uses (e.g. asm_elf), if any.
        while read -r flavor; do
            kept_flavors+=("${flavor}")
        done < <(grep -oE "\"//configs:_pregen_asm_${variant}\":.*@openssl_pregen//:asm_[a-z0-9]+" \
            "${root}/overlay/BUILD.bazel" | sed -E 's/.*:asm_//')
    done
    for dir in "${root}"/pregen/generated/*/; do
        variant="$(basename "${dir}")"
        case "${variant}" in common | asm) continue ;; esac
        if [[ ",${keep}," != *",${variant},"* ]]; then
            rm -rf "${root}/pregen/generated/${variant}" "${root}/overlay/configdata/${variant}"
        fi
    done
    for dir in "${root}"/pregen/generated/asm/*/; do
        [[ -d "${dir}" ]] || continue
        flavor="$(basename "${dir}")"
        if [[ " ${kept_flavors[*]} " != *" ${flavor} "* ]]; then
            rm -rf "${dir}"
        fi
    done
    rmdir --ignore-fail-on-non-empty "${root}/pregen/generated/asm" 2>/dev/null || true
    echo "Kept pre-generated variants (temporary reduction): ${keep}"
}

work="$(mktemp -d)"
trap 'rm -rf "${work}"' EXIT

# Configure writes into the source tree, so work on a private copy of the release.
cp -rL "${openssl_dir}" "${work}/openssl"
chmod -R u+w "${work}/openssl"

# The generator treats BUILD_WORKSPACE_DIRECTORY as its own repository root.
env -u BUILD_WORKSPACE_DIRECTORY PYTHONDONTWRITEBYTECODE=1 \
    python3 "${generator_dir}/generator/generate_constants.py" \
    --openssl_source_dir "${work}/openssl" \
    --output_dir "${work}/out/overlay" \
    --pregen_dir "${work}/out/pregen" \
    "${config_args[@]}" \
    --buildifier "$(command -v buildifier || true)"

strip_variants "${work}/out"

rm -rf "${out_dir}"
mkdir -p "${out_dir}"
cp -r "${work}/out/overlay" "${work}/out/pregen" "${out_dir}/"
echo "Generated overlay and pregen into ${out_dir}"
