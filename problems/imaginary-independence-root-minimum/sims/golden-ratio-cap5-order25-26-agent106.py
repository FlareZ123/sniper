#!/usr/bin/env python3
"""Exact extension of the m=5 defect-profile certificates to orders 25 and 26.

Run from any directory.  The original exact shape/pivot data are imported from
the neighbouring golden-ratio-hall-five-agent12.py module.  This file adds
support-gap checks at N=25,26 and an exact shortest-path test for the
unbounded slack semigroup.
"""
from functools import reduce
from heapq import heappop, heappush
from math import gcd
from pathlib import Path
import runpy

NS = runpy.run_path(str(Path(__file__).with_name("golden-ratio-hall-five-agent12.py")))
SHAPES = NS["shapes"](5)
ENC = NS["ENC"]
PIV = NS["PIV"]
BUDGET = NS["budget"]
MUL = NS["mul"]
POWER = NS["power"]
DOT = NS["dot"]
P = NS["P"]
H = NS["H"]

def decode_directions():
    out = []
    for item in ENC.split(";"):
        multiplicity, encoded = item.split(":")
        vector = None if encoded == "-" else tuple(int(x) for x in encoded.split(","))
        out.extend([vector] * int(multiplicity))
    return out

DIRECTIONS = decode_directions()

def support_gap(r, n, direction):
    """Return the exact rational support gap lhs-rhs for the m=5 profile."""
    t = n - r
    columns = [
        (tau, MUL(POWER(P, a-r), independence))
        for alpha, tau, independence in SHAPES
        for a in range(r-alpha)
    ]
    lhs = DOT(direction, H)
    rhs = sum(
        max(DOT(direction, vector) for tau, vector in columns if tau <= j)
        for j in range(t)
    )
    return lhs-rhs

def slack_attainable(target, weights):
    """Exact unbounded coin membership via shortest paths modulo min(weight)."""
    if target < 0:
        return False
    if target == 0:
        return True
    values = sorted(set(int(x) for x in weights if x > 0))
    if not values:
        return False
    common = reduce(gcd, values + [target])
    target //= common
    values = [x // common for x in values]
    modulus = min(values)
    infinity = 10**100
    distance = [infinity] * modulus
    distance[0] = 0
    heap = [(0, 0)]
    while heap:
        value, residue = heappop(heap)
        if value != distance[residue]:
            continue
        if value > target:
            return False
        for coin in values:
            next_residue = (residue + coin) % modulus
            next_value = value + coin
            if next_value < distance[next_residue]:
                distance[next_residue] = next_value
                heappush(heap, (next_value, next_residue))
    return distance[target % modulus] <= target

def classify(n):
    excluded = []
    unresolved = []
    evidence = []
    for r in range(1, n):
        direction = DIRECTIONS[r-1] if r <= len(DIRECTIONS) else None
        if n == 26 and r == 25:
            direction = (0, 1, 0, 0)
        if direction is not None:
            gap = support_gap(r, n, direction)
            if gap > 0:
                excluded.append(r)
                evidence.append((r, "support", gap))
                continue
        if r in PIV:
            result = BUDGET(r, n, SHAPES, PIV[r], m=5)
            if result is None:
                excluded.append(r)
                evidence.append((r, "negative-budget", None))
                continue
            target, weights = result
            if not slack_attainable(target, weights):
                excluded.append(r)
                evidence.append((r, "unattainable-slack", target))
                continue
            unresolved.append(r)
            evidence.append((r, "attainable-slack", target))
        else:
            unresolved.append(r)
            evidence.append((r, "no-certificate", None))
    return excluded, unresolved, evidence

def main():
    if len(SHAPES) != 41:
        raise RuntimeError(f"expected 41 m=5 shapes, found {len(SHAPES)}")
    if len(DIRECTIONS) != 24:
        raise RuntimeError(f"expected 24 encoded support directions, found {len(DIRECTIONS)}")
    expected = {
        25: (list(range(1, 12)) + [14] + list(range(18, 25)),
             [12, 13, 15, 16, 17]),
        26: (list(range(1, 11)) + list(range(19, 26)),
             list(range(11, 19))),
    }
    print(f"m=5 defect shapes: {len(SHAPES)}")
    for n in (25, 26):
        excluded, unresolved, evidence = classify(n)
        print(f"N={n}: excluded r<N = {excluded}")
        print(f"N={n}: not excluded by this filter = {unresolved}")
        for r, method, value in evidence:
            if method == "support":
                print(f"  r={r}: exact support gap {value}")
            elif method == "unattainable-slack":
                print(f"  r={r}: exact slack budget {value} is unattainable")
            elif method == "negative-budget":
                print(f"  r={r}: negative dual slack budget")
            elif method == "attainable-slack":
                print(f"  r={r}: slack budget {value} is attainable")
        if (excluded, unresolved) != expected[n]:
            raise AssertionError(f"N={n} classification changed: {excluded}, {unresolved}")
        print(f"N={n}: r=N is trivially excluded (empty exterior).")
    print("All checks use exact Fraction/integer arithmetic.")

if __name__ == "__main__":
    main()
