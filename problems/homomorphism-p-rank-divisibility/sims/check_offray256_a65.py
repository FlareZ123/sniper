#!/usr/bin/env python3
"""Check exact census coverage and the 3d+5 question at EVERY rank d>=6.

For P(X)=a_k X^k+..., a_k!=0, w=v2(a_k), all d>w have
v2(P(2^d))=kd+w.  Ranks 6<=d<=w are evaluated exactly.
"""
import argparse
from collections import Counter
import csv
import hashlib
import json
from pathlib import Path


def valuation(x):
    if not x:
        raise ValueError("valuation of zero")
    x = abs(x)
    return (x & -x).bit_length() - 1


def evaluate(coeff, x):
    result = 0
    for a in reversed(coeff):
        result = result * x + a
    return result


def all_rank_hits(coeff, j=5, min_rank=6):
    k = next(i for i, a in enumerate(coeff) if a)
    w = valuation(coeff[k])
    finite = [
        d for d in range(min_rank, w + 1)
        if valuation(evaluate(coeff, 1 << d)) == 3*d+j
    ]
    lower = max(min_rank, w + 1)
    if k == 3:
        if w == j:
            return finite, lower
    else:
        numerator = j-w
        denominator = k-3
        if numerator % denominator == 0:
            d = numerator // denominator
            if d >= lower:
                finite.append(d)
    return finite, None


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--order", type=int, required=True)
    parser.add_argument("--start", type=int, required=True)
    parser.add_argument("--stop", type=int, required=True)
    parser.add_argument("--stride", type=int, default=1)
    parser.add_argument("files", nargs="+", type=Path)
    args = parser.parse_args()
    n = args.order.bit_length() - 1
    assert 1 << n == args.order
    rows = {}
    for path in args.files:
        with path.open(newline="") as stream:
            for row in csv.reader(stream):
                assert len(row) == n + 2, (path, row)
                idx, *coeff = map(int, row)
                assert idx not in rows, ("duplicate ID", idx)
                assert any(coeff), ("zero polynomial", idx)
                for d in range(1, 5):
                    v = evaluate(coeff, 1 << d)
                    assert 0 < v <= args.order**d, (idx, d, v)
                rows[idx] = coeff
    expected = set(range(args.start, args.stop + 1, args.stride))
    assert set(rows) == expected, {
        "missing": sorted(expected - rows.keys())[:20],
        "extra": sorted(rows.keys() - expected)[:20],
    }
    histogram = Counter()
    types = set()
    hits = []
    sha = hashlib.sha256()
    for idx, coeff in sorted(rows.items()):
        sha.update((",".join(map(str, [idx] + coeff))+"\n").encode())
        types.add(tuple(coeff))
        k = next(i for i, a in enumerate(coeff) if a)
        w = valuation(coeff[k])
        histogram[k, w] += 1
        finite, tail = all_rank_hits(coeff)
        if finite or tail is not None:
            hits.append({"id": idx, "coeff": coeff, "finite": finite,
                         "all_ranks_from": tail})
    result = {
        "order": args.order,
        "start": args.start, "stop": args.stop, "stride": args.stride,
        "groups": len(rows), "distinct_polynomials": len(types),
        "lowest_coefficient_histogram": [
            [k,w,c] for (k,w),c in sorted(histogram.items())
        ],
        "j5_hits": len(hits), "first_hits": hits[:30],
        "max_lowest_coefficient_valuation": max(w for k,w in histogram),
        "canonical_csv_sha256": sha.hexdigest(),
    }
    print(json.dumps(result, sort_keys=True))
    Path("census-summary.json").write_text(json.dumps(result, indent=2)+"\n")
    Path("j5-hits.json").write_text(json.dumps(hits, indent=2)+"\n")


if __name__ == "__main__":
    main()
