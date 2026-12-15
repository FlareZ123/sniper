#!/usr/bin/env python3
"""Exact arithmetic regression for the count reservoir, not a geometry proof.
Synthetic interval data have common relative inner/outer margins. For a target
integer N, c_i/p=d_i sqrt(N/C) with rational d_i,C. Floors are computed by
integer square roots, so no floating-point comparison is used.
"""
from fractions import Fraction as F
from math import isqrt
from random import Random


def floor_sqrt_fraction(x):
    assert x >= 0
    return isqrt(x.numerator // x.denominator)


def ceil_fraction(x):
    return -(-x.numerator // x.denominator)


def four_squares(n):
    """Find one exact four-square representation; finite regression helper."""
    assert n >= 0
    for a in range(isqrt(n), -1, -1):
        r = n - a*a
        for b in range(isqrt(r), -1, -1):
            s = r - b*b
            for c in range(isqrt(s), -1, -1):
                d = isqrt(s - c*c)
                if c*c + d*d == s:
                    assert a*a + b*b + c*c + d*d == n
                    return a, b, c, d
    raise AssertionError('no four-square representation')


def test_instance(rng, parity):
    M = rng.randrange(4, 8)
    t = F(rng.randrange(10, 51), 10)
    t3 = t * F(rng.randrange(7, 14), 10)
    # First 8 small slots = pairs; slot 8 singleton; slot 9 special.
    ds = [t/M] * (M*M) + [F(rng.randrange(10, 51), 10) for _ in range(rng.randrange(0, 5))]
    ws = [2]*len(ds)
    C_even = sum(w*d*d for w, d in zip(ws, ds))
    if parity:
        ws[9] = 3
        ds[9] = t3/M
    C = sum(w*d*d for w, d in zip(ws, ds))
    C_odd = C_even + (3*t3*t3 - 2*t*t)/(M*M)
    # The common band intersects the two relative inner intervals.
    lo = max(C_even, C_odd)*F(19, 20)**2
    hi = min(C_even, C_odd)*F(21, 20)**2
    assert lo < hi
    K = rng.randrange(200_000, 1_000_001)
    p = F(1, K)
    L = ceil_fraction(lo*K*K)
    U = (hi*K*K).numerator // (hi*K*K).denominator
    L += (parity-L)%2
    U -= (U-parity)%2
    assert L <= U
    N = rng.randrange(L, U+1, 2)
    assert N%2 == parity and lo <= N*p*p <= hi
    # c_i = d_i * sqrt(N*p^2/C); exact squares verify inner margin.
    assert F(19,20)**2 <= N*p*p/C <= F(21,20)**2
    ms = [floor_sqrt_fraction(d*d*N/C) for d in ds]
    if parity and ms[9]%2 == 0:
        ms[9] -= 1
    assert all(m > 0 for m in ms)
    for i, (m,d) in enumerate(zip(ms,ds)):
        x2 = d*d*N/C
        assert m*m <= x2 < (m+(2 if ws[i]==3 else 1))**2
    B = sum(w*m*m for w,m in zip(ws,ms))
    R = N-B
    assert R >= 0 and R%2 == 0
    assert R < 4*K*sum(w*d*F(21,20) for w,d in zip(ws,ds))
    residue_adjustment = int(R%4 == 2)
    if residue_adjustment:
        m = ms[8]
        ms[8] -= 1
        R += 4*m-2
    assert R%4 == 0
    assert N - sum(w*m*m for w,m in zip(ws,ms)) == R
    deviations = four_squares(R//4)
    for j,d in enumerate(deviations):
        a,b = 2*j,2*j+1
        assert ms[a] == ms[b] and ms[a] > d
        ms[a] += d
        ms[b] -= d
    assert all(m > 0 for m in ms)
    assert sum(w*m*m for w,m in zip(ws,ms)) == N
    assert all(F(4,5)*d <= m*p <= F(6,5)*d for m,d in zip(ms,ds))
    return N, R, residue_adjustment


def main():
    rng = Random(49157340)
    max_N=max_R=adjusts=0
    for parity in (0,1):
        for _ in range(600):
            N,R,a=test_instance(rng,parity)
            max_N=max(max_N,N);max_R=max(max_R,R);adjusts+=a
    # Include every small deficit and verify the four-square helper itself.
    for r in range(2001):
        assert sum(d*d for d in four_squares(r)) == r
    print(f'PASS: 1200 exact count-band cases (600 each parity), {adjusts} singleton adjustments; max N={max_N}, max corrected deficit={max_R}; 2001 four-square helper cases')


if __name__ == '__main__':
    main()
