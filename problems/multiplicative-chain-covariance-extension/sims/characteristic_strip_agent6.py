#!/usr/bin/env python3
"""Exact reduced certificates for the weighted characteristic-strip theorem.

Uses only the Python standard library. The sine-shaped integer weights
are generated deterministically by decimal Taylor arithmetic; the proof
checks their exact integer overlaps, so no approximation claim about
these weights is needed.
"""
from collections import defaultdict
from decimal import Decimal, localcontext, ROUND_HALF_EVEN
from fractions import Fraction as F
import argparse

CASES = (
    (20, 100, F(437, 1000), F(256377138853, 50000000000)),
    (200, 1000, F(21651, 50000), F(12987357073, 2500000000)),
    (400, 2000, F(216507, 500000), F(103916798483, 20000000000)),
    (800, 6000, F(43301281, 100000000), F(259803671607, 50000000000)),
)

def weight(n):
    with localcontext() as ctx:
        ctx.prec = 65
        pi = Decimal("3.1415926535897932384626433832795028841971693993751058209749445923")
        h = []
        for j in range(1, n+1):
            x = pi * min(j, n+1-j) / (n+1)
            term = total = x
            for k in range(1, 31):
                term *= -x*x / ((2*k)*(2*k+1))
                total += term
            h.append(int((total*10**9).to_integral_value(rounding=ROUND_HALF_EVEN)))
    assert all(v > 0 for v in h)
    return h

def overlap(h, d):
    return F(sum(a*b for a,b in zip(h,h[d:])),sum(a*a for a in h))

def exact_norm_bound(w, R):
    """Check R^2 I - B^T B positive definite by exact rational LDL.

    B has row i, column i+2 coefficient 2, i-1 coefficient 4,
    i-4 coefficient -1. B^T B splits into three residue classes
    modulo 3, each pentadiagonal. Schur complements preserve this band.
    """
    assert R > 0
    gram = defaultdict(int)
    for i in range(w):
        row = [(i+d,c) for d,c in ((2,2),(-1,4),(-4,-1)) if 0 <= i+d < w]
        for j,c in row:
            for k,d in row:
                if j >= k:
                    gram[j,k] += c*d
    count = 0
    for residue in range(3):
        ii = list(range(residue,w,3))
        A = [{k:F((R.numerator**2 if i==k else 0)-R.denominator**2*gram[j,ii[k]])
              for k in range(max(0,i-2),i+1)} for i,j in enumerate(ii)]
        for i in range(len(ii)):
            p = A[i][i]
            assert p > 0, (w,residue,i,"nonpositive LDL pivot")
            count += 1
            for j in range(i+1,min(i+3,len(ii))):
                for k in range(i+1,j+1):
                    A[j][k] -= A[j][i]*A[k][i]/p
    assert count == w
    return count

def certify(w,q,t,R):
    assert q >= 2 and w >= 4
    assert 0 < t <= F(1,2) and 16*t*t > 3
    h,k = weight(q),weight(w)
    U=overlap(h,1)*overlap(k,2)
    V=overlap(k,1)
    pairing=2*t*(2*U+4*V)
    assert pairing > R, ("pairing",w,q)
    pivots=exact_norm_bound(w,R)
    # Literal integer labels: r=a, s=2a-k plus one common shift
    # to make all exponents nonnegative. Distinct (a,k) give distinct
    # labels by valuations at primes 2 and 3. The displacements below
    # are precisely ratios 4,6,9 and advance total rank by 1.
    for da,dk,num in ((1,2,4),(0,-1,6),(-1,-4,9)):
        dr,ds=da,2*da-dk
        assert F(4)**dr*F(6)**ds == num and dr+ds == 1
    gap=pairing-R
    gap9=(gap*10**9).numerator//(gap*10**9).denominator
    print(f"PASS width={w} length={q} indices={w*q} tau={t} R={R} "
          f"positive_pivots={pivots} pairing_minus_R>{gap9}/10^9")
    return gap

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--case", type=int, choices=range(1,len(CASES)+1))
    args=parser.parse_args()
    for i,case in enumerate(CASES,1):
        if args.case is None or args.case == i:
            certify(*case)
if __name__ == "__main__":
    main()
