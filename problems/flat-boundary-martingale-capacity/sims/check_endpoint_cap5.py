"""Exact scalar checks for endpoint and thin-profile cap clearance (Agent 5)."""
from fractions import Fraction as F
from math import comb


def moments(u, v, m):
    # H(x)=(u-(u-v)x)^m, expanded in y=1-x with positive coefficients.
    c = [F(comb(m, k))*v**(m-k)*(u-v)**k for k in range(m+1)]
    return sum(c[k]/(k+1) for k in range(m+1)), sum(c[k]/((k+1)*(k+2)) for k in range(m+1))


def run():
    count = 0
    for m in range(1, 41):
        for a in range(2, 21):
            for b in range(1, a):
                u, v = F(a, 20), F(b, 20)
                A, B = u**m, v**m
                i, j = moments(u, v, m)
                U = (1-i)/(2-A-B)
                Q = j/B
                assert 0 < U < 1 and Q > U and Q > F(1, 2)
                assert v**(m-1)/2 <= U <= 1/(2*v**(m-1))
                i0, j0 = moments(F(1), v/u, m)
                beta = (v/u)**m
                assert (1-beta)*j0 > beta*(1-i0)
                assert (2-A*(1+beta))*j0-beta*(1-A*i0) == (1-A)*(2*j0-beta)+A*((1-beta)*j0-beta*(1-i0))
                # Exact integral for W of the affine-cut envelope beyond the chord.
                q = (u-v)/v
                # x is extra tail length in units of L, 0 <= x <= 1/q.
                # Integral (1+x)*(1-q*x)^(m-1) by polynomial expansion.
                w = sum(F(comb(m-1,k))*(-q)**k * (1/q**(k+1)/(k+1)+1/q**(k+2)/(k+2)) for k in range(m))
                assert m*w == 1/q+1/(F(m+1)*q*q)
                count += 1
    print(f'PASS {count} exact positive endpoint pairs; harmonic gap, thin limit bounds, tail envelope')


if __name__ == '__main__':
    run()
