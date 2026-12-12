# Second edition — implementation audit

Compared baseline `2664a0aa1eae5dabf8f8273c03f88d53061ca7dc` with candidate `53049128656d3c46bf910399794d78b2ae83c10e` using full file contents at immutable Git references. This is static analysis, not a runtime measurement.

## SumTree

- `cursor.rs`: five deleted lines, all instrumentation import/attributes.
- `sum_tree.rs`: nine deleted lines and one added line; removes instrumentation and replaces the test logger initialization with env_logger.
- Manifest removes ztracing/tracing and changes test logger dependencies. No algorithmic edit identified in these two Rust source diffs. The instrumentation change could affect timings; it has not been measured.

## Text

The only changed immediate source file is text.rs. Ten deleted lines, no additions. Deletes Transaction::merge_in and Buffer::has_deferred_ops; Buffer::deferred_ops_len remains public at both revisions. The harness called the removed boolean method in adversarial.rs and permutations.rs. Replace those calls with explicit queue length checks (one queued operation before its dependency, zero after it and after all concurrent inserts). Also assert unchanged receiver text before the dependency arrives. No upstream source patch is needed.

## GPUI

The platform.rs diff introduces atlas removal predicates, image classification and texture byte accounting. App.rs introduces a next_tab_group_id based on maximum existing key and sync_tab_group for OS-reported memberships. This is a targeted inspection, not an exhaustive GPUI audit. The existing headless harness does not exercise graphical texture management or system tab groups.

## Validation

Both upstream rust-toolchain.toml files specify Rust 1.100.0. Use a CI matrix with the same test source and separate upstream checkouts, preserving the original default pin. Baseline uses its committed lockfile; candidate permits lock resolution and archives the resulting lockfile. Do not equate lockfile differences with source regressions. Independent hosted CI workers are not valid for direct benchmark comparisons. Run paired benchmarks on a single host after compatibility is demonstrated, recording dependency differences and raw samples.

Fresh CI artifacts are separate from historical committed results. No test outcome is asserted before CI completes.
