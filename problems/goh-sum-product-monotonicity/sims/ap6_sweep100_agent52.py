#!/usr/bin/env python3
"""Exact CRT-minimum sweep for six-term APs under a declared table-size cap."""
import argparse
import csv
from math import gcd, lcm, prod
from ap6_exact_min52 import exact_minimum, prime_powers, profile


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", required=True)
    parser.add_argument("--limit", type=int, default=100)
    parser.add_argument("--max-table", type=int, default=1_000_000)
    parser.add_argument("--total-table", type=int, default=5_000_000)
    args = parser.parse_args()
    rows = []
    histogram = {}
    for a in range(1, args.limit + 1):
        for d in range(1, args.limit + 1):
            if gcd(a, d) != 1:
                continue
            A, base, terms = profile(a, d, 6)
            period = lcm(*A)
            q = prime_powers(period)
            sizes = [prod(gcd(den, qi) for qi in q) for den in terms]
            if max(sizes, default=0) > args.max_table or sum(sizes) > args.total_table:
                continue
            minimum, witness_h, checked_period, _, _ = exact_minimum(a, d, 6)
            assert checked_period == period
            rows.append((a, d, period, minimum, witness_h,
                         max(sizes, default=0), sum(sizes)))
            histogram[minimum] = histogram.get(minimum, 0) + 1
    rows.sort()
    with open(args.output, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["a", "d", "period", "minimum_delta", "argmin_h",
                         "max_factor_table", "total_factor_tables"])
        writer.writerows(rows)
    minimum = min(r[3] for r in rows)
    print({"pairs": len(rows), "histogram": sorted(histogram.items()),
           "minimum": minimum,
           "argmin_pairs": [(r[0], r[1], r[4]) for r in rows if r[3] == minimum]})


if __name__ == "__main__":
    main()
