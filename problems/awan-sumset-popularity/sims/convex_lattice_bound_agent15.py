#!/usr/bin/env python3
"""Exact finite regression for the convex-position multiplicity bound."""
from collections import Counter

def B(n):
    return (n + 1) * (n + 2) * (n + 3) * (n + 4) // 24

def run(H=300):
    pairs = levels = 0
    for h in range(1, H + 1):
        counts = Counter()
        for a in range(h + 1):
            ba = B(a)
            for b in range(a, h + 1):
                counts[ba + B(b)] += 1
                pairs += 1
        for D, multiplicity in counts.items():
            if multiplicity ** 3 > (48 * h) ** 2:
                raise AssertionError((h, D, multiplicity))
            levels += 1
    print(f"PASS: h<={H}; {pairs} unordered pairs; {levels} represented levels")

if __name__ == "__main__":
    run()
