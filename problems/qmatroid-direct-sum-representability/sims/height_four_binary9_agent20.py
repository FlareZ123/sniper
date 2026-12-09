#!/usr/bin/env python3
"""Exact scalar-orbit census for a 4+4 product-injective pair over GF(2^9).
Run with ordinary Python 3 (assertions enabled). No external dependencies.
"""
from itertools import combinations
from collections import Counter

M = 9
P = (1 << M) | (1 << 4) | 1
N = (1 << M) - 1
FULL = (1 << N) - 1


def mul(a, b, mod=P):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if mod and a >> M:
            a ^= mod
    return z


def rem(a, b):
    while a.bit_length() >= b.bit_length():
        a ^= b << (a.bit_length() - b.bit_length())
    return a


# A reducible degree-nine polynomial has a monic factor of degree <= 4.
assert all(rem(P, (1 << d) | r) for d in range(1, 5) for r in range(1 << d))
powers = [1]
for _ in range(1, N):
    powers.append(mul(powers[-1], 2))
logs = {v: i for i, v in enumerate(powers)}
assert set(logs) == set(range(1, N + 1)) and mul(powers[-1], 2) == 1


def rref_bases(n, k):
    for piv in combinations(range(n), k):
        free = [(i, j) for i, p in enumerate(piv)
                for j in range(p + 1, n) if j not in piv]
        for a in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for i, (r, j) in enumerate(free):
                if a >> i & 1:
                    rows[r] |= 1 << j
            yield tuple(rows)


def span(rows):
    s = [0]
    for a in rows:
        s += [v ^ a for v in s]
    return s


def rotate_right(x, s):
    return (x >> s) | ((x << (N - s)) & FULL)


def census():
    seen, reps = set(), []
    count = 0
    for base in rref_bases(8, 3):
        rows = (1, *(v << 1 for v in base))
        exps = [logs[x] for x in span(rows) if x]
        assert len(set(exps)) == 15
        mask = sum(1 << a for a in exps)
        count += 1
        if mask in seen:
            continue
        orbit = [rotate_right(mask, x) for x in exps]
        assert len(set(orbit)) == 15 and not seen.intersection(orbit)
        seen.update(orbit)
        ratio = 0
        for t in orbit:
            ratio |= t
        reps.append((ratio ^ 1, rows))  # remove identity
    assert count == len(seen) == 97155
    assert len(reps) == 6477
    return reps


def main():
    reps = census()
    hist = Counter(r.bit_count() + 1 for r, _ in reps)
    assert sorted(hist.items()) == [(127, 84), (151, 135), (163, 504),
        (175, 765), (187, 2208), (199, 2133), (211, 648)]
    assert len({r for r, _ in reps}) == len(reps)
    print('scalar classes', len(reps), 'ratio-size histogram', sorted(hist.items()))
    # Every class has a nonidentity ratio, so equal classes fail immediately.
    checked, least = 0, N
    reps.sort(key=lambda t: (t[0].bit_count(), t[1]))
    for i, (a, ar) in enumerate(reps):
        for b, br in reps[i + 1:]:
            c = a & b
            checked += 1
            assert c, ('counterexample to nonexistence', ar, br)
            least = min(least, c.bit_count())
    assert checked == 20972526 and least == 6
    print('all class pairs fail', checked, 'minimum nonidentity overlap', least)
    # Independent PGL(2,2)-compression: each ratio orbit of a two-space has 6
    # distinct elements. The 85 classes encode exactly the same obstruction.
    classes, orbit_count = {}, 0
    for x in range(2, 512):
        if x in classes:
            continue
        ys = {x, x ^ 1}
        ys |= {powers[-logs[y] % N] for y in list(ys)}
        ys |= {y ^ 1 for y in list(ys)}
        assert len(ys) == 6 and not (ys & classes.keys())
        for y in ys:
            classes[y] = orbit_count
        orbit_count += 1
    assert orbit_count == 85
    compressed = []
    for ratio, rows in reps:
        v = span(rows)[1:]
        mask = 0
        for i, x in enumerate(v):
            for y in v[:i]:
                mask |= 1 << classes[mul(x, powers[-logs[y] % N])]
        assert 6 * mask.bit_count() == ratio.bit_count()
        compressed.append(mask)
    assert len(set(compressed)) == 6477
    assert all(x & y for i, x in enumerate(compressed) for y in compressed[i + 1:])
    print('independent two-space ratio class compression PASS', orbit_count)
    # The upper endpoint for m >= 11: literal, nonmodular polynomial products.
    aa = span((1, 2, 4, 8))[1:]
    bb = span((1, 16, 42, 132))[1:]
    products = [mul(a, b, 0) for a in aa for b in bb]
    assert len(products) == len(set(products)) == 225
    assert max(x.bit_length() - 1 for x in products) == 10
    print('225 distinct polynomial products, maximum degree 10 PASS')


if __name__ == '__main__':
    main()
