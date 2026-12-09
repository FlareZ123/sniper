"""Exact certificate for end-edge covariance in a uniform polygon chain.

Uses Fraction for all finite tests, and SymPy only for the two symbolic identities.
See im-results/polygon-chain-correlation-agent24.md for the analytic proof.
"""
from fractions import Fraction as Q
from math import comb, factorial, prod
from functools import lru_cache
from collections import defaultdict

ONE = {(0, 0, 0): 1}


def mon(a=0, b=0, c=0):
    return {(a, b, c): 1}


def add(*ps):
    out = defaultdict(int)
    for p in ps:
        for x, y in p.items():
            out[x] += y
    return {x: y for x, y in out.items() if y}


def neg(p):
    return {x: -y for x, y in p.items()}


def mul(p, q):
    out = defaultdict(int)
    for (a, b, c), v in p.items():
        for (e, f, g), w in q.items():
            out[a+e, b+f, c+g] += v*w
    return {x: y for x, y in out.items() if y}


@lru_cache(None)
def F(k):
    # (a,b,c) represents t^a (1-t)^(bd+c).
    if k == 0:
        return ONE
    return add(*[mon(j, j+1, 1) for j in range(k-1)], mon(k-1, k, 0))


@lru_cache(None)
def beta(a, b, c, d):
    den = prod(b*d+c+j for j in range(1, a+2))
    return Q(factorial(a), den) if isinstance(d, int) else factorial(a)/den


@lru_cache(None)
def triangle_monomial(a, b, c, e, f, g, d):
    return sum((-1)**j*comb(a, j)*
               (beta(e, f, g, d)-beta(e, f+b, g+c+j+1, d))/(b*d+c+j+1)
               for j in range(a+1))


def integral(p, d):
    return sum(v*beta(*x, d) for x, v in p.items())


def triangle(p, q, d):
    return sum(v*w*triangle_monomial(*x, *y, d)
               for x, v in p.items() for y, w in q.items())


def covariance(k, d):
    I = integral(F(k), d)
    D = beta(k, k, 0, d)
    S = 0
    for i in range(1, k+1):
        m = k-i
        K = add(mon(c=1), mul(mon(a=1), F(m)))
        S += triangle(mul(mul(mon(a=i-1), add(ONE, neg(mon(b=1)))), K),
                      mon(k-i, k, 0), d)
    for i in range(1, k):
        m = k-i
        h = add(ONE, neg(F(m)))
        S += triangle(mul(mon(i, i, 0), h), mon(k-i-1, k-i, 1), d)
        S -= triangle(mul(mon(i, 0, 0), h), mon(k-i-1, k, 1), d)
    return 2*S-2*(1-I)*D-D**2


def marginal(k, d):
    return 1-integral(F(k), d)+beta(k, k, 0, d)


def lower(k, d):
    S = sum(Q(1,j) for j in range(2,k+2))
    T = S-Q(1,2)
    U = T+Q(3,k+2)-1
    X = prod(Q(d*k+j,d*(k+1)+j) for j in range(1,k+2))
    A0 = Q(k+1,(d+1)*k+2)
    A1 = Q(k+1,(d+1)*k+d+2)
    L = 2*((1-X)*S+(A0-X*A1)*(d*U-T))
    M = 2*(1-X)*(S+A0*(d*U-T))
    return L, M


def check():
    import sympy as sp
    d = sp.Symbol('d', positive=True, integer=True)
    c2 = -(3*d+4)**2/(4*(d+1)**2*(d+2)**2*(2*d+3)**2)
    num = 783*d**5+2214*d**4-556*d**3-7304*d**2-7920*d-2592
    c3 = num/(36*(d+1)**2*(d+2)*(2*d+3)**2*(3*d+2)**2*(3*d+4)**2)
    assert sp.cancel(sp.factor(covariance(2,d))-c2) == 0
    assert sp.cancel(sp.factor(covariance(3,d))-c3) == 0
    assert num.subs(d,1) < 0
    assert sp.Poly(num.subs(d,d+2),d).all_coeffs() == [783,10044,48476,105136,89680,8384]
    print('k=2,3 symbolic identities and signs PASS')
    exact = {(4,1):Q(151,1270080), (5,1):Q(84479,768398400),
             (4,2):Q(8056331,129859329600), (4,3):Q(611834143,30023477003520)}
    for (k,d), expected in exact.items():
        c=covariance(k,d)
        assert c==expected and c>0
        print('exact',k,d,c)
    for k in (6,7):
        assert lower(k,1)[0]>Q(37,30)
    assert sum(Q(1,j) for j in range(2,10))-Q(1,2)>Q(37,30)
    S7=sum(Q(1,j) for j in range(2,9))
    assert Q(10,9)*S7-Q(1,8)>Q(3,2)
    assert Q(10,9)*S7>Q(8,5)
    assert 2*(1-Q(4,5)**4)*S7>2
    for k,cut in ((4,16),(5,5),(6,4)):
        assert lower(k,cut)[1]>2
        for d in range(2,cut):
            if (k,d) in exact:continue
            assert lower(k,d)[0]>Q(2*(d+1),d+2)
    p=marginal(3,2);c=covariance(3,2)
    assert p==Q(1823,2520) and c==Q(131,6350400)
    print('ladder',p,p*p+c,c,(p*p+c)/(p*p))
    print('PASS: all finite inequalities used by the analytic all-parameter theorem')

if __name__=='__main__':
    check()
