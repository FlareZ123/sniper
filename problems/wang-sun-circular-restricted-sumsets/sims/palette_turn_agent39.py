#!/usr/bin/env python3
"""Exact regression for the palette-turn subset-sum theorem.

For cyclic v, put A_i={v_{i-1},v_i,v_{i+1}}. Under v_i != v_{i+1}
and v_{i-1} != v_{i+2}, every subset S of ternary positions gives the
legal coloring x_i=v_{i+1} for i in S, x_i=v_{i-1} otherwise. Its sum
is a fixed base plus a subset sum of the nonzero increments
v_{i+1}-v_{i-1}.

The script checks all four local edge patterns (hence every subset
coloring), computes the exact subset-sum family by dynamic programming,
and compares it with the full restricted sumset for small cases. It
exhausts small alphabets and seeded random larger instances. This is a
regression, not the proof; see the companion note.
"""
from itertools import product
import random


def instance(v):
    n = len(v)
    prev = lambda i: v[(i - 1) % n]
    nxt = lambda i: v[(i + 1) % n]
    nxt2 = lambda i: v[(i + 2) % n]
    if any(v[i] == nxt(i) for i in range(n)):
        return None
    if any(prev(i) == nxt2(i) for i in range(n)):
        return None
    lists = [set((prev(i), v[i], nxt(i))) for i in range(n)]
    if any(len(a) not in (2, 3) for a in lists):
        return None
    return lists


def generated_sums(v, lists):
    n = len(v)
    increments = []
    base = sum(v[(i - 1) % n] for i in range(n))
    for i, a in enumerate(lists):
        left = v[(i - 1) % n]
        right = v[(i + 1) % n]
        assert left in a and right in a
        if len(a) == 3:
            increments.append(right - left)
    # Edgewise check of all four membership patterns; this certifies
    # every one of the 2^E subset colorings simultaneously.
    for i in range(n):
        left, middle = v[(i - 1) % n], v[i]
        right, after = v[(i + 1) % n], v[(i + 2) % n]
        assert left != middle
        assert right != middle
        assert right != after
        assert left != after
    sums = {0}
    for d in increments:
        sums |= {s + d for s in sums}
    return {base + s for s in sums}


def full_sumset(lists):
    n = len(lists)
    out = set()
    for colors in product(*[sorted(a) for a in lists]):
        if all(colors[i] != colors[(i + 1) % n] for i in range(n)):
            out.add(sum(colors))
    return out


def check(v, compare_full=False):
    lists = instance(v)
    if lists is None:
        return False
    excess = sum(len(a) - 2 for a in lists)
    sums = generated_sums(v, lists)
    assert len(sums) >= excess + 1, (v, lists, excess, sums)
    if compare_full:
        exact = full_sumset(lists)
        assert sums <= exact
        assert len(exact) >= excess + 1
    return True


def main():
    # A non-common-color, non-common-step, all-ternary 12-cycle beyond E=11.
    long_example = (0, 1, 3, 7, 12, 18, 25, 33, 42, 52, 63, 75)
    assert check(long_example)
    assert sum(len(a) - 2 for a in instance(long_example)) == 12

    exhaustive = 0
    accepted = 0
    for n in (4, 6, 8):
        for q in (3, 4):
            if q ** n > 70000:
                continue
            for v in product(range(q), repeat=n):
                exhaustive += 1
                if check(v, compare_full=(n <= 6)):
                    accepted += 1

    rng = random.Random(390615)
    random_checked = 0
    for n in (8, 10, 12, 16, 20):
        for _ in range(300):
            v = tuple(rng.randrange(12) for _ in range(n))
            if check(v, compare_full=(n <= 10)):
                random_checked += 1

    print(f"exhaustive sequences={exhaustive}; admissible={accepted}")
    print(f"random sequences tested=1500; admissible={random_checked}")
    print("PASS: every admissible instance has at least E+1 distinct legal sums")


if __name__ == "__main__":
    main()
