#!/usr/bin/env python3
"""Exact diagnostics for Smith-profile and affine-flat threshold theorems.
No external dependency; modular elimination suffices since the index is a 2-power.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb
from random import Random


def colex(d):
    out = []
    a = 0
    while len(out) < d:
        a += 1
        if a.bit_count() >= 2:
            out.append(a)
    return out


def subsets(a):
    b = a
    while True:
        yield b
        if not b:
            return
        b = (b - 1) & a


def profile(n, cols):
    """Exponents of Smith invariant factors of the residual lattice."""
    mod = 1 << (n + 1)
    mask = mod - 1
    a = [[(x & s).bit_count() // 2 for s in cols] for x in range(1 << n)]
    out = []
    for i in range(len(cols)):
        best = n + 1
        pivot = None
        for j in range(i, len(a)):
            for k in range(i, len(cols)):
                x = a[j][k]
                if x:
                    v = (x & -x).bit_length() - 1
                    if v < best:
                        best, pivot = v, (j, k)
                        if v == 0:
                            break
            if best == 0:
                break
        assert pivot is not None, (n, cols, i)
        j, k = pivot
        a[i], a[j] = a[j], a[i]
        if k != i:
            for row in a:
                row[i], row[k] = row[k], row[i]
        # Scale the row by the inverse of its odd part, preserving the 2-adic span.
        z = pow(a[i][i] >> best, -1, mod)
        a[i][i:] = [(x * z) & mask for x in a[i][i:]]
        assert a[i][i] == 1 << best
        # All entries in the remaining submatrix are divisible by 2**best.
        # Row clearing first, column clearing of the pivot row then leaves the
        # trailing submatrix unchanged because its pivot-column entries are zero.
        for j in range(i + 1, len(a)):
            z = a[j][i] >> best
            if z:
                a[j][i:] = [(x - z*y) & mask for x, y in zip(a[j][i:], a[i][i:])]
            assert a[j][i] == 0
        out.append(best)
    assert out == sorted(out)
    return out


def systematic(points):
    """Find affine basis and express every point in its coordinates."""
    o = min(points)
    coords = {0: 0}
    for x in sorted(points):
        v = x ^ o
        if v not in coords:
            bit = len(coords)
            coords.update({y ^ v: u | bit for y, u in list(coords.items())})
    n = len(coords).bit_length() - 1
    a = {coords[x ^ o] for x in points}
    assert {0, *(1 << i for i in range(n))} <= a
    return n, sorted(x for x in a if x.bit_count() >= 2), o, coords


@lru_cache(None)
def shadow(m, k):
    """Exact KK (k-1)-shadow of the first m k-sets."""
    s = 0
    while m:
        t = k
        while comb(t + 1, k) <= m:
            t += 1
        m -= comb(t, k)
        s += comb(t, k - 1)
        k -= 1
    return s


@lru_cache(None)
def max_next(m, k):
    lo, hi = 0, m*m + 1
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if shadow(mid, k+1) <= m:
            lo = mid
        else:
            hi = mid
    return lo


@lru_cache(None)
def opt(left, prev, k):
    if left == 0:
        return 0
    return max((opt(left-i, i, k+1) + (k-2)*i
                for i in range(1, min(left, max_next(prev, k-1))+1)),
               default=-10**9)


def main():
    cases = 0
    for d in range(1, 151):
        exact = max(opt(d-m, m, 3) for m in range(1, d+1))
        assert exact == sum(x.bit_count()-2 for x in colex(d)), d
        cases += 1
    print('KK f-vector optimization:', cases)
    # Check the colex-mask shadow and maximum-subset facts directly.
    checked = 0
    for r in range(2, 9):
        rs = [a for a in range(1 << 8) if a.bit_count() == r]
        seen_low = set()
        for R in rs:
            seen_low.update(b for b in subsets(R) if 2 <= b.bit_count() <= r)
            assert seen_low == {b for b in range(R+1) if 2 <= b.bit_count() <= r}
            checked += 1
        for a in range(1 << 8):
            if a.bit_count() > r:
                # The actual property needed: any r-mask <= a is <= the largest
                # r-subset of a. (The largest r-mask <= a is itself a subset.)
                assert max(b for b in subsets(a) if b.bit_count() == r) == max(x for x in rs if x <= a)
                checked += 1
    print('Colex shadow / maximum-subset checks:', checked)
    rng = Random(27061210)
    checks = 0
    for n in range(3, 8):
        universe = [a for a in range(1 << n) if a.bit_count() >= 2]
        for _ in range(40):
            d = rng.randrange(1, min(len(universe), 35)+1)
            a = rng.sample(universe, d)
            expected = sorted(x.bit_count()-2 for x in colex(d))
            assert all(x <= y for x, y in zip(profile(n, a), expected))
            assert profile(n, colex(d)) == expected
            checks += 1
    print('Seeded arbitrary profiles + equality checks:', checks)
    for t in range(3, 7):
        w = 1 << (t-2)
        # B=F2^(t-2) x (punctured U union punctured V).
        b0 = [1, 2, 3, 4, 8, 12]
        assert all(a ^ b ^ c ^ d for a,b,c,d in combinations(b0,4))
        B = {u | (v << (t-2)) for u in range(w) for v in b0}
        n, cols, o, coords = systematic(B)
        assert n == t+2 and len(cols) == 3*(1 << (t-1))-t-3
        f = profile(n, cols)
        assert f[-1] == t-2
        # The signed flat difference gives a full-order quotient functional.
        weights = {coords[x ^ o]: (1 if (x >> (t-2)) in (1,2,3) else -1) for x in B}
        for x in range(1 << n):
            assert sum(weights[s]*((x & s).bit_count()//2) for s in cols) % w == 0
        # Both minimal-threshold shapes attain the whole maximum profile.
        d = (1 << t)-t-1
        expected = sorted(x.bit_count()-2 for x in colex(d))
        odd = [a for a in range(1 << (t+1)) if a.bit_count() >= 3 and a.bit_count()%2]
        assert len(odd) == d and profile(t+1, odd) == expected
        print('t=%d: nonflat threshold d=%d, profile %s; flat d=%d' % (t,len(cols),dict(Counter(f)),d))


if __name__ == '__main__':
    main()
