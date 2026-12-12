# Historical editorial corrections / 12 December 2026

This revision corrects the interpretation and transcription of the November measurement page, not its raw evidence. The second-edition campaign and the original raw logs under `harness/results/` are unchanged.

- Document growth: 3,588,890 to 3,589,890 bytes (not 3,588,990), as printed in all three historical logs.
- The normalized column is ns/MiB: the Rust source divides by bytes / 1,048,576.
- For fresh-buffer insertion the document grows about 215 times while the median grows 5.0 to 7.6 times within individual historical runs. These finite workloads neither demonstrate constant time nor prove a complexity class.
- Mean chunk size is 127.99636221 bytes, rounded to 128.0 by the harness; maximum 128 bytes is not the size of every chunk.
- The historical lookup aggregate is a wrapping sum of row indices, not a hash of the returned points. It does not validate every row and column.
- Undo interval has a build-dependent initial default and can be overridden.
- Cache effects, allocator activity, splits, tree height and chunk capacity were not independently measured or varied; causal claims have been replaced with explicit limitations.

All corrections are applied to the canonical English pages and corresponding French dictionary, and generated HTML follows the same source extraction as site/build.py. The independent GitHub docs CI remains the authoritative drift check.
