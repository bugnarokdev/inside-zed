# Inside Zed — Second Edition

Status: planned investigation; no new experimental results yet.

## Revisions

- Historical: `2664a0aa1eae5dabf8f8273c03f88d53061ca7dc` (33 passing tests reported in the original evidence).
- Candidate: [Zed v1.32.0](https://github.com/zed-industries/zed/releases/tag/v1.32.0), commit [`53049128656d3c46bf910399794d78b2ae83c10e`](https://github.com/zed-industries/zed/commit/53049128656d3c46bf910399794d78b2ae83c10e).

## Protocol

1. Preserve original evidence and rerun baseline in a clean checkout.
2. Inspect candidate workspace, toolchain and crate dependencies before changing the harness pin.
3. Compare text, rope, sum_tree, clock and scheduler implementations; trace GPUI dependencies.
4. Run all historical tests on both revisions; record any API adaptations and semantic differences.
5. Measure both revisions on the same host, recording toolchain, hardware, flags, raw samples and variability. Do not compare historical timings directly with a different host.
6. Investigate display snapshot reuse, multicursor edits and multibuffer responsiveness as separate hypotheses, based on the release notes; do not infer performance gains without measurements.
7. Update English and French source pages, rebuild generated docs, and require green CI before publication.

The original pin remains active until the candidate harness is validated. No new test or benchmark result is claimed here.
