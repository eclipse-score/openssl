"""Applies the //:no-<feature> flags the way Configure applies no-<feature>.

The overlay is generated from each platform's default configuration, so
include/openssl/configuration.h is rewritten at build time with the
OPENSSL_NO_* macros bazel/constants/feature_gates.bzl recorded for each set
flag (Configure's disable cascades included). Consumers then see the API of
the library that was actually built.

Configure also drops the sources build.info guards with a disabled feature;
most of them have no #ifndef guard and do not compile once the feature is
disabled. feature_gated_srcs drops them too.
"""

load("@bazel_skylib//rules:common_settings.bzl", "BuildSettingInfo")
load("//bazel/constants:feature_gates.bzl", "ALL_FEATURES", "FEATURE_MACROS", "FEATURE_SRC_GATES")

FEATURE_FLAGS_ATTRS = {
    "_feature_flags": attr.label_keyed_string_dict(
        default = {Label("//:no-" + feature): feature for feature in ALL_FEATURES},
        providers = [BuildSettingInfo],
    ),
}

# Present in configuration.h since OpenSSL 3.0; the generator checks every
# pre-generated configuration.h for it.
CONFIGURATION_H_MARKER = " * OpenSSL was configured with the following options:\n */\n"

def disabled_features(ctx):
    """Features whose //:no-<feature> flag is set.

    Args:
        ctx: Context of a rule with FEATURE_FLAGS_ATTRS.

    Returns:
        List of feature names.
    """
    return [feature for flag, feature in ctx.attr._feature_flags.items() if flag[BuildSettingInfo].value]

def configuration_h_macros(ctx):
    """OPENSSL_NO_* macros the set flags add to configuration.h.

    Args:
        ctx: Context of a rule with FEATURE_FLAGS_ATTRS.

    Returns:
        Dict used as an ordered set of macro names.
    """
    return {macro: None for feature in disabled_features(ctx) for macro in FEATURE_MACROS.get(feature, [])}

def write_configuration_h(ctx, template, output):
    """Write configuration.h with the macros of configuration_h_macros added.

    Args:
        ctx: Context of a rule with FEATURE_FLAGS_ATTRS.
        template: configuration.h as rendered for the default configuration.
        output: The declared include/openssl/configuration.h.
    """
    macros = sorted(configuration_h_macros(ctx))
    if not macros:
        ctx.actions.symlink(output = output, target_file = template)
        return
    block = "".join(["# ifndef {0}\n#  define {0}\n# endif\n".format(macro) for macro in macros])
    ctx.actions.expand_template(
        template = template,
        output = output,
        substitutions = {
            CONFIGURATION_H_MARKER: CONFIGURATION_H_MARKER + "\n/* Disabled by flags of the Bazel overlay: */\n" + block,
        },
    )

def _canonical_path(file):
    """Path of a source, generated or pre-generated file relative to the OpenSSL root."""
    path = file.short_path
    if path.startswith("../"):
        path = path.split("/", 2)[2]
    if path.startswith("generated/asm/"):
        path = path.split("/", 3)[3]
    return path

def _openssl_feature_srcs_impl(ctx):
    disabled = {feature: None for feature in disabled_features(ctx)}
    srcs = [
        src
        for src in ctx.files.srcs
        if not [feature for feature in FEATURE_SRC_GATES.get(_canonical_path(src), []) if feature in disabled]
    ]
    return [DefaultInfo(files = depset(srcs))]

_openssl_feature_srcs = rule(
    implementation = _openssl_feature_srcs_impl,
    doc = "Forwards `srcs` without the files that a set //:no-<feature> flag drops.",
    attrs = FEATURE_FLAGS_ATTRS | {
        "srcs": attr.label_list(allow_files = True),
    },
)

def feature_gated_srcs(name, srcs):
    """Declare an _openssl_feature_srcs target and return it as a `srcs` value.

    Args:
        name: Name of the filtering target.
        srcs: Sources of a cc_* target, typically a concatenation of selects.

    Returns:
        A list with the label of the filtering target.
    """
    _openssl_feature_srcs(
        name = name,
        srcs = srcs,
        tags = ["manual"],
    )
    return [":" + name]
