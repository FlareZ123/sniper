#!/usr/bin/env python3
"""Finite obstruction check for weighted four-clique graphs, f=Z+1, Z=3.

Only necessary conditions are used: forcing-chain visits, chronological
clique order, and the one-extra-edge matching implication theorem.
No graph realizability or sampling assumption is made.
"""
from collections import defaultdict
from itertools import permutations, product


def count(xs, r):
    return tuple(xs.count(i) for i in range(r))


def endpoint_patterns(cs, z):
    r = len(cs)
    opts = {c: [a for a in product(range(3), repeat=z)
                if sum(a) == c and a.count(2) <= 1] for c in set(cs)}
    out = set()
    for order in permutations(range(r)):
        for cols in product(*(opts[cs[i]] for i in order)):
            if any(not any(col[k] for col in cols) for k in range(z)):
                continue
            ends = []
            for k in range(z):
                path = [i for i, col in zip(order, cols)
                        for _ in range(col[k])]
                ends.append((path[0], path[-1], len(path) == 1))
            out.add(tuple(sorted(ends)))
    return out


def pair_compatible(s, t, common, valid):
    r = len(s)
    A = tuple(i for i in range(r) for _ in range(s[i] - common[i]))
    B = tuple(i for i in range(r) for _ in range(t[i] - common[i]))
    U = [i for i in range(r) for _ in range(common[i])]
    k = len(A)
    assert len(B) == k
    for b in set(permutations(B)):
        bad = []
        for mask in range(1 << k):
            chosen = U + [b[j] if mask >> j & 1 else A[j]
                          for j in range(k)]
            if count(chosen, r) not in valid:
                bad.append(mask)
        if not bad:
            return True
        # All forbidden masks must violate the *same* single implication
        # i in I => j in I. A loop forbids nothing and is covered above.
        if any(all(m >> i & 1 and not (m >> j & 1) for m in bad)
               for i in range(k) for j in range(k) if i != j):
            return True
    return False


def close(cs, z):
    r = len(cs)
    patterns = endpoint_patterns(cs, z)
    starts = defaultdict(set)
    for p in patterns:
        s = count([a for a, b, q in p], r)
        t = count([b for a, b, q in p], r)
        common = count([a for a, b, q in p if q], r)
        starts[s].add((t, common))
    valid = set(starts)
    levels = [len(valid)]
    while True:
        new = {s for s in valid if any(t in valid and pair_compatible(
            s, t, common, valid) for t, common in starts[s])}
        if new == valid:
            return len(patterns), levels, valid
        valid = new
        levels.append(len(valid))


def main():
    z = 3
    cases = [cs for cs in product(range(1, z + 2), repeat=4)
             if tuple(sorted(cs)) == cs and sum(cs) > 3 * (z + 1)
             and cs[0] + cs[1] <= z + 3]
    expected = {(1, 4, 4, 4): (18, [6, 0]),
                (2, 3, 4, 4): (54, [13, 10, 0]),
                (3, 3, 3, 4): (102, [13, 3, 0]),
                (2, 4, 4, 4): (30, [9, 0]),
                (3, 3, 4, 4): (44, [10, 2, 0])}
    assert set(cases) == set(expected)
    for cs in cases:
        n, levels, valid = close(cs, z)
        print(cs, n, levels)
        assert (n, levels) == expected[cs] and not valid
    print('PASS: all five violating clique-size patterns eliminated')


if __name__ == '__main__':
    main()
