#!/usr/bin/env python3
"""Exhaustive/sampled check of the m=1 phase-functionality characterization.

Run from this directory with:
    python3 phase_m1_diagnostic_agent100.py

This is an implementation diagnostic, not the mathematical proof.  The proof
is the boundary-padding argument in ../im-results/singleton-b-phase-one-ud-agent100.md.
"""
from itertools import combinations, product
import random

from phase_functional_agent26 import input_functional


def sp_ud(words):
    """Sardinas-Patterson UD test for a finite set of nonempty strings."""
    todo = []
    for x, y in combinations(words, 2):
        if x.startswith(y):
            todo.append(x[len(y):])
        if y.startswith(x):
            todo.append(y[len(x):])
    seen = set()
    while todo:
        r = todo.pop()
        if not r:
            return False
        if r in seen:
            continue
        seen.add(r)
        for w in words:
            if r.startswith(w):
                todo.append(r[len(w):])
            if w.startswith(r):
                todo.append(w[len(r):])
    return True


def check(words):
    code = ["b", *words]
    expected = sp_ud(code)
    observed = input_functional(words, 1)
    if expected != observed:
        raise AssertionError(
            f"m=1 phase/SP disagreement: words={words!r}, "
            f"SP={expected}, input_functional={observed}"
        )


def main():
    universe = [
        "".join(bits)
        for length in range(1, 4)
        for bits in product("ab", repeat=length)
        if "a" in bits
    ]
    for mask in range(1 << len(universe)):
        words = [w for i, w in enumerate(universe) if mask & (1 << i)]
        check(words)
    print(f"exhaustive pass: {1 << len(universe)} subsets of {len(universe)} words")

    rng = random.Random(82601209)
    universe = [
        "".join(bits)
        for length in range(1, 10)
        for bits in product("ab", repeat=length)
        if "a" in bits
    ]
    for sample in range(100_000):
        words = rng.sample(universe, rng.randrange(1, 12))
        check(words)
    print("sampled pass: 100000 seeded code sets")


if __name__ == "__main__":
    main()
