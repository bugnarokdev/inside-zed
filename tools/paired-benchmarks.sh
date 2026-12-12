#!/usr/bin/env bash
# Linux-only paired benchmark: independent builds, one runner, balanced order.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
git diff --quiet HEAD -- harness tools/setup-zed.sh tools/paired-benchmarks.sh
OUT="${1:-$ROOT/paired-evidence}"
mkdir -p "$OUT"
OUT="$(cd "$OUT" && pwd)"
if [ -n "$(ls -A "$OUT")" ]; then
  echo "ERROR: evidence directory must be empty: $OUT" >&2
  exit 1
fi
BASE=2664a0aa1eae5dabf8f8273c03f88d53061ca7dc
CANDIDATE=53049128656d3c46bf910399794d78b2ae83c10e
WORK="$(mktemp -d)"
trap 'rm -rf -- "$WORK"' EXIT
CPU="$(python3 -c 'import os; print(min(os.sched_getaffinity(0)))')"
{
  echo "research_revision=$(git rev-parse HEAD)"
  echo "baseline=$BASE"
  echo "candidate=$CANDIDATE"
  echo "cpu_affinity=$CPU"
  echo "pairs=8; warmup=1 per revision; order=AB/BA alternating"
  date -u
  uname -a
  lscpu
  free -h
  echo "allowed_cpus=$(taskset -pc $$)"
  echo "RUSTFLAGS=${RUSTFLAGS-}"
  echo "CARGO_ENCODED_RUSTFLAGS=${CARGO_ENCODED_RUSTFLAGS-}"
} > "$OUT/environment.txt"

for label in baseline candidate; do
  rev="$BASE"
  if [ "$label" = candidate ]; then rev="$CANDIDATE"; fi
  dir="$WORK/$label"
  mkdir -p "$dir"
  git archive HEAD harness | tar -x -C "$dir"
  "$ROOT/tools/setup-zed.sh" "$dir/vendor/zed" "$rev"
  test "$(git -C "$dir/vendor/zed" rev-parse HEAD)" = "$rev"
  (
    cd "$dir/harness"
    export CARGO_TARGET_DIR="$dir/target"
    export INSIDE_ZED_UPSTREAM_REVISION="$rev"
    rustc -Vv > "$OUT/$label-toolchain.txt"
    cargo -V >> "$OUT/$label-toolchain.txt"
    if [ "$label" = baseline ]; then
      cargo build --release --locked --bin inside-zed-harness
    else
      cargo build --release --bin inside-zed-harness
    fi
    cp Cargo.lock "$OUT/$label-Cargo.lock"
    cargo tree --locked -e normal > "$OUT/$label-dependencies.txt"
  ) 2>&1 | tee "$OUT/$label-build.txt"
  test -x "$dir/target/release/inside-zed-harness"
done

# Both builds have completed before either warmup or measured run.
# Use the same logical CPU for both binaries; this is a single-CPU microbenchmark.
unset INSIDE_ZED_RAW_SAMPLES
printf 'pair,position,revision,started_utc\n' > "$OUT/order.csv"
for label in baseline candidate; do
  taskset -c "$CPU" "$WORK/$label/target/release/inside-zed-harness" > "$OUT/warmup-$label.txt"
done
for pair in $(seq 1 8); do
  if (( pair % 2 == 1 )); then order=(baseline candidate); else order=(candidate baseline); fi
  position=0
  for label in "${order[@]}"; do
    position=$((position + 1))
    prefix="$OUT/pair-$pair-$label"
    printf '%s,%s,%s,%s\n' "$pair" "$position" "$label" "$(date -u +%FT%TZ)" >> "$OUT/order.csv"
    printf 'metric,document_lines,sample_index,unit,value\n' > "$prefix.csv"
    INSIDE_ZED_RAW_SAMPLES="$prefix.csv" taskset -c "$CPU" "$WORK/$label/target/release/inside-zed-harness" > "$prefix.txt"
    # 5*25 fresh + 3*100 prebuilt + 1000 typing + 10000 lookup + 1000 slices.
    test "$(wc -l < "$prefix.csv")" -eq 12426
  done
done
echo "paired evidence: $OUT"
