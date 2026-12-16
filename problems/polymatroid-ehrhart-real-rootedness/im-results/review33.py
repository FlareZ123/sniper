#!/usr/bin/env python3
"""Independent exact computation of the rank-two independence Ehrhart numerator.

Uses class-total inclusion-exclusion and finite differences, separately from
an even-subset count. Integer comparisons only; no numerical root finder.
"""
from math import comb
from hashlib import sha256


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def counts(a, b, c):
    sizes = (a, b, c)
    n = sum(sizes)
    # F_s(u) counts weak compositions of u into s coordinates.
    F = {}
    for s in set(sizes) | {n - s + 1 for s in sizes} | {n + 1}:
        row = [1]
        for u in range(1, 2*n+1):
            v, r = divmod(row[-1] * (u+s-1), u)
            assert r == 0
            row.append(v)
        F[s] = row
    # The slack coordinate is part of the complementary group.
    # Violating two class caps is impossible when total mass is 2t.
    E = [F[n+1][2*t] - sum(
        sum(F[s][u]*F[n-s+1][2*t-u] for u in range(t+1, 2*t+1))
        for s in sizes) for t in range(n+1)]
    assert all(x > 0 for x in E)
    # Multiply series by (1-z)^(n+1), exactly through the maximum
    # possible Ehrhart numerator degree n.
    row = [(-1)**k*comb(n+1,k) for k in range(n+1)]
    return [sum(row[k]*E[j-k] for k in range(j+1)) for j in range(n+1)], E


def subsets(a, b, c):
    n = a+b+c
    R = []
    B = [[comb(s,k) for k in range(s+1)] for s in (a,b,c)]
    for j in range(n+1):
        val = 0
        for eps in (0,1):
            for k in range(min(a,j-eps)+1):
                for ell in range(max(0,j-k,2*j-k-eps-c),min(b,j-eps)+1):
                    m = 2*j-k-eps-ell
                    val += B[0][k]*B[1][ell]*B[2][m]
        R.append(val)
    return R


def laguerre(h, p, q):
    # Evaluate the integer-scaled reversed polynomial with direct powers.
    d = max(i for i, x in enumerate(h) if x)
    A = []
    for s in range(3):
        total = 0
        for k in range(s, d+1):
            f = 1
            for u in range(s):
                f *= k-u
            total += h[d-k]*f*pow(p,k-s)*pow(q,d-k)
        A.append(total)
    return A, A[0]*A[2]-A[1]**2


def main():
    for a in range(1,6):
        for b in range(1,6):
            for c in range(1,6):
                h, E = counts(a,b,c)
                assert h == subsets(a,b,c), (a,b,c)
    h, E = counts(3,561,600)
    assert h == subsets(3,561,600)
    assert h[0] == 1 and h[1] == 340083
    d = max(i for i,x in enumerate(h) if x)
    assert d == 564 and all(x >= 0 for x in h)
    A, diff = laguerre(h,-481,318096)
    assert all(x > 0 for x in A) and diff > 0
    print('125 small triples and full witness agree, coefficient vector SHA256',sha256(','.join(map(str,h)).encode()).hexdigest())
    print('degree',d,'h0',h[0],'h1',h[1],'hd',h[d])
    print('A0,A1,A2 bits', [x.bit_length() for x in A])
    print('A0*A2-A1^2 positive, bits',diff.bit_length())
    print('difference SHA256',sha256(str(diff).encode()).hexdigest())

if __name__ == '__main__':
    import sys
    sys.set_int_max_str_digits(100000)
    main()
