# Second edition — paired benchmark results (12 December 2026)

## Evidence
- Research head: `ba3e4f92890d76e0a97dffeb05526f2544aa9cc6`; tested PR merge commit: `ae0d50135a2b6e49711703d00619216c4f3f46fb` (parent includes research head).
- Upstream baseline: `2664a0aa1eae5dabf8f8273c03f88d53061ca7dc`; candidate: `53049128656d3c46bf910399794d78b2ae83c10e`.
- [Benchmark run 48940374780](https://github.com/bugnarokdev/inside-zed/actions/runs/48940374780), job 150523612794; artifact 16602705885 (paired-benchmarks-1.zip), 989472 bytes.
- ZIP SHA-256: `5bf1e06f61eb2e56ebd7139415ee5ef6da57b212df5a94b096460c59c1383951` (matches GitHub digest); expiry 2027-03-12 06:13 UTC.
- Intel Xeon 6975P-C, Ubuntu Linux x86_64 KVM guest, CPU affinity 0, rustc/cargo 1.100.0, empty RUSTFLAGS and CARGO_ENCODED_RUSTFLAGS.
- 8 AB/BA pairs, 16 measured invocations, 12,425 samples each, 198,800 total, 11 metric/size combinations.

The downloaded archive was inspected programmatically: sample counts and consecutive indices were checked for every metric and process, and all values were finite and nonnegative. The raw artifact expires; preserve a local copy. The committed paired-median CSV retains the process-level summaries, not the individual raw samples.

## Results

| Metric | Lines | Unit | Baseline | Candidate | Paired median % | Min % | Max % |
|---|---:|---|---:|---:|---:|---:|---:|
| fresh_insert | 1000 | us | 9.3285 | 9.2805 | -0.57 | -3.26 | 4.20 |
| fresh_insert | 10000 | us | 16.5505 | 16.7080 | 0.64 | -3.11 | 3.01 |
| fresh_insert | 50000 | us | 23.5875 | 23.5195 | -0.40 | -2.61 | 4.36 |
| fresh_insert | 100000 | us | 24.9595 | 25.0230 | 1.43 | -4.10 | 4.30 |
| fresh_insert | 200000 | us | 33.1810 | 32.8075 | -8.96 | -29.09 | 17.34 |
| prebuilt_insert | 1000 | us | 15.1740 | 15.2230 | 0.15 | -29.84 | 3.50 |
| prebuilt_insert | 50000 | us | 17.2085 | 17.0727 | 0.18 | -2.51 | 10.34 |
| prebuilt_insert | 200000 | us | 18.5322 | 18.6295 | 0.73 | -1.87 | 1.76 |
| append_typing | 100000 | us | 14.6750 | 14.6540 | -0.25 | -0.90 | 1.39 |
| offset_to_point | 100000 | ns | 154.5000 | 154.0000 | -0.95 | -8.88 | 5.23 |
| rope_slice_512b | 100000 | ns | 1356.2500 | 1375.7500 | 1.61 | -4.39 | 8.15 |

Baseline and candidate columns are medians of eight process medians. Paired percentage = 100 × (candidate median / baseline median − 1) within each pair, then median across eight pairs. Negative indicates lower latency. Conventional medians average the two middle observations for even sample counts; the historical Rust stdout used the upper middle observation, so values can differ slightly.

Ten of eleven configurations show absolute median paired variation below 2%. The 200,000-line fresh-buffer insertion shows −8.96%, but ranges from −29.09% to +17.34% across pairs. Every configuration has paired results on both sides of zero. These observations support broadly similar latency on these tested workloads; they establish neither statistical equivalence nor a general performance improvement.

All 16 outputs agree on lookup checksum 499857184, rope chunks 28,039, maximum chunk length 128 bytes, document growth 3,588,890 → 3,589,890 bytes, and undo grouping (one step at 300ms, two at 0ns, restored text hello).

## Limitations

The normal dependency graph changes (SumTree tracing removed, gpui_util gains rustc-hash); the lockfile package identity set loses ryu 1.0.23 and serde_json_lenient 0.2.4, with no new package identities. Thus no isolated causal attribution to instrumentation or one source change is supported. Single virtualized hosted runner, short workload, eight process pairs, potential shared-host noise and no independent host replication. These are headless text-engine microbenchmarks, not measurements of GPUI, editor rendering, input latency, memory use or remote collaboration. No equivalence threshold or significance test was preregistered. The count 198,800 is individual timings, not independent experimental replicates.

Reproduce the aggregation with the paired-median CSV or the raw artifact and the analysis script. Historical evidence remains unchanged.
