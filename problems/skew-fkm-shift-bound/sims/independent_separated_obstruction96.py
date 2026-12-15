#!/usr/bin/env python3
"""Independent exact reconstruction of Agent84's separated/diagonal example."""
from fractions import Fraction
from math import factorial, prod

PROFILE = (1, 1, 0, 1, 1)
Q = 4
P = sum(PROFILE)
NFACT = P + Q + 1
CERT = [
    (11,(0,0,0,0,0,0,0,1)), (1,(0,0,0,0,0,0,0,3)),
    (5,(0,0,0,0,0,0,0,4)), (183,(0,0,0,0,0,0,1,4)),
    (3,(0,0,0,0,0,0,2,2)), (2,(0,0,0,0,0,0,3,3)),
    (2,(0,0,0,0,0,0,4,4)), (3390,(0,0,0,0,0,1,1,2)),
    (1,(0,0,0,0,0,1,2,3)), (982,(0,0,0,0,0,1,3,4)),
    (1,(0,0,0,0,0,2,2,2)), (281,(0,0,0,0,0,4,4,4)),
    (7,(0,0,0,0,1,1,1,3)), (36,(0,0,0,0,1,1,2,2)),
    (1,(0,0,0,0,2,3,4,4)), (138,(0,0,0,0,4,4,4,4)),
    (1,(0,0,0,1,1,1,3,4)), (1,(0,0,0,1,1,2,2,2)),
    (1,(0,0,0,1,1,3,3,3)), (1,(0,0,0,1,3,3,3,3)),
    (1,(0,0,0,3,3,3,4,4)), (26,(0,0,0,3,4,4,4,4)),
    (1,(0,0,1,1,1,2,2,3)), (1,(0,0,2,2,3,3,3,3)),
    (10,(0,0,2,3,3,3,4,4)), (1,(0,1,1,1,1,1,2,3)),
    (1,(0,1,1,1,2,2,2,3)), (1,(0,1,1,2,2,2,2,4)),
    (1,(0,2,2,2,2,3,3,3)), (1,(0,2,3,3,3,3,3,3)),
    (1,(1,1,2,2,2,2,2,2)), (2,(1,1,2,2,2,2,4,4)),
]

def mul(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c

def addto(a, b):
    if len(a) < len(b):
        a.extend([0] * (len(b)-len(a)))
    for i, x in enumerate(b):
        a[i] += x

def groups(mask):
    out, m, k = [], 0, 0
    for i, x in enumerate(PROFILE):
        m += x
        k += 1
        if i == Q or (mask >> i) & 1:
            out.append((m, k))
            m = k = 0
    return out

def rising(m):
    p = [1]
    for j in range(1, m+1):
        p = mul(p, [j, 1])
    return p

def main():
    # Literal 16-cut reconstruction of Q(x,y).
    qmat = [[0] * (Q+1) for _ in range(P+1)]
    for mask in range(1 << Q):
        gs = groups(mask)
        weight = factorial(NFACT) // prod(factorial(m+k) for m,k in gs)
        ux, vy = [1], [1]
        for m,k in gs:
            ux = mul(ux, rising(m))
            for j in range(1, k):
                vy = mul(vy, [j, -1])
        vy = [0] * mask.bit_count() + vy
        for i,a in enumerate(ux):
            for j,b in enumerate(vy):
                qmat[i][j] += weight*a*b

    # Direct z^4 coefficient after y=z/(1-z); no triangular basis solver.
    g4 = [0] * (P+1)
    for mask in range(1 << Q):
        gs = groups(mask)
        weight = factorial(NFACT) // prod(factorial(m+k) for m,k in gs)
        ux = [1]
        for m,k in gs:
            ux = mul(ux, rising(m))
        scalar = (-1)**(Q-mask.bit_count()) * prod(factorial(k) for m,k in gs)
        addto(g4, [scalar*weight*a for a in ux])
    assert g4 == [72, 312, 24, -1320, -1104], g4
    assert g4[-1] < 0

    diagonal = [0] * (P+Q+1)
    for i,row in enumerate(qmat):
        for j,a in enumerate(row):
            diagonal[i+j] += a
    expected = [576,4608,19412,50400,86079,97272,70278,29160,5095]
    assert diagonal == expected, diagonal

    cert = [0] * (P+Q+1)
    for multiplicity, shifts in CERT:
        assert multiplicity > 0 and len(shifts) == P+Q
        assert all(0 <= s <= 4 for s in shifts)
        term = [multiplicity]
        for s in shifts:
            term = mul(term, [s,1])
        addto(cert, term)
    assert cert == diagonal, (cert, diagonal)
    assert sum(m for m,_ in CERT) == diagonal[-1] == 5095

    # Recompute the parity-load sum for the eight odd coarsenings.
    allcuts = (1 << Q)-1
    fine = groups(allcuts)
    mden = factorial(NFACT) // prod(factorial(m+k) for m,k in fine)
    hden = prod(factorial(k-1) for m,k in fine)
    loads = []
    for mask in range(1 << Q):
        if (allcuts ^ mask).bit_count() % 2 == 0:
            continue
        gs = groups(mask)
        mc = factorial(NFACT) // prod(factorial(m+k) for m,k in gs)
        b = prod(factorial(m) for m,k in gs) // prod(factorial(m) for m,k in fine)
        offset, d = 0, 1
        for i in range(Q):
            offset += 1
            if (mask >> i) & 1:
                offset = 0
            else:
                d *= offset + 1
        loads.append(Fraction(mc*b*d, mden*hden))
    assert sum(loads, Fraction(0)) == Fraction(128,35)
    print("PASS independent 16-cut reconstruction")
    print("G4 coefficients:", g4)
    print("diagonal coefficients:", diagonal)
    print("certificate terms:", len(CERT), "multiplicity:", sum(m for m,_ in CERT))
    print("odd-cut load sum:", sum(loads, Fraction(0)))

if __name__ == "__main__":
    main()

# This file is independently maintained; all assertions use exact integer arithmetic.
