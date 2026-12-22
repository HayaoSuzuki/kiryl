---
type: Contract
title: Project baseline
description: Rust toolchain, dependency updates, licensing, and publishing boundaries.
status: draft
sources:
- id: cargo
  resource: ../../../Cargo.toml
  revision: ec4b00bad932fa4a4b5ad5f4f2ea7f7b33d58b96
- id: toolchain
  resource: ../../../rust-toolchain.toml
  revision: ec4b00bad932fa4a4b5ad5f4f2ea7f7b33d58b96
- id: license
  resource: ../../../LICENSE
  revision: ec4b00bad932fa4a4b5ad5f4f2ea7f7b33d58b96
- id: scope
  resource: ../../../AGENTS.md
  revision: ec4b00bad932fa4a4b5ad5f4f2ea7f7b33d58b96
- id: crate
  resource: ../../../src/lib.rs
  revision: ec4b00bad932fa4a4b5ad5f4f2ea7f7b33d58b96
- id: updater
  resource: ../../../tools/update-dependencies.sh
  working_tree: untracked
  sha256: 91ba1533972cea35eecdf25b7b1487ab526311d9b26781fea40fd9874dfed2ca
---
# Current baseline

kiryl uses Rust edition 2024 with Rust 1.99.1 pinned for development. Workspace
Clippy settings deny `all` and `pedantic` lints. The root package has publishing
disabled and uses third-party Rust dependencies.[^cargo][^toolchain]

The repository owner selected Elastic-2.0, matching hoimin. Cargo records that
license, and LICENSE contains the license text.[^cargo][^license]

# Dependency updates

Wait three days after publication before selecting new Rust or Python dependency
versions. This gives maintainers time to withdraw problematic releases and keeps
the same cutoff for product, development and experimental dependencies. Use the
[update procedure](../index.md#dependency-updates) for all tracked lockfiles.
The filter applies during resolution. It cannot establish the age of a crate
whose registry entry lacks a publication timestamp.[^updater]

# Implementation boundary

The Rust CLI runs campaigns with a separate Python adapter. Engine selection
remains open. Atheris is a candidate for evaluation. Publishing and deployment are deferred.[^crate][^scope]

# Recheck conditions

Update this baseline when the compiler, license, package layout, engine choice,
dependency update policy, or publishing policy changes. Record decisions about
engine evaluation and execution contracts separately. A successful build alone
does not establish runtime guarantees.[^cargo][^crate]

[^cargo]: [Cargo metadata and lint policy](../../../Cargo.toml).
[^toolchain]: [Pinned Rust toolchain](../../../rust-toolchain.toml).
[^license]: [Elastic License 2.0](../../../LICENSE).
[^scope]: [Project scope](../../../AGENTS.md).
[^crate]: [Library entry point](../../../src/lib.rs).
[^updater]: [Cargo and uv update procedure](../../../tools/update-dependencies.sh).
