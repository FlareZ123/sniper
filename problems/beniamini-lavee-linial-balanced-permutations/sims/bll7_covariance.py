#!/usr/bin/env python3
"""Exact BLL covariance certificate. Python 3 + SymPy; integers/rationals only.
Run: python bll7_covariance.py > residual.txt
Then run bll7_quotient_planes < residual.txt.
"""
from itertools import permutations, combinations
from math import factorial, comb, gcd, lcm
from functools import reduce
from collections import Counter
import sys
import sympy as sp


def standardize(p):
    return tuple(sum(x > y for y in p) for x in p)


def profiles(k, t):
    ix = {p: i for i, p in enumerate(permutations(range(t)))}
    subs = list(combinations(range(k), t))
    ans = []
    for p in permutations(range(k)):
        row = [0] * factorial(t)
        for sub in subs:
            row[ix[standardize(tuple(p[j] for j in sub))]] += 1
        assert sum(row) == comb(k, t)
        ans.append(row)
    return ans


def increasing(p):
    return sum(a < b for i, a in enumerate(p) for b in p[i+1:])


def score(p):
    t = len(p)
    return (t+1)**2 * increasing(p) + 4*sum((i+1)*v for i,v in enumerate(p))


def covariance_formula():
    # Directly enumerate the expectation difference formula for every t-pattern.
    for k in range(4, 8):
        t = k-2
        X = profiles(k,t)
        A = [increasing(p) for p in permutations(range(k))]
        sums = [sum(x[i]*a for x,a in zip(X,A)) for i in range(factorial(t))]
        scores = [score(p) for p in permutations(range(1,t+1))]
        for u, s in enumerate(scores):
            assert (sums[u]-sums[0])*(t+1)**2*factorial(t) == factorial(k)*comb(k,t)*(s-scores[0])
        print(f'k={k}: all {factorial(t)} covariance differences PASS', file=sys.stderr)


def quotient():
    k,r,t=7,3,4
    X = sp.Matrix([[factorial(t)*a-comb(k,t) for a in row] for row in profiles(k,t)])
    Y = sp.Matrix([[factorial(r)*a-comb(k,r) for a in row[:-1]] for row in profiles(k,r)])
    # Y = X L^T by incidence: each r-subset extends to k-r choose t-r t-subsets.
    D = sp.Matrix(profiles(t,r))[:, :-1]
    L = D.T * sp.Rational(factorial(r), factorial(t)*comb(k-r,t-r))
    assert Y == X*L.T
    G = Y.T*Y
    C = X.T*Y
    assert G.det() != 0 and L*C==G
    R = C*G.inv()
    d = lcm(*(int(a.q) for a in R))
    assert d==4600
    Z = d*(X-Y*R.T)
    assert all(a.is_Integer for a in Z)
    assert max(map(abs,Z))==1701000
    primitive=[]
    for row in Z.tolist():
        v=[int(x) for x in row];g=reduce(gcd,v,0);assert g
        if next(x for x in v if x)<0:g=-g
        primitive.append(tuple(x//g for x in v))
        print(*v)
    assert len(set(primitive))==factorial(k)==5040
    print('5040 distinct nonzero projective residuals; denominator 4600',file=sys.stderr)


if __name__ == '__main__':
    covariance_formula()
    quotient()
