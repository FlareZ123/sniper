#!/usr/bin/env python3
"""Exact rational tables and small-field count-line data. Standard library only."""
from fractions import Fraction
from pathlib import Path
import hashlib
import json

EXPECTED = {
    (1, 3): ['1/3', '1/2', '2/3', '3/2', '2', '3'],
    (1, 4): ['1/2', '2'],
    (2, 3): ['1/3', '1/2', '2/3', '4/3', '3/2', '2', '3', '4'],
    (2, 4): ['1/2', '2'],
    (2, 5): ['2'],
}


def rational_ratios(h, c):
    upper = h+c-1
    candidates = {Fraction(j, x) for j in range(1, upper+1)
                  for x in range(1, c+1)} - {Fraction(1)}
    return sorted(q for q in candidates if sum(
        (q*x).denominator == 1 and 1 <= q*x <= upper
        for x in range(1, c+1)) >= c-2)


def main():
    points = [(0, 0), (1, 0), (2, 0), (0, 1), (1, 1), (2, 1)]
    weights = [1, -2, 1, -1, 2, -1]
    monomials = [(0, 0), (1, 0), (0, 1), (2, 0), (1, 1), (0, 2)]
    for a, b in monomials:
        assert sum(w*x**a*t**b for w, (x, t) in zip(weights, points)) == 0
    assert weights[0] == 1
    tables = []
    for (h, c), expected in EXPECTED.items():
        result = rational_ratios(h, c)
        assert [str(q) for q in result] == expected
        assert c*(h+c-1) <= 30
        tables.append({'h': h, 'c': c, 'ratios': expected})
    finite = []
    for h in (1, 2):
        for p in (7, 11, 13, 17, 19, 23, 29):
            for c in range(1, (p-h)//2+1):
                ratios = [q for q in range(2, p) if sum(
                    1 <= (-q*x) % p <= p-h-c
                    for x in range(1, c+1)) <= 2]
                finite.append({'h': h, 'p': p, 'c': c, 'ratios': ratios})
    report = {'two_pair_gate': {'points': points, 'weights': weights,
                               'monomials': monomials, 'endpoint': 1},
              'rational_tables': tables, 'small_field_cases': finite,
              'source_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
