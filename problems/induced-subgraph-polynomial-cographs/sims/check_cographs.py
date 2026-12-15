#!/usr/bin/env python3
"""Exact induced-subgraph-polynomial census for unlabeled cographs."""
from collections import defaultdict
from functools import lru_cache
from hashlib import sha256
from itertools import combinations_with_replacement, product


def size(t):
    return 1 if t is None else sum(size(c) for c in t[1])


def key(t):
    return (0,) if t is None else (1 if t[0] == "u" else 2,
                                   tuple(key(c) for c in t[1]))


def partitions(n, hi=None):
    if hi is None:
        hi = n
    if n == 0:
        yield ()
    else:
        for x in range(min(n, hi), 0, -1):
            for tail in partitions(n - x, x):
                yield (x,) + tail


@lru_cache(None)
def cographs(n):
    if n == 1:
        return (None,)
    previous = [t for k in range(1, n) for t in cographs(k)]
    result = set()
    for op in ("u", "j"):
        groups = defaultdict(list)
        for t in previous:
            if t is None or t[0] != op:
                groups[size(t)].append(t)
        for group in groups.values():
            group.sort(key=key)
        for part in partitions(n):
            if len(part) < 2:
                continue
            multiplicity = defaultdict(int)
            for s in part:
                multiplicity[s] += 1
            sizes = sorted(multiplicity)
            choices = [list(combinations_with_replacement(
                groups[s], multiplicity[s])) for s in sizes]
            if any(not choice for choice in choices):
                continue
            for blocks in product(*choices):
                children = tuple(sorted(
                    (t for block in blocks for t in block), key=key))
                result.add((op, children))
    return tuple(sorted(result, key=key))


@lru_cache(None)
def complement(t):
    if t is None:
        return None
    op = "j" if t[0] == "u" else "u"
    return (op, tuple(sorted((complement(c) for c in t[1]), key=key)))


def multiply(a, b):
    out = defaultdict(int)
    for (k, e), x in a.items():
        for (l, f), y in b.items():
            out[k + l, e + f] += x * y
    return dict(out)


def complement_poly(a):
    out = defaultdict(int)
    for (k, e), x in a.items():
        out[k, k * (k - 1) // 2 - e] += x
    return dict(out)


@lru_cache(None)
def polynomial(t):
    if t is None:
        return ((0, 0, 1), (1, 0, 1))
    out = {(0, 0): 1}
    for child in t[1]:
        child = child if t[0] == "u" else complement(child)
        p = polynomial(child)
        out = multiply(out, {(k, e): x for k, e, x in p})
    if t[0] == "j":
        out = complement_poly(out)
    return tuple((k, e, x) for (k, e), x in sorted(out.items()))



def polynomial_root(t):
    """Compute one root polynomial without retaining every order-n result."""
    if t is None:
        return ((0, 0, 1), (1, 0, 1))
    out = {(0, 0): 1}
    for child in t[1]:
        child = child if t[0] == "u" else complement(child)
        p = polynomial(child)  # child order is strictly smaller than t
        out = multiply(out, {(k, e): x for k, e, x in p})
    if t[0] == "j":
        out = complement_poly(out)
    return tuple((k, e, x) for (k, e), x in sorted(out.items()))


def census(max_order):
    expected = [1, 2, 4, 10, 24, 66, 180, 522, 1532, 4624, 14136, 43930, 137908]
    total = 0
    for n in range(1, max_order + 1):
        seen = {}
        for t in cographs(n):
            coeffs = polynomial_root(t)
            digest = sha256(repr(coeffs).encode("ascii")).digest()
            old = seen.get(digest)
            if old is not None:
                if polynomial_root(old) == coeffs:
                    raise AssertionError(
                        f"collision at order {n}: {key(old)} vs {key(t)}")
                raise RuntimeError("digest collision; exact coefficients differ")
            seen[digest] = t
        if n <= len(expected) and len(seen) != expected[n - 1]:
            raise AssertionError(f"wrong cotree count at order {n}: {len(seen)}")
        total += len(seen)
        print(f"order={n} cographs={len(seen)} distinct_P={len(seen)}",
              flush=True)
    print(f"PASS: {total} unlabeled cographs; P_G injective through {max_order}")


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-order", type=int, default=13)
    args = parser.parse_args()
    if args.max_order < 1:
        parser.error("--max-order must be positive")
    census(args.max_order)
