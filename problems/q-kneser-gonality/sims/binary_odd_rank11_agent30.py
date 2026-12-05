#!/usr/bin/env python3
"""Exact rank-eleven scalar-shear boundary certificate, standard library only.

The companion .txt encodes three 157-element rational supports, not rounded
weights. Reconstruct the weights by fraction-free elimination, combine the
positive rational covers with a nonnegative Bezout combination to obtain a
dyadic cover, and check every nonzero defect bin directly.
"""
from base64 import b64decode
from fractions import Fraction
from math import gcd, lcm
from pathlib import Path
from zlib import decompress

Q, L, N, A, POLY = 64, 32, 6, 5, 0x43
T_BASIS = (1, 2, 4, 8, 16)


def mul(a, b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        b >>= 1
        a <<= 1
        if a & Q:
            a ^= POLY
    return z


def lin(cols, i):
    v = 0
    for j, c in enumerate(cols):
        if i >> j & 1:
            v ^= c
    return v


SQUARE = [mul(x, x) for x in range(Q)]
assert len(set(SQUARE)) == Q
ROOT = [SQUARE.index(x) for x in range(Q)]
INV = [0] + [next(y for y in range(1, Q) if mul(x, y) == 1)
             for x in range(1, Q)]


def trace(x):
    z = x
    for _ in range(N - 1):
        x = SQUARE[x]
        z ^= x
    assert z in (0, 1)
    return z


T = [lin(T_BASIS, i) for i in range(L)]
assert len(set(T)) == L and set(T) == {x for x in range(Q) if trace(x) == 0}


def quotient(z):
    return sum(trace(mul(t, z)) << i for i, t in enumerate(T_BASIS))


assert set(quotient(z) for z in range(Q)) == set(range(L))
assert [z for z in range(Q) if quotient(z) == 0] == [0, 1]
X_SQ = [T.index(SQUARE[x]) for x in T]
D_SQ = [sum(((T.index(ROOT[t]) & z).bit_count() & 1) << i
            for i, t in enumerate(T_BASIS)) for z in range(L)]
assert all(D_SQ[quotient(z)] == quotient(SQUARE[z]) for z in range(Q))


def orbits():
    seen, ans = set(), []
    for i in range(1, L):
        for k in range(1, L):
            if (i, k) in seen:
                continue
            u, v, o = i, k, []
            for _ in range(N):
                o.append((u, v))
                u, v = X_SQ[u], X_SQ[v]
            assert (u, v) == (i, k)
            seen.update(o)
            ans.append(o)
    assert len(seen) == (L - 1)**2 and len(ans) == 169
    return ans


def profile(row):
    code, c2, c4, c8, c16, e1, e2, e4, e8, e16, length = row
    assert 0 <= code < 1 << (N * A) and length in (1, 2, 3, 6)
    gc = [(code >> (N * i)) & (Q - 1) for i in range(A)]
    cc, ec = (0, c2, c4, c8, c16), (e1, e2, e4, e8, e16)
    assert all(0 <= c < Q for c in cc) and all(0 <= e < L for e in ec)
    assert len({lin(ec, i) for i in range(L)}) == L
    gb = [sum(trace(mul(g, b)) << i for i, g in enumerate(gc)) for b in range(Q)]
    n = [[0] * L for _ in range(L)]
    for i, x in enumerate(T[1:], 1):
        c, e = lin(cc, i), lin(ec, i)
        for b in range(Q):
            z = gb[b] ^ e ^ quotient(mul(mul(b, b ^ c), INV[x]))
            n[i][z] += 1
        assert n[i][0] == 0 and sum(n[i]) == Q
    # Sum direct defect profiles over the specified Frobenius orbit length.
    agg = [[0] * L for _ in range(L)]
    old = n
    for _ in range(length):
        new = [[0] * L for _ in range(L)]
        for i in range(1, L):
            for z in range(1, L):
                agg[i][z] += n[i][z]
                new[X_SQ[i]][D_SQ[z]] = n[i][z]
        n = new
    assert n == old
    # Signed Fourier coefficients of the aggregate (divided by Q).
    signed = [[0] * L for _ in range(L)]
    for i in range(1, L):
        for k in range(1, L):
            s = sum((1 - 2 * ((k & z).bit_count() & 1)) * agg[i][z]
                    for z in range(1, L))
            assert s % Q == 0
            signed[i][k] = s // Q
    return signed, agg


def solve_integer(A, b):
    """Bareiss elimination and rational back-substitution; no solver needed."""
    n = len(b)
    a = [list(row) + [v] for row, v in zip(A, b)]
    previous = 1
    for k in range(n - 1):
        r = next(i for i in range(k, n) if a[i][k])
        a[k], a[r] = a[r], a[k]
        pivot = a[k][k]
        for i in range(k + 1, n):
            t = a[i][k]
            for j in range(k + 1, n + 1):
                q, rem = divmod(pivot * a[i][j] - t * a[k][j], previous)
                assert rem == 0
                a[i][j] = q
            a[i][k] = 0
        previous = pivot
    x = [Fraction(0)] * n
    for i in reversed(range(n)):
        x[i] = (Fraction(a[i][n]) - sum(a[i][j] * x[j] for j in range(i + 1, n))) / a[i][i]
    assert all(sum(u*v for u, v in zip(row, x)) == t for row, t in zip(A, b))
    return x


def xgcd(a, b):
    if b == 0:
        return a, 1, 0
    g, v, w = xgcd(b, a % b)
    return g, w, v - (a // b)*w


def read_data():
    # 157 pivot-row indices followed by three 157-row groups.
    # Each row is an 82-bit little-endian integer: 30-bit G code,
    # four 6-bit C entries, five 5-bit E entries, 3-bit orbit length.
    raw = decompress(b64decode(Path(__file__).with_suffix('.txt').read_text()))
    r, groups = 157, 3
    assert len(raw) == r + groups*r*11
    inds = list(raw[:r])
    assert len(set(inds)) == r and all(i < 169 for i in inds)
    blocks = []
    p = r
    for _ in range(groups):
        rows = []
        for _ in range(r):
            v = int.from_bytes(raw[p:p+11], 'little'); p += 11
            row = []
            for width in (30, 6, 6, 6, 6, 5, 5, 5, 5, 5, 3):
                row.append(v & ((1 << width)-1)); v >>= width
            assert v == 0
            rows.append(tuple(row))
        assert len(set(rows)) == r
        blocks.append(rows)
    return inds, blocks


def main():
    inds, blocks = read_data()
    O = orbits()
    cache = {}
    sols = []
    for j, rows in enumerate(blocks):
        for row in rows:
            if row not in cache:
                S, direct = profile(row)
                signed = [S[o[0][0]][o[0][1]] for o in O]
                assert all(S[i][k] == s for o, s in zip(O, signed) for i, k in o)
                cache[row] = signed, direct
        M = [[cache[row][0][i] for row in rows] for i in range(len(O))]
        x = solve_integer([M[i] for i in inds], [-2]*len(inds))
        assert all(w > 0 for w in x)
        assert all(sum(a*w for a, w in zip(row, x)) == -2 for row in M)
        assert sum(row[-1]*w for row, w in zip(rows, x)) == Q-2
        d = lcm(*(w.denominator for w in x))
        nums = [int(d*w) for w in x]
        assert all(Fraction(v, d) == w for v, w in zip(nums, x))
        sols.append((rows, nums, d))
        print(f'group {j+1}: {len(rows)} positive weights, denominator {d.bit_length()} bits')
    ds = [d for _, _, d in sols]
    g, coeffs = ds[0], [1]
    for d in ds[1:]:
        g, u, v = xgcd(g, d)
        coeffs = [u*c for c in coeffs] + [v]
    assert g > 0 and g & (g-1) == 0
    # Make the Bezout combination nonnegative. Reduce every coefficient
    # after the first modulo d0/gcd(d0,di), shifting mass to the first.
    bound = sum(d*(ds[0]//gcd(ds[0], d)-1) for d in ds[1:])
    den = 1 << (max(g.bit_length()-1, bound.bit_length())+1)
    c = [v*(den//g) for v in coeffs]
    for j in range(1, len(ds)):
        mod = ds[0]//gcd(ds[0], ds[j])
        q, c[j] = divmod(c[j], mod)
        c[0] += q*mod*ds[j]//ds[0]
    assert all(v >= 0 for v in c) and sum(v*d for v, d in zip(c, ds)) == den
    weights = {}
    for (rows, nums, _), v in zip(sols, c):
        for row, a in zip(rows, nums):
            weights[row] = weights.get(row, 0) + v*a
    weights = {row: a for row, a in weights.items() if a}
    div = gcd(den, *weights.values()); den //= div
    weights = {row: a//div for row, a in weights.items()}
    assert all(a > 0 for a in weights.values())
    assert sum(row[-1]*a for row, a in weights.items()) == (Q-2)*den
    # Independent check of the full 31 x 31 defect counts, not merely
    # the pivot subsystem or the Fourier equations used to obtain weights.
    for i in range(1, L):
        for z in range(1, L):
            assert sum(a*cache[row][1][i][z] for row, a in weights.items()) == 2*Q*den
    # Each profile contributes its orbit length in separate seeds.
    # Split into Q-2 unit-mass slope groups, preserving dyadic denominators.
    slope, room, parts = 2, den, 0
    for row, a in weights.items():
        for _ in range(row[-1]):
            rem = a
            while rem:
                assert slope < Q
                t = min(room, rem); rem -= t; room -= t; parts += 1
                if not room:
                    slope += 1; room = den
    assert slope == Q and room == den
    assert Q + 1 + (Q - 2)*Q//2 == Q*L + 1 == 2049
    print(f'PASS: {len(weights)} orbit rows, {(L-1)**2} exact defect bins, '
          f'{parts} slope parts; full-cover denominator divides '
          f'2^{(2*Q*den).bit_length()-1}')


if __name__ == '__main__':
    main()
