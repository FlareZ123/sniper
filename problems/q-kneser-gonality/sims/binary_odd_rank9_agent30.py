#!/usr/bin/env python3
"""Exact rank-nine boundary fractional-spread certificate; standard library only.

Reads binary_odd_rank9_agent30.txt beside this script. The proof of the
shear incidence counts is in ../im-results/binary-odd-rank9-agent30.md.
No solver or exhaustive search is needed for verification.
"""
from pathlib import Path
from collections import Counter

Q, L, A, POLY = 32, 16, 4, 0x25
T_BASIS = (2, 4, 9, 16)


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
    r = 0
    for j, a in enumerate(cols):
        if i >> j & 1:
            r ^= a
    return r


SQUARE = [mul(x, x) for x in range(Q)]
assert len(set(SQUARE)) == Q
ROOT = [SQUARE.index(x) for x in range(Q)]
INV = [0] + [next(y for y in range(1, Q) if mul(x, y) == 1)
             for x in range(1, Q)]


def trace(x):
    z = x
    for _ in range(4):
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


def profile(row):
    code, c2, c4, c8, e1, e2, e4, e8 = row
    assert 0 <= code < 1 << (5 * A)
    gc = [(code >> (5 * i)) & (Q - 1) for i in range(A)]
    cc, ec = (0, c2, c4, c8), (e1, e2, e4, e8)
    assert all(0 <= c < Q for c in cc)
    assert all(0 <= e < L for e in ec)
    assert len({lin(ec, i) for i in range(L)}) == L
    gb = [sum(trace(mul(g, b)) << i for i, g in enumerate(gc))
          for b in range(Q)]
    n = [[0] * L for _ in range(L)]
    for i, x in enumerate(T[1:], 1):
        c, e = lin(cc, i), lin(ec, i)
        for b in range(Q):
            z = gb[b] ^ e ^ quotient(mul(mul(b, b ^ c), INV[x]))
            n[i][z] += 1
        assert n[i][0] == 0 and sum(n[i]) == Q
    return n


def main():
    data = Path(__file__).with_suffix('.txt').read_text().splitlines()
    den = int(data[0]); assert den > 0 and den & (den - 1) == 0
    rows = [tuple(map(int, line.split())) for line in data[1:] if line.strip()]
    assert all(len(row) == 9 and row[-1] > 0 for row in rows)
    assert sum(row[-1] for row in rows) == 6 * den
    tally = [[0] * L for _ in range(L)]
    for row in rows:
        n = profile(row[:8]); w = row[-1]
        for _ in range(5):
            for i in range(1, L):
                for z in range(1, L):
                    tally[i][z] += w * n[i][z]
            new = [[0] * L for _ in range(L)]
            for i in range(1, L):
                for z in range(1, L):
                    new[X_SQ[i]][D_SQ[z]] = n[i][z]
            n = new
        assert n == profile(row[:8])
    assert all(tally[i][z] == 2 * Q * den for i in range(1, L)
               for z in range(1, L))
    # Each row represents five normalized seeds. Greedily split their
    # integer numerators between slopes lambda=2,...,31 with mass den each.
    slope = 2; room = den; assigned = Counter(); parts = 0
    for row in rows:
        for _ in range(5):
            w = row[-1]
            while w:
                assert slope < Q
                a = min(w, room); w -= a; room -= a
                assigned[slope] += a; parts += 1
                if room == 0:
                    slope += 1; room = den
    assert slope == Q and assigned == {s: den for s in range(2, Q)}
    # For each slope, the Q^2 shear occurrences have weight numerator /
    # (2Q*den); every nonzero point in its x=0 fiber occurs 2Q times.
    # For x!=0 the occurrence count is the defect tally checked above.
    assert Q + 1 + (Q - 2) * Q // 2 == Q * L + 1 == 513
    print(f'PASS: {len(rows)} five-seed rows, 225 exact nonzero defect bins, '
          f'{parts} slope parts; full-cover denominator divides '
          f'2^{(2 * Q * den).bit_length() - 1}')


if __name__ == '__main__':
    main()
