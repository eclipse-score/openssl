# @score_openssl: Architectural Rationale

This dedicated Bazel repository handles the download, isolation, and hermetic compilation of the C++ OpenSSL dependency suite. It sits at the bottom of the project's dependency graph, providing a clean, unidirectional cross-language (C++/Rust FFI) build path that decouples Bazel Bzlmod module releases.

---

## 1. The Core Issue: Bzlmod Module Release Coupling

In a centralized Bazel workspace setup, the `@score_crates` repository serves as the single registry for Rust packages and FFI bindings.

Compiling Rust FFI bindings (such as `openssl-sys` inside `@score_crates`) requires linking against compiled C++ OpenSSL binaries. Hosting OpenSSL build logic inside `score_crypto` or `@score_baselibs` introduces circular module-level dependencies:

### Hosting OpenSSL in `score_crypto`:
`score_crypto` depends on `@score_crates` to fetch Rust dependencies (`libc`, `serde`, `parking_lot`). If `@score_crates` also depends on `score_crypto` to resolve C++ OpenSSL targets for `openssl-sys`, a circular module relationship is created:

> **`score_crypto`** &harr; **`@score_crates`**

### Hosting OpenSSL in `@score_baselibs`:
`@score_baselibs` consumes Rust packages from `@score_crates`. Storing OpenSSL in `@score_baselibs` creates a bidirectional module relationship:

> **`@score_baselibs`** &harr; **`@score_crates`**

### The "Chicken-and-Egg" Release Problem:
Circular module loops create a fatal **"chicken-and-egg" release deadlock**:
*   You cannot publish or version `@score_crates` without releasing `score_crypto` first.
*   You cannot publish or version `score_crypto` without releasing `@score_crates` first.

Isolating OpenSSL into its own separate `@score_openssl` module breaks this loop completely. It allows us to tag, version, and release each repository independently, making our release pipeline clean and simple.

---

## 2. Architectural Solution & Dependency Graph

Extracting OpenSSL compilation into a standalone leaf-node module (`@score_openssl`) ensures a unidirectional dependency flow:

```text
 ┌─────────────────────────────────────────────────────────────────────────┐
 │                        USER / CI PIPELINE                               │
 └────────────────────────────────────┬────────────────────────────────────┘
                                      │
                                      ▼
 ┌─────────────────────────────────────────────────────────────────────────┐
 │                        score_crypto Repo                                │
 │               (Main Cryptographic Provider Library)                     │
 └─────────────┬─────────────────────────────────────────┬─────────────────┘
               │                                         │
               ▼ (Depends on Rust crates)                ▼ (Depends on C++ FFI)
 ┌───────────────────────────┐             ┌───────────────────────────┐
 │ @score_crates             │             │ @score_openssl            │
 │ (Central Rust Registry)   │             │ (C++ Build Rules/Patches) │
 │                           │             │                           │
 │ * Central Rust crates     │             │ * Zero external deps!     │
 │ * Pre-patched openssl-sys │             │ * Owns build rules/patch  │
 └─────────────┬─────────────┘             │ * label_flag openssl_impl │
               │                           └─────────────┬─────────────┘
               │                                         ┆ (optional swap via --@score_openssl//:openssl_impl)
               │                                         ▼
               │                           ┌ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ┐
               │                           │ Project-specific OpenSSL  │
               │                           │ (e.g. @openssl//:ssl)     │
               │                           └ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ─ ┘
               │                                         │
               └─────────────────────────────────────────┘
          (@score_crates links down to @score_openssl//:openssl_link,
           which resolves via the openssl_impl label_flag)
```

### Key Architectural Benefits:
*   **Unidirectional Graph**: `@score_openssl` acts as a clean leaf module. Both `score_crypto` and `@score_crates` consume it without creating circular release loops.
*   **Independent Release Lifecycle**: `@score_openssl` can be tagged, versioned, and updated independently of Rust crates or higher-level crypto daemons.
*   **Workspace Cleanliness**: `score_crypto` remains free of C++ OpenSSL target build rules, genrules, and platform patch files.
*   **Project-Specific OpenSSL**: The OpenSSL library can be swapped for a project-specific version via the `label_flag` `@score_openssl//:openssl_impl` (see [Section 4](#4-linking-architecture-dr-002-compliance)), without modifying downstream modules.

---

## 3. Design Alternatives Considered

### Option A: `rules_foreign_cc` Build of the OpenSSL Sources (Discarded)
*   **Approach**: Build OpenSSL from the official release archive with `rules_foreign_cc` (`configure_make`), running OpenSSL's `Configure` and `make` as a single action. This was the original implementation of this repository.
*   **Why Discarded**: The build is not hermetic ([#21](https://github.com/eclipse-score/openssl/issues/21)):
    *   `tags = ["no-sandbox"]` is required, so the action can read undeclared host files and system state.
    *   It relies on unpinned host tools (`make`, Perl, preinstalled `pkg-config` and `m4`). Missing tools or version differences between developer workstations and CI runners cause build failures or divergent outputs.
    *   Bazel's action key only tracks declared inputs, so local and remote caches are not invalidated when an undeclared host tool or environment detail changes.
    *   Making it hermetic would require packaging and pinning a complete host userland (Bash, Perl runtime and modules, Make, coreutils) as Bazel inputs and adapting the foreign build wrappers.
    *   The complete library is built in one large action, which limits per-file incremental builds and remote-cache reuse.

### Option B: BCR OpenSSL on Linux, QNX SDP OpenSSL on QNX (Selected)
*   **Approach**: `@score_openssl` uses the OpenSSL module of the Bazel Central Registry (`third_party/openssl_bcr`) on Linux and links the OpenSSL libraries shipped inside the QNX Software Development Platform (SDP) on QNX (`third_party/openssl_qnx`). The BCR module is built with an adapted toolchain configuration (transition).
*   **Rationale**: Both are maintained outside of this repository, so no OpenSSL build logic has to be owned here. Using the prebuilt QNX SDP OpenSSL is the default pattern on QNX. No feature reduction is applied: the BCR module does not support it correctly (see [third_party/openssl_bcr/README.md](third_party/openssl_bcr/README.md)) and the QNX SDP library is a prebuilt one (see [third_party/openssl_qnx/README.md](third_party/openssl_qnx/README.md)).

### Option C: BCR Only (Experimental)
*   **Approach**: Build OpenSSL from the official release archive on all platforms, including QNX, with plain Bazel `cc_library` rules generated by bazel-openssl-cc, the generator behind the BCR `openssl` module (`third_party/openssl_bcr_patched`). Feature reduction and QNX support currently require patches to the generator.
*   **Rationale**: The prebuilt QNX SDP OpenSSL may be the default pattern on QNX, but building from source allows more flexibility regarding OpenSSL versions. Only reliance on an LTS version is planned, but feature development may require the freedom to develop in advance for QNX as well. The alternative is therefore explored.
*   **Status**: An experimental demonstration, not used by default. It allows exact `OPENSSL_NO_*` feature flag configurations on Linux and QNX. The generator patches are not the goal state: they are an intermediate state, and in particular the QNX patch is still unclear. Ideally the changes are upstreamed so that the unpatched BCR generator suffices. Long term, it shall be selectable as a development alternative via the `openssl_impl` label flag.

## 4. Linking Architecture (DR-002 Compliance)

According to [DR-002](https://eclipse-score.github.io/score/main/design_decisions/architecture/DR-002-arch.html), the default delivery model for libraries across S-CORE is **static linking** to guarantee deterministic binary deployment and safety in automotive targets:

* **`:openssl` (Default)**: Static `cc_library` of the selected OpenSSL (`:openssl_impl`): `libcrypto.a` and `libssl.a` of the BCR module on Linux. The QNX SDP only ships shared libraries, which are linked as they are.
* **`:openssl_shared` (Opt-in)**: Dynamic `cc_shared_library` producing `libopenssl.so` from the selected OpenSSL (`:openssl_impl`). It is meant for `dynamic_deps` (code deduplication) next to a dependency on `:openssl`. For a source-built implementation it contains the OpenSSL code. The QNX SDP implementation is only link flags (`-lssl -lcrypto`), so `libopenssl.so` is nearly empty and keeps `libssl.so.3` / `libcrypto.so.3` as `DT_NEEDED` instead (`-Wl,--no-as-needed`, only for the default SDP implementation). `:openssl` and `:openssl_shared_import` additionally forward the link flags of the implementation (`:openssl_link_flags`), which `cc_shared_library` would otherwise drop. Consumers need no provider specific handling. Link pattern for a library using OpenSSL (see [test_link](test_link/BUILD.bazel)): the library uses `deps = [@score_openssl//:openssl]` and `dynamic_deps = [@score_openssl//:openssl_shared]`; a binary linking it lists the library and `@score_openssl//:openssl_shared` in `dynamic_deps`, because `cc_binary` does not add the dynamic deps of a shared library to its link line.
* **`:openssl_shared_import`**: Adapter for `rules_rust` FFI linking.
* **`:openssl_link` (Public Switchboard)**: Resolves between static and dynamic linking based on the `use_dynamic_openssl` flag:

```bash
# Default: Static linking (honors DR-002)
bazel build //...

# Opt-in: Shared linking (requires alignment across all downstream modules)
bazel build --//:use_dynamic_openssl=True //...
```

* **`:openssl_impl` (Master Override Point)**: Root `label_flag` allowing top-level integrating workspaces (OEMs) to globally replace the OpenSSL compilation target (e.g. pointing to a prebuilt or hardware-certified library). Defaults to the OpenSSL of the QNX SDP on QNX (`//third_party/openssl_qnx:openssl`) and to the BCR module on all other platforms (`//third_party/openssl_bcr:openssl`):

```bash
# Override example (e.g. in root .bazelrc):
build --@score_openssl//:openssl_impl=//third_party/openssl_bcr_patched:openssl
```

* **`//third_party/openssl_bcr:openssl`**: The BCR OpenSSL module with all features and assembly allowed, see [third_party/openssl_bcr/README.md](third_party/openssl_bcr/README.md).
* **`//third_party/openssl_qnx:openssl`**: The OpenSSL of the QNX SDP, see [third_party/openssl_qnx/README.md](third_party/openssl_qnx/README.md).
* **`//third_party/openssl_bcr_patched:openssl`**: Experimental demonstration of a generated, patched build with feature reduction, see [third_party/openssl_bcr_patched/README.md](third_party/openssl_bcr_patched/README.md). It is a development dependency and not available to downstream modules.

## 5. Testing

This repository only builds OpenSSL; all testing is done in the downstream `score_crypto` repository, which consumes `:openssl` directly and `:openssl_link` via `@score_crates`. `:openssl_shared` is only used when `use_dynamic_openssl` is enabled.
