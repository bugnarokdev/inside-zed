#!/usr/bin/env python3
"""Aggregate the raw paired benchmark ZIP; Python standard library only."""
import argparse
import collections
import csv
import hashlib
import math
import statistics
import zipfile

EXPECTED = {("fresh_insert", n, "us"): 25 for n in (1000, 10000, 50000, 100000, 200000)}
EXPECTED.update({("prebuilt_insert", n, "us"): 100 for n in (1000, 50000, 200000)})
EXPECTED.update({("append_typing", 100000, "us"): 1000,
                 ("offset_to_point", 100000, "ns"): 10000,
                 ("rope_slice_512b", 100000, "ns"): 1000})

def require(condition, message):
    if not condition:
        raise ValueError(message)

def analyze(path):
    medians = {}
    total = 0
    with zipfile.ZipFile(path) as archive:
        for pair in range(1, 9):
            for label in ("baseline", "candidate"):
                filename = f"pair-{pair}-{label}.csv"
                groups = collections.defaultdict(list)
                for row in csv.DictReader(archive.read(filename).decode().splitlines()):
                    key = (row["metric"], int(row["document_lines"]), row["unit"])
                    value = float(row["value"])
                    require(math.isfinite(value) and value >= 0, filename + ": invalid value")
                    require(int(row["sample_index"]) == len(groups[key]), filename + ": invalid index")
                    groups[key].append(value)
                require({k: len(v) for k, v in groups.items()} == EXPECTED, filename + ": unexpected counts")
                total += sum(map(len, groups.values()))
                medians[pair, label] = {k: statistics.median(v) for k, v in groups.items()}
    require(total == 198800, "unexpected total")
    return medians, total

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive")
    parser.add_argument("--medians", help="optional output CSV")
    args = parser.parse_args()
    with open(args.archive, "rb") as source:
        print("SHA256:", hashlib.sha256(source.read()).hexdigest())
    data, total = analyze(args.archive)
    print("Samples:", total)
    print("metric,lines,unit,baseline,candidate,paired_delta_pct,min_pct,max_pct")
    for key in EXPECTED:
        a = [data[i, "baseline"][key] for i in range(1, 9)]
        b = [data[i, "candidate"][key] for i in range(1, 9)]
        require(all(v > 0 for v in a), "zero baseline median")
        changes = [100 * (y / x - 1) for x, y in zip(a, b)]
        print(*key, f"{statistics.median(a):.4f}", f"{statistics.median(b):.4f}",
              f"{statistics.median(changes):.2f}", f"{min(changes):.2f}",
              f"{max(changes):.2f}", sep=",")
    if args.medians:
        with open(args.medians, "w", newline="") as out:
            writer = csv.writer(out, lineterminator="\n")
            writer.writerow(["metric", "document_lines", "unit", "pair", "baseline_median", "candidate_median"])
            for key in EXPECTED:
                for i in range(1, 9):
                    writer.writerow([*key, i, f'{data[i, "baseline"][key]:.9g}', f'{data[i, "candidate"][key]:.9g}'])

if __name__ == "__main__":
    main()
