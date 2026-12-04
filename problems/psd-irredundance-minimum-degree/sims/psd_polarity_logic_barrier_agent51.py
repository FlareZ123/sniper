"""Exact arithmetic diagnostic for the induced incidence encoding.
The projective-plane rank-three PSD theorem is an independent analytic input;
this script tests the new coordinate construction, not the PSD theorem.
"""
from itertools import combinations
from math import isqrt


def prime_above(n):
    p = max(2, n+1)
    while any(p % k == 0 for k in range(2, isqrt(p)+1)):
        p += 1
    return p


def normalize(x, p):
    s = pow(next(a % p for a in x if a % p), -1, p)
    return tuple(a*s % p for a in x)


def orth(x, y, p):
    return sum(a*b for a,b in zip(x,y)) % p == 0


def run():
    n_cross = n_same = n_self = 0
    for m in range(1, 25):
        b = m**4 + 4*m*m + 1
        p = prime_above(b)
        assert b < p < 2*b
        A = {i: (1,i,i*i) for i in range(1,m+1)}
        B = {(i,j):(i*j,-i-j,1) for i,j in combinations(A,2)}
        P = list(A.values())+list(B.values())
        assert len({normalize(x,p) for x in P})==len(P)
        for x in P:
            assert not orth(x,x,p)
            n_self += 1
        for D in (A,B):
            for x,y in combinations(D.values(),2):
                assert not orth(x,y,p)
                n_same += 1
        for i,x in A.items():
            for e,y in B.items():
                assert orth(x,y,p)==(i in e)
                n_cross += 1
    print('PASS: nonisotropic points', n_self, 'same-side pairs', n_same,
          'cross-incidence pairs', n_cross)
    print('All subgraphs follow by retaining the required edge-side points.')


if __name__ == '__main__':
    run()
