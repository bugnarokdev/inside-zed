# Upstream tree audit — 2026-12-12

Compared Git directory tree object IDs returned by GitHub Contents API at baseline `2664a0aa1eae5dabf8f8273c03f88d53061ca7dc` and candidate `53049128656d3c46bf910399794d78b2ae83c10e`.

| Crate | Baseline tree | Candidate tree |
|---|---|---|
| clock | abad38648f569599b2195083dfc3cd2a004f2b77 | abad38648f569599b2195083dfc3cd2a004f2b77 |
| rope | 457b7597f7c8135289b0824976d84dc8c4b6e6a7 | 457b7597f7c8135289b0824976d84dc8c4b6e6a7 |
| scheduler | 27e80f92e8da40d07f09d508abc29f1355f01e9f | 27e80f92e8da40d07f09d508abc29f1355f01e9f |
| text | aa83cd13951244cfb68d7089d8a50a537dc1d646 | 121a111e0b1821e31516f94d6242924f9a549043 |
| sum_tree | 5b1fdb78d94fbda87223cd2a7ba3ebb80b695da0 | 436e29a0edf334787607fc557bd44793cc1fd7c8 |
| gpui | 5c057216cc738c49f2ed2fa0aa04c7e23a526d37 | a52eef9b63460a1cd38ee14b7f04d7e9abce9a58 |

Immediate source directory comparison identifies text/src/text.rs, sum_tree/src/cursor.rs and sum_tree/src/sum_tree.rs as changed. GPUI has 32 changed immediate source entries (files and directories combined). No removed immediate entries in these three source directories.

Reproduce with `git rev-parse "$REV:crates/$CRATE"` in an upstream clone and `git diff --name-status "$BASE" "$CANDIDATE" -- crates/text crates/sum_tree crates/gpui` for deeper inspection.

Identical trees establish identical tracked subtree contents, not identical transitive dependencies, compilation or runtime behavior. Changed trees establish differences, not regressions or performance improvements. No candidate tests or benchmarks executed for this audit.
