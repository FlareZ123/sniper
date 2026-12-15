#!/usr/bin/env python3
"""Exact integer-semigroup reductions on saturated Bernstein equality faces.

A word is represented by its integer shifts and a positive integer weight.
Each saturated face forces every word to contain one of its endpoint factors.
For several faces, the Pareto-minimal DNF gives a finite set of endpoint
factor pairs; assigning each word to its first satisfied clause yields an
exact decomposition into lower-degree integer shift-word semigroups.
"""
from itertools import product, combinations
import random


def mul(a, b):
    out = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def add(a, b):
    out = [0] * max(len(a), len(b))
    for i, x in enumerate(a):
        out[i] += x
    for i, x in enumerate(b):
        out[i] += x
    return trim(out)


def trim(a):
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a


def word(shifts):
    out = [1]
    for shift in shifts:
        out = mul(out, [shift, 1])
    return out


def weighted_sum(terms):
    out = [0]
    for shifts, weight in terms:
        assert weight > 0 and all(isinstance(s, int) and s >= 0 for s in shifts)
        out = add(out, [weight * x for x in word(shifts)])
    return out


def clauses(n, faces):
    candidates = set()
    for choices in product((0, 1), repeat=len(faces)):
        a = max((faces[i][0] for i, side in enumerate(choices) if side == 0), default=0)
        b = max((faces[i][1] for i, side in enumerate(choices) if side == 1), default=0)
        if a + b <= n:
            candidates.add((a, b))
    return sorted(p for p in candidates if not any(
        q != p and q[0] <= p[0] and q[1] <= p[1] for q in candidates
    ))


def word_satisfies(n, cap, faces, shifts):
    cap_count = sum(shift == cap for shift in shifts)
    zero_count = sum(shift == 0 for shift in shifts)
    return all(cap_count >= a or zero_count >= b for a, b in faces)


def decompose(n, cap, faces, terms):
    pareto = clauses(n, faces)
    buckets = {pair: [] for pair in pareto}
    for shifts, weight in terms:
        assert len(shifts) == n and all(0 <= s <= cap for s in shifts)
        assert word_satisfies(n, cap, faces, shifts)
        for a, b in pareto:
            if shifts.count(cap) >= a and shifts.count(0) >= b:
                removed_cap = 0
                residual = []
                for shift in shifts:
                    if shift == cap and removed_cap < a:
                        removed_cap += 1
                    else:
                        residual.append(shift)
                removed_zero = 0
                residual2 = []
                for shift in residual:
                    if shift == 0 and removed_zero < b:
                        removed_zero += 1
                    else:
                        residual2.append(shift)
                assert removed_cap == a and removed_zero == b
                buckets[(a, b)].append((tuple(residual2), weight))
                break
        else:
            raise AssertionError((n, cap, faces, pareto, shifts))
    return buckets


def factor(a, b, cap):
    out = [1]
    for _ in range(a):
        out = mul(out, [cap, 1])
    for _ in range(b):
        out = mul(out, [0, 1])
    return out


def check(n, cap, faces, terms):
    pareto = clauses(n, faces)
    buckets = decompose(n, cap, faces, terms)
    rebuilt = [0]
    for (a, b), residual_terms in buckets.items():
        assert a + b <= n
        assert all(len(shifts) == n - a - b for shifts, _ in residual_terms)
        residual_poly = weighted_sum(residual_terms) if residual_terms else [0]
        rebuilt = add(rebuilt, mul(factor(a, b, cap), residual_poly))
    assert rebuilt == weighted_sum(terms), (
        n, cap, faces, pareto, terms, rebuilt, weighted_sum(terms)
    )
    assert sum(len(v) for v in buckets.values()) == len(terms)
    for (a, b), residual_terms in buckets.items():
        assert all(a >= x or b >= y for x, y in faces)
        assert all(
            all(0 <= shift <= cap for shift in shifts)
            and len(shifts) == n - a - b
            for shifts, _ in residual_terms
        )


def main():
    rng = random.Random(594815)
    cases = 0
    for cap in range(1, 4):
        for n in range(1, 6):
            words = list(product(range(cap + 1), repeat=n))
            for k in range(n + 1):
                for r in range(n - k + 1):
                    if k + r == 0:
                        continue
                    faces = ((n - k + 1, n - r + 1),)
                    valid = [w for w in words if word_satisfies(n, cap, faces, w)]
                    if not valid:
                        continue
                    for _ in range(min(20, len(valid))):
                        selected = [
                            valid[rng.randrange(len(valid))]
                            for _ in range(rng.randrange(1, 5))
                        ]
                        terms = [(w, rng.randrange(1, 8)) for w in selected]
                        check(n, cap, faces, terms)
                        cases += 1

    for n in range(2, 9):
        possible_faces = [
            (a, b) for a in range(1, n + 1)
            for b in range(1, n + 1) if a + b > n
        ]
        for _ in range(500):
            chosen = tuple(rng.sample(
                possible_faces,
                rng.randrange(1, min(5, len(possible_faces)) + 1)
            ))
            cap = rng.randrange(1, 4)
            words = list(product(range(cap + 1), repeat=n))
            valid = [w for w in words if word_satisfies(n, cap, chosen, w)]
            if not valid:
                continue
            terms = [
                (valid[rng.randrange(len(valid))], rng.randrange(1, 10))
                for _ in range(rng.randrange(1, 8))
            ]
            check(n, cap, chosen, terms)
            cases += 1

    print(f"integer endpoint-face semigroup reduction: PASS ({cases} exact weighted decompositions)")
    print("Each saturated word is assigned once to a Pareto-minimal endpoint clause;")
    print("factor removal preserves integer shifts and positive integer multiplicities.")


if __name__ == "__main__":
    main()
