# Second edition — validation and paired measurement protocol

## Verified functional evidence

Research head `655c0aa8e91c59f2b7b6df80455e01bf8b974b98`, Actions run [48939794795](https://github.com/bugnarokdev/inside-zed/actions/runs/48939794795). Both baseline job 150521700546 and candidate job 150521700819 finished successfully. Log inspection confirms the respective exact upstream checkout, 5 adversarial + 8 clock/concurrency + 14 structures + 1 permutation + 5 scheduler/runtime tests, 33 passed per revision, no failures or ignores. Both converge to `aCBAb` across six delivery orders. Evidence artifacts 16602615036 (baseline) and 16602191779 (candidate). Historical harness run 48939794767 also succeeded. These are bounded functional checks, not proof of all application behavior.

## Paired microbenchmarks

Run `./tools/paired-benchmarks.sh /path/to/empty/output` on Linux. Build both revisions separately from the same committed harness. Baseline uses its locked dependencies; candidate may resolve its lock from the same starting point. Archive both actual lockfiles, dependency graphs, toolchain and environment. Measure sequentially on the same logical CPU of the same host, with one warmup per revision and eight pairs alternating AB/BA. Record each invocation's order and UTC start, all historical aggregate stdout, and individual timings after each measurement group. Each measured process must emit 12,425 samples; 16 processes yield 198,800 samples.

Analyze paired process-level medians per workload and document size; report baseline/candidate medians and dispersion of eight paired ratios, not pooled operation-level pseudo-replicates. Preserve raw files. Report lockfile and dependency differences; do not attribute any observed difference solely to upstream source. Hosted CI variability and CPU pinning limit external validity; no claim about graphical rendering or total editor latency. A controlled dedicated machine is preferable for publication-quality performance estimates. No new benchmark result is claimed until the workflow succeeds and the evidence is analyzed.
