#!/usr/bin/env python3
"""Exact diagnostics for clique coefficients and the K_{2,2} obstruction.
The manuscript, not these finite checks, proves the real all-degree result.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import factorial, prod


def comps(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for t in comps(n - a, k - 1):
            yield (a,) + t


def occ(w, n):
    return tuple(w.count(i) for i in range(n))


def check_cliques():
    coefficients = 0
    for n in range(2, 6):
        h = tuple(F(i - 2, i + 1) for i in range(n))
        a, b = max(F(0), -min(h)), max(F(0), max(h))
        beta = max(F(1, 3), 2 * a * b)
        for N in range(2, 8):
            central, resolvent = Counter(), defaultdict(F)
            # Rank-one expansion with diagonal loops included. Sum trace words
            # and open words separately before applying the closed formula.
            for w in product(range(n), repeat=N):
                k = occ(w, n)
                central[k] += 1
                resolvent[k] += h[w[0]] * h[w[-1]]
            for k in comps(N, n):
                den = prod(factorial(i) for i in k)
                q = sum(x*y for x,y in zip(k,h))**2 - sum(x*y*y for x,y in zip(k,h))
                c = F(factorial(N-1), den)
                r = F(factorial(N-2), den)*q
                assert F(central[k],N) == c
                assert resolvent[k] == r
                assert beta*c+r >= 0
                coefficients += 1
    return coefficients


def check_endpoint_bound():
    checks = 0
    for a,b in product([F(1,7),F(1),F(8),F(31,2)],repeat=2):
        for m,l in product(range(1,41),repeat=2):
            q = m*(m-1)*a*a+l*(l-1)*b*b-2*m*l*a*b
            sos = ((m-1)*a-(l-1)*b)**2+(m-1)*a*a+(l-1)*b*b
            assert q + 2*a*b*(m+l-1) == sos >= 0
            checks += 1
    return checks


def check_k22():
    B = tuple(tuple(int((i<2)!=(j<2)) for j in range(4)) for i in range(4))
    beta=F(1,2)
    # h_i=p_i*alpha/sqrt(2), so endpoint products are p_i*p_j*alpha^2/2.
    p=(-1,-1,3,3)
    alpha=F(1,3)
    central=F(0); noncentral=F(0)
    for w in product(range(4),repeat=4):
        if len(set(w)) != 4:
            continue
        weight=prod(B[i][j] for i,j in zip(w,w[1:]))
        central += F(weight*B[w[-1]][w[0]],4)
        noncentral += weight*p[w[0]]*p[w[-1]]*alpha**2/2
    assert central==2
    assert noncentral==F(-4,3)
    assert beta*central+noncentral==F(-1,3)
    assert beta-3*alpha**2==F(1,6)>0
    return beta*central+noncentral


if __name__ == '__main__':
    print('clique occupation coefficients:',check_cliques())
    print('endpoint identities:',check_endpoint_bound())
    print('K22 full-face origin density:',check_k22())
    print('PASS')
