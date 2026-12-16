"""Exact witnesses and section identities for the arbitrary-degree c=5 reductions.

No positive-prefix acceptance is performed. All accepted masks are inherited
from an existing analytic cone; this program checks the new explicit negative
witnesses and the polynomial identities used to derive them.
Python standard library only.
"""

from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement


def clean(p):
    return {i: v for i, v in p.items() if v}


def add(*polys):
    out = Counter()
    for p in polys:
        out.update(p)
    return clean(out)


def mul(p, q):
    out = Counter()
    for i, a in p.items():
        for j, b in q.items():
            out[i + j] += a * b
    return clean(out)


def section(p, L, r=0):
    return {i // L: a for i, a in p.items() if i % L == r}


def state(U, L, k):
    R = {0: 1}
    for _ in range(k):
        R = section(mul(R, U), L)
    return R


def f(d):
    return {0: 1, d: -1, 2 * d: 1}


def coefficient(U, L, n):
    rows = [[] for _ in range(L)]
    for i, a in U.items():
        q, r = divmod(i, L)
        rows[r].append((q, a))

    @lru_cache(None)
    def b(n):
        if n < 0:
            return 0
        if n == 0:
            return 1
        q, r = divmod(n, L)
        return sum(a * b(q - j) for j, a in rows[r] if j <= q)

    return b(n)


def binary_mask(U, L):
    p = mul(U, {i: 1 for i in range(L)})
    assert p[0] == 1 and set(p.values()) == {1}
    assert len(p) == 5 * L


def pair(L, e, ep, rs, a=None):
    if a is None:
        a = L
    r1, r2, r3 = rs
    return add(
        {0: 1, a: 1}, {e: -1, e + a: -1},
        {e + ep: 1, e + ep + a: 1},
        {e - L + r3: 1, e + r2: 1, e + L + r1: 1},
    )


def one_negative(L, e):
    return {0: 1, L: 1, e: -1, 2 * e: 1, 2 * e + L: 1,
            e - 1: 1, e + L - 1: 1}


def cantor(n, L, first=1):
    if n < 0 or n % L**first:
        return False
    n //= L**first
    while n:
        n, d = divmod(n, L)
        if d > 1:
            return False
    return True


def pure_power(n, L):
    while n > 1 and n % L == 0:
        n //= L
    return n == 1


def original_one_negative_witness(L, e):
    if not cantor(e, L):
        return e
    if pure_power(e, L):
        h, t = 0, e
        while t > 1:
            t //= L
            h += 1
        if h == 2:
            return None
        assert h >= 3
        return L**(h - 1) * (e + 2 * L)
    t = L * L
    while (e // t) % L != 1:
        t *= L
    assert t < e
    return e + t


def main():
    counts = Counter()
    low_target = None

    # Unequal central residues in every derived same-residue pair family.
    for L in range(6, 16):
        low_target = mul({0: 1, 1: 1}, f(L))
        for h in range(2, 6):
            e = L**h
            for rs in combinations_with_replacement(range(1, L), 3):
                r1, r2, r3 = rs
                if r1 == r3:
                    continue  # Existing accepted family; no prefix acceptance.
                U = pair(L, e, e, rs)
                m = e + r3 + 1 if r3 > r2 else e + 2 * L + r1
                n = L**(h - 1) * m
                assert coefficient(U, L, n) == -1, (L, h, rs, n)
                counts['unequal-central-residue witnesses'] += 1
            # Include both carry boundary and interior in the symbolic-state
            # regression; the paper proves the general congruence by induction.
            for rs in ((1, 1, 2), (1, L-1, L-1), (L-2, L-1, L-1)):
                U = pair(L, e, e, rs)
                R = state(U, L, h - 1)
                assert {i: v for i, v in R.items() if i < L*L} == low_target
                assert max(R) <= (2*e + L) // (L-1)
                counts['same-residue state congruences'] += 1

    # The only surviving two-distinct-residue architecture is rejected by
    # an exact all-zero state and the analytically prescribed coefficient.
    for L in range(6, 13):
        for h in range(1, 5):
            for r in range(1, L - 1):
                a = L + r
                e = a * L**h
                for ds in combinations_with_replacement(range(r+1, L), 3):
                    U = pair(L, e, e, ds, a)
                    d3 = ds[2]
                    n = L**h * (e + d3 + r)
                    assert coefficient(U, L, n) == -1, (L, h, r, ds, n)
                    counts['distinct-residue witnesses'] += 1
                ds = (r+1, r+1, L-1)
                U = pair(L, e, e, ds, a)
                R = state(U, L, h)
                expected = {0: 1}
                for j in range(h):
                    expected = mul(expected, f(a * L**j))
                assert R == expected
                counts['distinct-residue exact state identities'] += 1

    # Arbitrary-delay exclusion for the one-negative W_e family.
    for L in range(6, 21):
        for e in range(2*L + 1, 3*L*L + 1):
            U = one_negative(L, e)
            n = original_one_negative_witness(L, e)
            if n is not None:
                assert coefficient(U, L, n) == -1, (L, e, n)
                counts['one-negative arbitrary-delay witnesses'] += 1
        for h in range(3, 8):
            e = L**h
            U = one_negative(L, e)
            n = L**(h-1) * (e + 2*L)
            assert coefficient(U, L, n) == -1, (L, h, n)
            counts['one-negative higher-power witnesses'] += 1
            R = state(U, L, h-1)
            target = mul({0: 1, 1: 1}, f(L))
            assert {i: v for i, v in R.items() if i < L*L} == target
            assert max(R) <= (2*e + L) // (L-1)
            counts['one-negative state congruences'] += 1

    # Binary identities at representative architecture boundaries.
    for L in range(6, 16):
        for rs in ((1, 1, L-1), (1, L-1, L-1), (L-1, L-1, L-1)):
            binary_mask(pair(L, L*L, L*L, rs), L)
            counts['binary identities'] += 1
        for r in (1, L-2):
            a = L + r
            binary_mask(pair(L, a*L, a*L, (r+1, r+1, L-1), a), L)
            counts['binary identities'] += 1
        binary_mask(one_negative(L, 2*L+1), L)
        binary_mask(one_negative(L, L*L), L)
        counts['binary identities'] += 2

    for name in sorted(counts):
        print(f'{name}: {counts[name]}')
    print('PASS. Explicit negative witnesses and exact section identities only;')
    print('all-degree conclusions are analytic, and positive cases are inherited.')


if __name__ == '__main__':
    main()
