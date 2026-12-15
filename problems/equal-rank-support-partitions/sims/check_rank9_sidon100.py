#!/usr/bin/env python3
"""Independent exact-integer replay of four rank-nine Sidon certificates."""
from fractions import Fraction
from math import comb

CERTS = {
    21: (192, (-15, 132, 14, -12, 1), 1920, 192, [(20, 120)]),
    22: (135168, (-58752, 87848, 19600, -8468, 581), 1806336, 0,
         [(16, 168), (17, 1824), (20, 31512), (21, 15744)]),
    23: (384, (-531, 260, 170, -20, 1), 3456, 0,
         [(20, 120), (21, 480), (22, 1440)]),
    24: (1792, (2200, 3120, 532, -120, 7), 22528, 0,
         [(21, 520), (22, 1720), (23, 9640)]),
}

def c(n, k):
    return comb(n, k) if 0 <= k <= n else 0

def kraw(n, j, w):
    return sum((-1)**i * c(w, i) * c(n-w, j-i) for i in range(j+1))

def moments(N):
    return [511, 512-N, 512*N-N*N, 512*(3*N-2)-N**3,
            512*(N+3*N*(N-1))-N**4]

def check():
    count = 0
    pairs = 0
    for N, (d, coeff, h, p, ks) in CERTS.items():
        assert d > 0 and p >= 0 and all(k >= 0 for j, k in ks)
        for v in range(N-36, 36-N+1, 2):
            w = (N-v)//2
            assert 0 <= w <= N-1
            for e in [0, 1]:
                if e and v > N-18:
                    continue
                rhs = sum(a*v**j for j, a in enumerate(coeff)) + h*e - p*e*v
                rhs -= sum(k*kraw(N-1, j, w) for j, k in ks)
                assert d*e*v*v <= rhs, (N, v, e)
                count += 1
        for M in range(N, 25):
            U = (sum(a*b for a,b in zip(coeff, moments(N))) + h*c(M, 2)
                 + p*Fraction(N*M, 2) + sum(k*c(N-1,j) for j,k in ks))/Fraction(d)
            L = Fraction(N*N*M*(M-10), 20)
            assert L > U, (N, M, U, L)
            print(f"N={N} M={M}: upper={U} lower={L} gap={L-U}")
            pairs += 1
    assert pairs == 10
    print(f"PASS: {count} pointwise inequalities and {pairs} complete size-pair exclusions")

if __name__ == "__main__":
    check()
