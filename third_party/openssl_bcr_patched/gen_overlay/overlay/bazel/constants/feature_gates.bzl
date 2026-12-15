# Generated code. DO NOT EDIT.
#
# Effect of each //:no-<feature> flag, measured by running Configure with
# no-<feature> on top of the platforms' default configurations.

# Every feature with a //:no-<feature> flag.
ALL_FEATURES = [
    "argon2",
    "aria",
    "async",
    "atexit",
    "bf",
    "blake2",
    "brotli-dynamic",
    "camellia",
    "cast",
    "chacha",
    "cmac",
    "cmp",
    "cms",
    "comp",
    "ct",
    "deprecated",
    "des",
    "dh",
    "docs",
    "dsa",
    "dtls",
    "dtls1",
    "dtls1-method",
    "dtls1_2",
    "dtls1_2-method",
    "ec",
    "ec2m",
    "ec_nistp_64_gcc_128",
    "ecdh",
    "ecdsa",
    "ecx",
    "egd",
    "engine",
    "fips-jitter",
    "gost",
    "h3demo",
    "hqinterop",
    "http",
    "idea",
    "jitter",
    "ktls",
    "md2",
    "md4",
    "mdc2",
    "ml-dsa",
    "ml-kem",
    "nextprotoneg",
    "ocb",
    "ocsp",
    "pie",
    "poly1305",
    "psk",
    "quic",
    "rc2",
    "rc4",
    "rc5",
    "rfc3779",
    "rmd160",
    "scrypt",
    "sctp",
    "seed",
    "siphash",
    "siv",
    "slh-dsa",
    "sm2",
    "sm2-precomp",
    "sm3",
    "sm4",
    "sock",
    "srp",
    "srtp",
    "ssl-trace",
    "ssl3",
    "ssl3-method",
    "sslkeylog",
    "tfo",
    "tls-deprecated-ec",
    "tls1",
    "tls1-method",
    "tls1_1",
    "tls1_1-method",
    "tls1_2",
    "tls1_2-method",
    "tls1_3",
    "ts",
    "ui-console",
    "unstable-qlog",
    "whirlpool",
    "winstore",
    "zstd-dynamic",
]

# feature -> OPENSSL_NO_* macros added to configuration.h (cascades included).
FEATURE_MACROS = {
    "argon2": [
        "OPENSSL_NO_ARGON2",
    ],
    "aria": [
        "OPENSSL_NO_ARIA",
    ],
    "async": [
        "OPENSSL_NO_ASYNC",
    ],
    "atexit": [
        "OPENSSL_NO_ATEXIT",
    ],
    "bf": [
        "OPENSSL_NO_BF",
    ],
    "blake2": [
        "OPENSSL_NO_ARGON2",
        "OPENSSL_NO_BLAKE2",
    ],
    "camellia": [
        "OPENSSL_NO_CAMELLIA",
    ],
    "cast": [
        "OPENSSL_NO_CAST",
    ],
    "chacha": [
        "OPENSSL_NO_CHACHA",
    ],
    "cmac": [
        "OPENSSL_NO_CMAC",
        "OPENSSL_NO_SIV",
    ],
    "cmp": [
        "OPENSSL_NO_CMP",
        "OPENSSL_NO_CRMF",
    ],
    "cms": [
        "OPENSSL_NO_CMS",
    ],
    "comp": [
        "OPENSSL_NO_COMP",
    ],
    "ct": [
        "OPENSSL_NO_CT",
    ],
    "deprecated": [
        "OPENSSL_NO_CAPIENG",
        "OPENSSL_NO_DEPRECATED",
        "OPENSSL_NO_DEVCRYPTOENG",
        "OPENSSL_NO_ENGINE",
        "OPENSSL_NO_PADLOCKENG",
        "OPENSSL_NO_SRP",
        "OPENSSL_NO_TLS_DEPRECATED_EC",
    ],
    "des": [
        "OPENSSL_NO_DES",
        "OPENSSL_NO_MDC2",
    ],
    "dh": [
        "OPENSSL_NO_DH",
    ],
    "docs": [
        "OPENSSL_NO_DOCS",
    ],
    "dsa": [
        "OPENSSL_NO_DSA",
    ],
    "dtls": [
        "OPENSSL_NO_DTLS",
        "OPENSSL_NO_DTLS1",
        "OPENSSL_NO_DTLS1_2",
    ],
    "dtls1": [
        "OPENSSL_NO_DTLS1",
    ],
    "dtls1-method": [
        "OPENSSL_NO_DTLS1",
        "OPENSSL_NO_DTLS1_METHOD",
    ],
    "dtls1_2": [
        "OPENSSL_NO_DTLS1_2",
    ],
    "dtls1_2-method": [
        "OPENSSL_NO_DTLS1_2",
        "OPENSSL_NO_DTLS1_2_METHOD",
    ],
    "ec": [
        "OPENSSL_NO_EC",
        "OPENSSL_NO_EC2M",
        "OPENSSL_NO_ECDH",
        "OPENSSL_NO_ECDSA",
        "OPENSSL_NO_ECX",
        "OPENSSL_NO_GOST",
        "OPENSSL_NO_SM2",
        "OPENSSL_NO_TLS_DEPRECATED_EC",
    ],
    "ec2m": [
        "OPENSSL_NO_EC2M",
    ],
    "ecdh": [
        "OPENSSL_NO_ECDH",
    ],
    "ecdsa": [
        "OPENSSL_NO_ECDSA",
    ],
    "ecx": [
        "OPENSSL_NO_ECX",
    ],
    "engine": [
        "OPENSSL_NO_CAPIENG",
        "OPENSSL_NO_DEVCRYPTOENG",
        "OPENSSL_NO_ENGINE",
        "OPENSSL_NO_PADLOCKENG",
    ],
    "gost": [
        "OPENSSL_NO_GOST",
    ],
    "http": [
        "OPENSSL_NO_HTTP",
        "OPENSSL_NO_OCSP",
    ],
    "idea": [
        "OPENSSL_NO_IDEA",
    ],
    "md4": [
        "OPENSSL_NO_MD4",
    ],
    "mdc2": [
        "OPENSSL_NO_MDC2",
    ],
    "ml-dsa": [
        "OPENSSL_NO_ML_DSA",
    ],
    "ml-kem": [
        "OPENSSL_NO_ML_KEM",
    ],
    "nextprotoneg": [
        "OPENSSL_NO_NEXTPROTONEG",
    ],
    "ocb": [
        "OPENSSL_NO_OCB",
    ],
    "ocsp": [
        "OPENSSL_NO_OCSP",
    ],
    "poly1305": [
        "OPENSSL_NO_POLY1305",
    ],
    "psk": [
        "OPENSSL_NO_PSK",
    ],
    "quic": [
        "OPENSSL_NO_QLOG",
        "OPENSSL_NO_QUIC",
        "OPENSSL_NO_UNSTABLE_QLOG",
    ],
    "rc2": [
        "OPENSSL_NO_RC2",
    ],
    "rc4": [
        "OPENSSL_NO_RC4",
    ],
    "rfc3779": [
        "OPENSSL_NO_RFC3779",
    ],
    "rmd160": [
        "OPENSSL_NO_RMD160",
    ],
    "scrypt": [
        "OPENSSL_NO_SCRYPT",
    ],
    "seed": [
        "OPENSSL_NO_SEED",
    ],
    "siphash": [
        "OPENSSL_NO_SIPHASH",
    ],
    "siv": [
        "OPENSSL_NO_SIV",
    ],
    "slh-dsa": [
        "OPENSSL_NO_SLH_DSA",
    ],
    "sm2": [
        "OPENSSL_NO_SM2",
    ],
    "sm2-precomp": [
        "OPENSSL_NO_SM2_PRECOMP",
    ],
    "sm3": [
        "OPENSSL_NO_SM2",
        "OPENSSL_NO_SM3",
    ],
    "sm4": [
        "OPENSSL_NO_SM4",
    ],
    "sock": [
        "OPENSSL_NO_DGRAM",
        "OPENSSL_NO_DTLS",
        "OPENSSL_NO_DTLS1",
        "OPENSSL_NO_DTLS1_2",
        "OPENSSL_NO_QLOG",
        "OPENSSL_NO_QUIC",
        "OPENSSL_NO_SOCK",
        "OPENSSL_NO_UNSTABLE_QLOG",
    ],
    "srp": [
        "OPENSSL_NO_SRP",
    ],
    "srtp": [
        "OPENSSL_NO_SRTP",
    ],
    "ssl-trace": [
        "OPENSSL_NO_SSL_TRACE",
    ],
    "tls-deprecated-ec": [
        "OPENSSL_NO_TLS_DEPRECATED_EC",
    ],
    "tls1": [
        "OPENSSL_NO_TLS1",
    ],
    "tls1-method": [
        "OPENSSL_NO_TLS1",
        "OPENSSL_NO_TLS1_METHOD",
    ],
    "tls1_1": [
        "OPENSSL_NO_TLS1",
        "OPENSSL_NO_TLS1_1",
    ],
    "tls1_1-method": [
        "OPENSSL_NO_TLS1",
        "OPENSSL_NO_TLS1_1",
        "OPENSSL_NO_TLS1_1_METHOD",
    ],
    "tls1_2": [
        "OPENSSL_NO_TLS1",
        "OPENSSL_NO_TLS1_1",
        "OPENSSL_NO_TLS1_2",
    ],
    "tls1_2-method": [
        "OPENSSL_NO_TLS1",
        "OPENSSL_NO_TLS1_1",
        "OPENSSL_NO_TLS1_2",
        "OPENSSL_NO_TLS1_2_METHOD",
    ],
    "tls1_3": [
        "OPENSSL_NO_QLOG",
        "OPENSSL_NO_QUIC",
        "OPENSSL_NO_TLS1_3",
        "OPENSSL_NO_UNSTABLE_QLOG",
    ],
    "ts": [
        "OPENSSL_NO_TS",
    ],
    "ui-console": [
        "OPENSSL_NO_UI_CONSOLE",
    ],
    "unstable-qlog": [
        "OPENSSL_NO_QLOG",
        "OPENSSL_NO_UNSTABLE_QLOG",
    ],
    "whirlpool": [
        "OPENSSL_NO_WHIRLPOOL",
    ],
    "winstore": [
        "OPENSSL_NO_WINSTORE",
    ],
}

# Source, generated or assembly file -> features whose flag drops it from the build.
FEATURE_SRC_GATES = {
    "apps/cmp.c": [
        "cmp",
    ],
    "apps/cms.c": [
        "cms",
    ],
    "apps/dhparam.c": [
        "dh",
    ],
    "apps/dsa.c": [
        "dsa",
    ],
    "apps/dsaparam.c": [
        "dsa",
    ],
    "apps/ec.c": [
        "ec",
    ],
    "apps/ecparam.c": [
        "ec",
    ],
    "apps/engine.c": [
        "deprecated",
        "engine",
    ],
    "apps/gendsa.c": [
        "dsa",
    ],
    "apps/lib/cmp_mock_srv.c": [
        "cmp",
    ],
    "apps/lib/tlssrp_depr.c": [
        "deprecated",
        "srp",
    ],
    "apps/ocsp.c": [
        "http",
        "ocsp",
    ],
    "apps/rsautl.c": [
        "deprecated",
    ],
    "apps/srp.c": [
        "deprecated",
        "srp",
    ],
    "apps/ts.c": [
        "ts",
    ],
    "crypto/aes/aes_ige.c": [
        "deprecated",
    ],
    "crypto/aria/aria.c": [
        "aria",
    ],
    "crypto/asn1/n_pkey.c": [
        "rc4",
    ],
    "crypto/asn1/x_long.c": [
        "deprecated",
    ],
    "crypto/bf/bf_cfb64.c": [
        "bf",
    ],
    "crypto/bf/bf_ecb.c": [
        "bf",
    ],
    "crypto/bf/bf_enc.c": [
        "bf",
    ],
    "crypto/bf/bf_ofb64.c": [
        "bf",
    ],
    "crypto/bf/bf_skey.c": [
        "bf",
    ],
    "crypto/bn/armv4-gf2m.S": [
        "ec",
        "ec2m",
    ],
    "crypto/bn/bn_depr.c": [
        "deprecated",
    ],
    "crypto/bn/bn_x931p.c": [
        "deprecated",
    ],
    "crypto/bn/s390x-gf2m.s": [
        "ec",
        "ec2m",
    ],
    "crypto/camellia/camellia.c": [
        "camellia",
    ],
    "crypto/camellia/cmll-x86_64.s": [
        "camellia",
    ],
    "crypto/camellia/cmll_cbc.c": [
        "camellia",
    ],
    "crypto/camellia/cmll_cfb.c": [
        "camellia",
    ],
    "crypto/camellia/cmll_ctr.c": [
        "camellia",
    ],
    "crypto/camellia/cmll_ecb.c": [
        "camellia",
    ],
    "crypto/camellia/cmll_misc.c": [
        "camellia",
    ],
    "crypto/camellia/cmll_ofb.c": [
        "camellia",
    ],
    "crypto/cast/c_cfb64.c": [
        "cast",
    ],
    "crypto/cast/c_ecb.c": [
        "cast",
    ],
    "crypto/cast/c_enc.c": [
        "cast",
    ],
    "crypto/cast/c_ofb64.c": [
        "cast",
    ],
    "crypto/cast/c_skey.c": [
        "cast",
    ],
    "crypto/chacha/chacha-armv4.S": [
        "chacha",
    ],
    "crypto/chacha/chacha-armv8-sve.S": [
        "chacha",
    ],
    "crypto/chacha/chacha-armv8.S": [
        "chacha",
    ],
    "crypto/chacha/chacha-ppc.s": [
        "chacha",
    ],
    "crypto/chacha/chacha-riscv64-v-zbb-zvkb.s": [
        "chacha",
    ],
    "crypto/chacha/chacha-riscv64-v-zbb.s": [
        "chacha",
    ],
    "crypto/chacha/chacha-s390x.S": [
        "chacha",
    ],
    "crypto/chacha/chacha-x86_64.s": [
        "chacha",
    ],
    "crypto/chacha/chacha_enc.c": [
        "chacha",
    ],
    "crypto/chacha/chacha_ppc.c": [
        "chacha",
    ],
    "crypto/chacha/chacha_riscv.c": [
        "chacha",
    ],
    "crypto/chacha/chachap10-ppc.s": [
        "chacha",
    ],
    "crypto/cmac/cmac.c": [
        "cmac",
    ],
    "crypto/cmp/cmp_asn.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_client.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_ctx.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_err.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_genm.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_hdr.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_http.c": [
        "cmp",
        "http",
    ],
    "crypto/cmp/cmp_msg.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_protect.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_server.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_status.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_util.c": [
        "cmp",
    ],
    "crypto/cmp/cmp_vfy.c": [
        "cmp",
    ],
    "crypto/cms/cms_asn1.c": [
        "cms",
    ],
    "crypto/cms/cms_att.c": [
        "cms",
    ],
    "crypto/cms/cms_cd.c": [
        "cms",
    ],
    "crypto/cms/cms_dd.c": [
        "cms",
    ],
    "crypto/cms/cms_dh.c": [
        "cms",
    ],
    "crypto/cms/cms_ec.c": [
        "cms",
    ],
    "crypto/cms/cms_enc.c": [
        "cms",
    ],
    "crypto/cms/cms_env.c": [
        "cms",
    ],
    "crypto/cms/cms_err.c": [
        "cms",
    ],
    "crypto/cms/cms_ess.c": [
        "cms",
    ],
    "crypto/cms/cms_io.c": [
        "cms",
    ],
    "crypto/cms/cms_kari.c": [
        "cms",
    ],
    "crypto/cms/cms_lib.c": [
        "cms",
    ],
    "crypto/cms/cms_pwri.c": [
        "cms",
    ],
    "crypto/cms/cms_rsa.c": [
        "cms",
    ],
    "crypto/cms/cms_sd.c": [
        "cms",
    ],
    "crypto/cms/cms_smime.c": [
        "cms",
    ],
    "crypto/comp/c_brotli.c": [
        "comp",
    ],
    "crypto/comp/c_zlib.c": [
        "comp",
    ],
    "crypto/comp/c_zstd.c": [
        "comp",
    ],
    "crypto/comp/comp_err.c": [
        "comp",
    ],
    "crypto/comp/comp_lib.c": [
        "comp",
    ],
    "crypto/crmf/crmf_asn.c": [
        "cmp",
    ],
    "crypto/crmf/crmf_err.c": [
        "cmp",
    ],
    "crypto/crmf/crmf_lib.c": [
        "cmp",
    ],
    "crypto/crmf/crmf_pbm.c": [
        "cmp",
    ],
    "crypto/ct/ct_b64.c": [
        "ct",
    ],
    "crypto/ct/ct_err.c": [
        "ct",
    ],
    "crypto/ct/ct_log.c": [
        "ct",
    ],
    "crypto/ct/ct_oct.c": [
        "ct",
    ],
    "crypto/ct/ct_policy.c": [
        "ct",
    ],
    "crypto/ct/ct_prn.c": [
        "ct",
    ],
    "crypto/ct/ct_sct.c": [
        "ct",
    ],
    "crypto/ct/ct_sct_ctx.c": [
        "ct",
    ],
    "crypto/ct/ct_vfy.c": [
        "ct",
    ],
    "crypto/ct/ct_x509v3.c": [
        "ct",
    ],
    "crypto/des/cbc_cksm.c": [
        "des",
    ],
    "crypto/des/cbc_enc.c": [
        "des",
    ],
    "crypto/des/cfb64ede.c": [
        "des",
    ],
    "crypto/des/cfb64enc.c": [
        "des",
    ],
    "crypto/des/cfb_enc.c": [
        "des",
    ],
    "crypto/des/des_enc.c": [
        "des",
    ],
    "crypto/des/ecb3_enc.c": [
        "des",
    ],
    "crypto/des/ecb_enc.c": [
        "des",
    ],
    "crypto/des/fcrypt.c": [
        "des",
    ],
    "crypto/des/fcrypt_b.c": [
        "des",
    ],
    "crypto/des/ofb64ede.c": [
        "des",
    ],
    "crypto/des/ofb64enc.c": [
        "des",
    ],
    "crypto/des/ofb_enc.c": [
        "des",
    ],
    "crypto/des/pcbc_enc.c": [
        "des",
    ],
    "crypto/des/qud_cksm.c": [
        "des",
    ],
    "crypto/des/rand_key.c": [
        "des",
    ],
    "crypto/des/set_key.c": [
        "des",
    ],
    "crypto/des/str2key.c": [
        "des",
    ],
    "crypto/des/xcbc_enc.c": [
        "des",
    ],
    "crypto/dh/dh_ameth.c": [
        "dh",
    ],
    "crypto/dh/dh_asn1.c": [
        "dh",
    ],
    "crypto/dh/dh_backend.c": [
        "dh",
    ],
    "crypto/dh/dh_check.c": [
        "dh",
    ],
    "crypto/dh/dh_depr.c": [
        "deprecated",
        "dh",
    ],
    "crypto/dh/dh_err.c": [
        "dh",
    ],
    "crypto/dh/dh_gen.c": [
        "dh",
    ],
    "crypto/dh/dh_group_params.c": [
        "dh",
    ],
    "crypto/dh/dh_kdf.c": [
        "dh",
    ],
    "crypto/dh/dh_key.c": [
        "dh",
    ],
    "crypto/dh/dh_lib.c": [
        "dh",
    ],
    "crypto/dh/dh_meth.c": [
        "dh",
    ],
    "crypto/dh/dh_pmeth.c": [
        "dh",
    ],
    "crypto/dh/dh_prn.c": [
        "dh",
    ],
    "crypto/dh/dh_rfc5114.c": [
        "dh",
    ],
    "crypto/dsa/dsa_ameth.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_asn1.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_backend.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_check.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_depr.c": [
        "deprecated",
        "dsa",
    ],
    "crypto/dsa/dsa_err.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_gen.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_key.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_lib.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_meth.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_ossl.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_pmeth.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_prn.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_sign.c": [
        "dsa",
    ],
    "crypto/dsa/dsa_vrf.c": [
        "dsa",
    ],
    "crypto/ec/curve25519.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/curve448/arch_32/f_impl32.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/curve448/arch_64/f_impl64.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/curve448/curve448.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/curve448/curve448_tables.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/curve448/eddsa.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/curve448/f_generic.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/curve448/scalar.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/ec2_oct.c": [
        "ec",
    ],
    "crypto/ec/ec2_smpl.c": [
        "ec",
    ],
    "crypto/ec/ec_ameth.c": [
        "ec",
    ],
    "crypto/ec/ec_asn1.c": [
        "ec",
    ],
    "crypto/ec/ec_backend.c": [
        "ec",
    ],
    "crypto/ec/ec_check.c": [
        "ec",
    ],
    "crypto/ec/ec_curve.c": [
        "ec",
    ],
    "crypto/ec/ec_cvt.c": [
        "ec",
    ],
    "crypto/ec/ec_deprecated.c": [
        "ec",
    ],
    "crypto/ec/ec_err.c": [
        "ec",
    ],
    "crypto/ec/ec_key.c": [
        "ec",
    ],
    "crypto/ec/ec_kmeth.c": [
        "ec",
    ],
    "crypto/ec/ec_lib.c": [
        "ec",
    ],
    "crypto/ec/ec_mult.c": [
        "ec",
    ],
    "crypto/ec/ec_oct.c": [
        "ec",
    ],
    "crypto/ec/ec_pmeth.c": [
        "ec",
    ],
    "crypto/ec/ec_print.c": [
        "ec",
    ],
    "crypto/ec/ecdh_kdf.c": [
        "ec",
    ],
    "crypto/ec/ecdh_ossl.c": [
        "ec",
    ],
    "crypto/ec/ecdsa_ossl.c": [
        "ec",
    ],
    "crypto/ec/ecdsa_sign.c": [
        "ec",
    ],
    "crypto/ec/ecdsa_vrf.c": [
        "ec",
    ],
    "crypto/ec/eck_prn.c": [
        "ec",
    ],
    "crypto/ec/ecp_mont.c": [
        "ec",
    ],
    "crypto/ec/ecp_nist.c": [
        "ec",
    ],
    "crypto/ec/ecp_nistz256-armv4.S": [
        "ec",
    ],
    "crypto/ec/ecp_nistz256-armv8.S": [
        "ec",
    ],
    "crypto/ec/ecp_nistz256-ppc64.s": [
        "ec",
    ],
    "crypto/ec/ecp_nistz256-x86_64.s": [
        "ec",
    ],
    "crypto/ec/ecp_nistz256.c": [
        "ec",
    ],
    "crypto/ec/ecp_oct.c": [
        "ec",
    ],
    "crypto/ec/ecp_ppc.c": [
        "ec",
    ],
    "crypto/ec/ecp_s390x_nistp.c": [
        "ec",
    ],
    "crypto/ec/ecp_sm2p256-armv8.S": [
        "ec",
        "sm2",
        "sm3",
    ],
    "crypto/ec/ecp_sm2p256.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "crypto/ec/ecp_sm2p256_table.c": [
        "ec",
        "sm2",
        "sm2-precomp",
        "sm3",
    ],
    "crypto/ec/ecp_smpl.c": [
        "ec",
    ],
    "crypto/ec/ecx_backend.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/ecx_key.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/ecx_meth.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/ecx_s390x.c": [
        "ec",
        "ecx",
    ],
    "crypto/ec/x25519-ppc64.s": [
        "ec",
        "ecx",
    ],
    "crypto/ec/x25519-x86_64.s": [
        "ec",
        "ecx",
    ],
    "crypto/engine/eng_all.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_cnf.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_ctrl.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_dyn.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_err.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_fat.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_init.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_lib.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_list.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_openssl.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_pkey.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_rdrand.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/eng_table.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_asnmth.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_cipher.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_dh.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_digest.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_dsa.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_eckey.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_pkmeth.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_rand.c": [
        "deprecated",
        "engine",
    ],
    "crypto/engine/tb_rsa.c": [
        "deprecated",
        "engine",
    ],
    "crypto/evp/e_camellia.c": [
        "camellia",
    ],
    "crypto/evp/e_old.c": [
        "deprecated",
    ],
    "crypto/evp/e_seed.c": [
        "seed",
    ],
    "crypto/evp/legacy_blake2.c": [
        "blake2",
    ],
    "crypto/evp/legacy_md4.c": [
        "md4",
    ],
    "crypto/evp/legacy_mdc2.c": [
        "des",
        "mdc2",
    ],
    "crypto/evp/legacy_ripemd.c": [
        "rmd160",
    ],
    "crypto/evp/legacy_wp.c": [
        "whirlpool",
    ],
    "crypto/evp/p_dec.c": [
        "deprecated",
    ],
    "crypto/evp/p_enc.c": [
        "deprecated",
    ],
    "crypto/http/http_client.c": [
        "http",
    ],
    "crypto/http/http_err.c": [
        "http",
    ],
    "crypto/idea/i_cbc.c": [
        "idea",
    ],
    "crypto/idea/i_cfb64.c": [
        "idea",
    ],
    "crypto/idea/i_ecb.c": [
        "idea",
    ],
    "crypto/idea/i_ofb64.c": [
        "idea",
    ],
    "crypto/idea/i_skey.c": [
        "idea",
    ],
    "crypto/md4/md4_dgst.c": [
        "md4",
    ],
    "crypto/md4/md4_one.c": [
        "md4",
    ],
    "crypto/mdc2/mdc2_one.c": [
        "des",
        "mdc2",
    ],
    "crypto/mdc2/mdc2dgst.c": [
        "des",
        "mdc2",
    ],
    "crypto/ml_dsa/ml_dsa_encoders.c": [
        "ml-dsa",
    ],
    "crypto/ml_dsa/ml_dsa_key.c": [
        "ml-dsa",
    ],
    "crypto/ml_dsa/ml_dsa_key_compress.c": [
        "ml-dsa",
    ],
    "crypto/ml_dsa/ml_dsa_matrix.c": [
        "ml-dsa",
    ],
    "crypto/ml_dsa/ml_dsa_ntt.c": [
        "ml-dsa",
    ],
    "crypto/ml_dsa/ml_dsa_params.c": [
        "ml-dsa",
    ],
    "crypto/ml_dsa/ml_dsa_sample.c": [
        "ml-dsa",
    ],
    "crypto/ml_dsa/ml_dsa_sign.c": [
        "ml-dsa",
    ],
    "crypto/ml_kem/ml_kem.c": [
        "ml-kem",
    ],
    "crypto/ocsp/ocsp_asn.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/ocsp_cl.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/ocsp_err.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/ocsp_ext.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/ocsp_http.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/ocsp_lib.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/ocsp_prn.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/ocsp_srv.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/ocsp_vfy.c": [
        "http",
        "ocsp",
    ],
    "crypto/ocsp/v3_ocsp.c": [
        "http",
        "ocsp",
    ],
    "crypto/poly1305/poly1305-armv4.S": [
        "poly1305",
    ],
    "crypto/poly1305/poly1305-armv8.S": [
        "poly1305",
    ],
    "crypto/poly1305/poly1305-ppc.s": [
        "poly1305",
    ],
    "crypto/poly1305/poly1305-ppcfp.s": [
        "poly1305",
    ],
    "crypto/poly1305/poly1305-s390x.S": [
        "poly1305",
    ],
    "crypto/poly1305/poly1305-x86_64.s": [
        "poly1305",
    ],
    "crypto/poly1305/poly1305.c": [
        "poly1305",
    ],
    "crypto/poly1305/poly1305_ppc.c": [
        "poly1305",
    ],
    "crypto/rand/rand_meth.c": [
        "deprecated",
    ],
    "crypto/rc2/rc2_cbc.c": [
        "rc2",
    ],
    "crypto/rc2/rc2_ecb.c": [
        "rc2",
    ],
    "crypto/rc2/rc2_skey.c": [
        "rc2",
    ],
    "crypto/rc2/rc2cfb64.c": [
        "rc2",
    ],
    "crypto/rc2/rc2ofb64.c": [
        "rc2",
    ],
    "crypto/rc4/rc4-md5-x86_64.s": [
        "rc4",
    ],
    "crypto/rc4/rc4-s390x.s": [
        "rc4",
    ],
    "crypto/rc4/rc4-x86_64.s": [
        "rc4",
    ],
    "crypto/rc4/rc4_enc.c": [
        "rc4",
    ],
    "crypto/rc4/rc4_skey.c": [
        "rc4",
    ],
    "crypto/ripemd/rmd_dgst.c": [
        "rmd160",
    ],
    "crypto/ripemd/rmd_one.c": [
        "rmd160",
    ],
    "crypto/rsa/rsa_depr.c": [
        "deprecated",
    ],
    "crypto/rsa/rsa_x931g.c": [
        "deprecated",
    ],
    "crypto/seed/seed.c": [
        "seed",
    ],
    "crypto/seed/seed_cbc.c": [
        "seed",
    ],
    "crypto/seed/seed_cfb.c": [
        "seed",
    ],
    "crypto/seed/seed_ecb.c": [
        "seed",
    ],
    "crypto/seed/seed_ofb.c": [
        "seed",
    ],
    "crypto/slh_dsa/slh_adrs.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_dsa.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_dsa_hash_ctx.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_dsa_key.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_fors.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_hash.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_hypertree.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_params.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_wots.c": [
        "slh-dsa",
    ],
    "crypto/slh_dsa/slh_xmss.c": [
        "slh-dsa",
    ],
    "crypto/sm2/sm2_crypt.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "crypto/sm2/sm2_err.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "crypto/sm2/sm2_key.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "crypto/sm2/sm2_sign.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "crypto/sm3/legacy_sm3.c": [
        "sm3",
    ],
    "crypto/sm3/sm3-armv8.S": [
        "sm3",
    ],
    "crypto/sm3/sm3-riscv64-zvksh.S": [
        "sm3",
    ],
    "crypto/sm3/sm3.c": [
        "sm3",
    ],
    "crypto/sm3/sm3_riscv.c": [
        "sm3",
    ],
    "crypto/sm4/sm4-armv8.S": [
        "sm4",
    ],
    "crypto/sm4/sm4-riscv64-zvksed.s": [
        "sm4",
    ],
    "crypto/sm4/sm4.c": [
        "sm4",
    ],
    "crypto/sm4/vpsm4-armv8.S": [
        "sm4",
    ],
    "crypto/sm4/vpsm4_ex-armv8.S": [
        "sm4",
    ],
    "crypto/srp/srp_lib.c": [
        "deprecated",
        "srp",
    ],
    "crypto/srp/srp_vfy.c": [
        "deprecated",
        "srp",
    ],
    "crypto/store/store_init.c": [
        "deprecated",
    ],
    "crypto/store/store_register.c": [
        "deprecated",
    ],
    "crypto/ts/ts_asn1.c": [
        "ts",
    ],
    "crypto/ts/ts_conf.c": [
        "ts",
    ],
    "crypto/ts/ts_err.c": [
        "ts",
    ],
    "crypto/ts/ts_lib.c": [
        "ts",
    ],
    "crypto/ts/ts_req_print.c": [
        "ts",
    ],
    "crypto/ts/ts_req_utils.c": [
        "ts",
    ],
    "crypto/ts/ts_rsp_print.c": [
        "ts",
    ],
    "crypto/ts/ts_rsp_sign.c": [
        "ts",
    ],
    "crypto/ts/ts_rsp_utils.c": [
        "ts",
    ],
    "crypto/ts/ts_rsp_verify.c": [
        "ts",
    ],
    "crypto/ts/ts_verify_ctx.c": [
        "ts",
    ],
    "crypto/whrlpool/wp-x86_64.s": [
        "whirlpool",
    ],
    "crypto/whrlpool/wp_block.c": [
        "whirlpool",
    ],
    "crypto/whrlpool/wp_dgst.c": [
        "whirlpool",
    ],
    "crypto/x509/x509type.c": [
        "deprecated",
    ],
    "engines/e_capi.c": [
        "deprecated",
        "engine",
    ],
    "engines/e_devcrypto.c": [
        "deprecated",
        "engine",
    ],
    "engines/e_padlock-x86_64.s": [
        "deprecated",
        "engine",
    ],
    "engines/e_padlock.c": [
        "deprecated",
        "engine",
    ],
    "providers/common/der/der_dsa_gen.c": [
        "dsa",
    ],
    "providers/common/der/der_dsa_key.c": [
        "dsa",
    ],
    "providers/common/der/der_dsa_sig.c": [
        "dsa",
    ],
    "providers/common/der/der_ec_gen.c": [
        "ec",
    ],
    "providers/common/der/der_ec_key.c": [
        "ec",
    ],
    "providers/common/der/der_ec_sig.c": [
        "ec",
    ],
    "providers/common/der/der_ecx_gen.c": [
        "ec",
        "ecx",
    ],
    "providers/common/der/der_ecx_key.c": [
        "ec",
        "ecx",
    ],
    "providers/common/der/der_ml_dsa_gen.c": [
        "ml-dsa",
    ],
    "providers/common/der/der_ml_dsa_key.c": [
        "ml-dsa",
    ],
    "providers/common/der/der_slh_dsa_gen.c": [
        "slh-dsa",
    ],
    "providers/common/der/der_slh_dsa_key.c": [
        "slh-dsa",
    ],
    "providers/common/der/der_sm2_gen.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "providers/common/der/der_sm2_key.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "providers/common/der/der_sm2_sig.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "providers/implementations/asymciphers/sm2_enc.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "providers/implementations/ciphers/cipher_aes_gcm_siv.c": [
        "cmac",
        "siv",
    ],
    "providers/implementations/ciphers/cipher_aes_gcm_siv_hw.c": [
        "cmac",
        "siv",
    ],
    "providers/implementations/ciphers/cipher_aes_gcm_siv_polyval.c": [
        "cmac",
        "siv",
    ],
    "providers/implementations/ciphers/cipher_aes_ocb.c": [
        "ocb",
    ],
    "providers/implementations/ciphers/cipher_aes_ocb_hw.c": [
        "ocb",
    ],
    "providers/implementations/ciphers/cipher_aes_siv.c": [
        "cmac",
        "siv",
    ],
    "providers/implementations/ciphers/cipher_aes_siv_hw.c": [
        "cmac",
        "siv",
    ],
    "providers/implementations/ciphers/cipher_aria.c": [
        "aria",
    ],
    "providers/implementations/ciphers/cipher_aria_ccm.c": [
        "aria",
    ],
    "providers/implementations/ciphers/cipher_aria_ccm_hw.c": [
        "aria",
    ],
    "providers/implementations/ciphers/cipher_aria_gcm.c": [
        "aria",
    ],
    "providers/implementations/ciphers/cipher_aria_gcm_hw.c": [
        "aria",
    ],
    "providers/implementations/ciphers/cipher_aria_hw.c": [
        "aria",
    ],
    "providers/implementations/ciphers/cipher_camellia.c": [
        "camellia",
    ],
    "providers/implementations/ciphers/cipher_camellia_hw.c": [
        "camellia",
    ],
    "providers/implementations/ciphers/cipher_chacha20.c": [
        "chacha",
    ],
    "providers/implementations/ciphers/cipher_chacha20_hw.c": [
        "chacha",
    ],
    "providers/implementations/ciphers/cipher_chacha20_poly1305.c": [
        "chacha",
        "poly1305",
    ],
    "providers/implementations/ciphers/cipher_chacha20_poly1305_hw.c": [
        "chacha",
        "poly1305",
    ],
    "providers/implementations/ciphers/cipher_sm4.c": [
        "sm4",
    ],
    "providers/implementations/ciphers/cipher_sm4_ccm.c": [
        "sm4",
    ],
    "providers/implementations/ciphers/cipher_sm4_ccm_hw.c": [
        "sm4",
    ],
    "providers/implementations/ciphers/cipher_sm4_gcm.c": [
        "sm4",
    ],
    "providers/implementations/ciphers/cipher_sm4_gcm_hw.c": [
        "sm4",
    ],
    "providers/implementations/ciphers/cipher_sm4_hw.c": [
        "sm4",
    ],
    "providers/implementations/ciphers/cipher_sm4_xts.c": [
        "sm4",
    ],
    "providers/implementations/ciphers/cipher_sm4_xts_hw.c": [
        "sm4",
    ],
    "providers/implementations/ciphers/cipher_tdes.c": [
        "des",
    ],
    "providers/implementations/ciphers/cipher_tdes_common.c": [
        "des",
    ],
    "providers/implementations/ciphers/cipher_tdes_default.c": [
        "des",
    ],
    "providers/implementations/ciphers/cipher_tdes_default_hw.c": [
        "des",
    ],
    "providers/implementations/ciphers/cipher_tdes_hw.c": [
        "des",
    ],
    "providers/implementations/ciphers/cipher_tdes_wrap.c": [
        "des",
    ],
    "providers/implementations/ciphers/cipher_tdes_wrap_hw.c": [
        "des",
    ],
    "providers/implementations/digests/blake2_prov.c": [
        "blake2",
    ],
    "providers/implementations/digests/blake2b_prov.c": [
        "blake2",
    ],
    "providers/implementations/digests/blake2s_prov.c": [
        "blake2",
    ],
    "providers/implementations/digests/ripemd_prov.c": [
        "rmd160",
    ],
    "providers/implementations/digests/sm3_prov.c": [
        "sm3",
    ],
    "providers/implementations/encode_decode/encode_key2blob.c": [
        "ec",
    ],
    "providers/implementations/encode_decode/ml_dsa_codecs.c": [
        "ml-dsa",
    ],
    "providers/implementations/encode_decode/ml_kem_codecs.c": [
        "ml-kem",
    ],
    "providers/implementations/exchange/dh_exch.c": [
        "dh",
    ],
    "providers/implementations/exchange/ecdh_exch.c": [
        "ec",
    ],
    "providers/implementations/exchange/ecx_exch.c": [
        "ec",
        "ecx",
    ],
    "providers/implementations/kem/ec_kem.c": [
        "ec",
    ],
    "providers/implementations/kem/ecx_kem.c": [
        "ec",
        "ecx",
    ],
    "providers/implementations/kem/kem_util.c": [
        "ec",
    ],
    "providers/implementations/kem/ml_kem_kem.c": [
        "ml-kem",
    ],
    "providers/implementations/kem/mlx_kem.c": [
        "ec",
        "ml-kem",
    ],
    "providers/implementations/keymgmt/dh_kmgmt.c": [
        "dh",
    ],
    "providers/implementations/keymgmt/dsa_kmgmt.c": [
        "dsa",
    ],
    "providers/implementations/keymgmt/ec_kmgmt.c": [
        "ec",
    ],
    "providers/implementations/keymgmt/ecx_kmgmt.c": [
        "ec",
        "ecx",
    ],
    "providers/implementations/keymgmt/ml_dsa_kmgmt.c": [
        "ml-dsa",
    ],
    "providers/implementations/keymgmt/ml_kem_kmgmt.c": [
        "ml-kem",
    ],
    "providers/implementations/keymgmt/mlx_kmgmt.c": [
        "ec",
        "ml-kem",
    ],
    "providers/implementations/keymgmt/slh_dsa_kmgmt.c": [
        "slh-dsa",
    ],
    "providers/implementations/macs/blake2b_mac.c": [
        "blake2",
    ],
    "providers/implementations/macs/blake2s_mac.c": [
        "blake2",
    ],
    "providers/implementations/macs/cmac_prov.c": [
        "cmac",
    ],
    "providers/implementations/macs/poly1305_prov.c": [
        "poly1305",
    ],
    "providers/implementations/macs/siphash_prov.c": [
        "siphash",
    ],
    "providers/implementations/signature/dsa_sig.c": [
        "dsa",
    ],
    "providers/implementations/signature/ecdsa_sig.c": [
        "ec",
    ],
    "providers/implementations/signature/eddsa_sig.c": [
        "ec",
        "ecx",
    ],
    "providers/implementations/signature/ml_dsa_sig.c": [
        "ml-dsa",
    ],
    "providers/implementations/signature/slh_dsa_sig.c": [
        "slh-dsa",
    ],
    "providers/implementations/signature/sm2_sig.c": [
        "ec",
        "sm2",
        "sm3",
    ],
    "providers/implementations/storemgmt/winstore_store.c": [
        "winstore",
    ],
    "ssl/priority_queue.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/cc_newreno.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/json_enc.c": [
        "quic",
        "sock",
        "tls1_3",
        "unstable-qlog",
    ],
    "ssl/quic/qlog.c": [
        "quic",
        "sock",
        "tls1_3",
        "unstable-qlog",
    ],
    "ssl/quic/qlog_event_helpers.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_ackm.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_cfq.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_channel.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_demux.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_engine.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_fc.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_fifd.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_impl.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_lcidm.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_method.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_obj.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_port.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_rcidm.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_reactor.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_reactor_wait_ctx.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_record_rx.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_record_shared.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_record_tx.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_record_util.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_rstream.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_rx_depack.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_srt_gen.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_srtm.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_sstream.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_statm.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_stream_map.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_strm_reas.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_thread_assist.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_trace.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_tserver.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_txp.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_txpim.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_types.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_wire.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/quic_wire_pkt.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/quic/uint_set.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/rio/poll_builder.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/rio/rio_notifier.c": [
        "quic",
        "sock",
        "tls1_3",
    ],
    "ssl/ssl_rsa_legacy.c": [
        "deprecated",
    ],
}
