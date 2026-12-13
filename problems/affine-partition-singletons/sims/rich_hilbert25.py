#!/usr/bin/env python3
"""Exact scalar census for the cap-five rich-pencil Hilbert obstruction.

All projective point and line computations are over F17.  The associated
proof supplies the elliptic embedding coverage and Hilbert plateau lemma.
No external libraries, random search, optimization solver or cutoffs.
"""
from collections import Counter
from itertools import product
from math import comb

P = 17
PG = ([(1, a, b) for a in range(P) for b in range(P)]
      + [(0, 1, a) for a in range(P)] + [(0, 0, 1)])
INC = [sum(1 << j for j, y in enumerate(PG)
           if sum(a*b for a, b in zip(x, y)) % P == 0) for x in PG]
ALL = (1 << len(PG)) - 1


def cubic_models():
    seen = set()
    model_count = 0
    for a, b in product(range(P), repeat=2):
        if (4*a**3 + 27*b*b) % P == 0 or (a, b) in seen:
            continue
        seen.update((a*u**4 % P, b*u**6 % P) for u in range(1, P))
        model_count += 1
        E = [None] + [(x, y) for x, y in product(range(P), repeat=2)
                     if (y*y-x**3-a*x-b) % P == 0]
        if len(E) < 23:
            continue
        # All degree-three embeddings have divisor class 2O+R, R rational.
        for R in E:
            if R is None:
                C = tuple(i for i, (X, Z, W) in enumerate(PG)
                          if (Z*Z*W-X**3-a*X*W*W-b*W**3) % P == 0)
            else:
                x, y = R
                C = tuple(i for i, (X, Z, W) in enumerate(PG)
                          if (Z*Z*(X-x*W)-2*y*Z*W*W-X*X*W
                              -x*X*W*W-(x*x+a)*W**3) % P == 0)
            assert len(C) == len(E)
            yield C
    assert len(seen) == P*P-P
    assert model_count == 36


def cubic_census():
    hist = Counter()
    for C in cubic_models():
        cover = 0
        for i in C:
            cover |= INC[i]
        missing = ALL ^ cover
        nmiss = missing.bit_count()
        maximum = max((mask & missing).bit_count() for mask in INC)
        # If >=23 blocking-set points lie on C, there are <=8 off C.
        assert nmiss > 8*maximum
        hist[len(C), nmiss, maximum] += 1
    expected = {(23, 69, 8): 23, (24, 66, 7): 8, (24, 66, 8): 16,
                (24, 67, 7): 32, (24, 67, 8): 16,
                (25, 65, 7): 25, (26, 64, 7): 26}
    assert hist == expected
    print('cubic embedding histogram:', sorted(hist.items()))
    print('PASS: all', sum(hist.values()), 'large embeddings need >8 external points')


def hvec(n, caps, full_degree):
    """All numerical Hilbert h-vectors satisfying the proved conditions."""
    out = []

    def dfs(seq, left):
        if not left:
            if sum(seq[:full_degree+1]) != comb(full_degree+2, 2):
                return
            h = seq + [0]
            H = 0
            for d, s in enumerate(seq):
                H += s
                if d >= s > 0 and h[d+1] == s:
                    # Plateau forces this many points on a degree-s curve.
                    required = s*(d+1)-comb(s, 2)+n-H
                    if required > caps.get(s, n):
                        return
            out.append(tuple(seq))
            return
        d = len(seq)
        top = d+1 if d == 0 or seq[-1] == d else seq[-1]
        for s in range(1, min(top, left)+1):
            dfs(seq+[s], left-s)

    dfs([], n)
    return out


def H(h, d):
    return sum(h[:d+1])


def hilbert_census():
    caps = {1: 5, 2: 16, 3: 22}
    B = hvec(31, caps, 4)  # rich 31-section through a 5-secant
    X = hvec(26, caps, 3)  # rich section off that secant
    Y = hvec(9, {1: 5}, 1)  # poor section off the secant
    assert (len(B), len(X), len(Y)) == (16, 13, 3)
    assert min(H(h, 8) for h in B) == 30
    xmin = [min(H(h, d) for h in X) for d in (7, 6, 5, 4)]
    ymin = [min(H(h, d) for h in Y) for d in (3, 2, 1, 0)]
    assert xmin == [25, 22, 18, 14]
    assert ymin == [7, 5, 3, 1]
    assert all(H(h, 3) >= 8 for h in Y if H(h, 2) == 6)
    assert 30+sum(xmin)+sum(ymin) == 125
    assert 125+2 > 252//2
    print('Hilbert survivors B,X,Y:', len(B), len(X), len(Y))
    print('rank lower bound 30 +', xmin, '+', ymin, '= 125')
    print('PASS: two nonconic low sections force rank >=127 >126')


def arithmetic():
    assert len(PG) == 307 and all(mask.bit_count() == 18 for mask in INC)
    for m in (17, 18):
        assert 307-18*m+comb(m, 2) > (31-m)*(18-(m+1)//2)
    assert 252*comb(31, 3)+4968*comb(14, 3)-comb(252, 3) == 17*17976
    assert comb(252, 2)-3*17976 == -22302
    assert 39*14 == 91*6 and 140*13 == 91*20
    assert 140+2*39 == 218 and 2*140+39 == 319
    for k in range(1, 10):
        for j in range(16):
            if 10*k+6*j <= 91:
                assert 2*(140*k+39*j) <= 780+554*k
    assert 71*12 > 554
    assert 2*91*22302 > 780*4968
    print('PASS: conic coverage and global density arithmetic')


if __name__ == '__main__':
    arithmetic()
    cubic_census()
    hilbert_census()
