#!/usr/bin/env python3
"""Exact diagnostics for A16's height-free finite-difference bootstrap.

This checks identities, finite coefficient bounds, and the degree obstruction,
not the asymptotic geometric theorem or actual tilings. No floating point.
"""
from fractions import Fraction as F
from math import comb, factorial
from random import Random

rng = Random(1602026)


def fd(xs, k):
    for _ in range(k):
        xs = [b-a for a, b in zip(xs, xs[1:])]
    return xs


def maxabs(xs):
    return max(map(abs, xs), default=0)


def prod(xs, ys):
    return [x*y for x,y in zip(xs,ys)]


def check_majorants():
    checks = 0
    # Divide out common factors alpha and b^k before exact summation.
    for k in range(1, 257):
        assert F(4,9) <= F((k+1)**2,(k+2)**2) <= 1
        v = sum((F((k+1)**2, (l+1)**2*(k-l+1)**2) for l in range(1,k)), F(0))
        # Exact shifted convolution after dividing out alpha*b^2*H_k.
        exact = sum((F((k+1)**2*(l+1)*(k-l+1), (l+2)**2*(k-l+2)**2) for l in range(1,k)), F(0))
        assert v <= 8
        assert exact <= 8*(k+1)**2
        checks += 1
    # Explicit noncircular constant choices: C0 bounds coarse geometry,
    # LR = 4 C0^2; CU bounds products using M alpha <= 1.
    for C0 in (1, 2, 4, 17, 64, 512):
        LR = 4*C0*C0
        CG = 8*C0+17
        CU = C0*LR+C0*CG+8*CG*LR
        ca = min(F(1,64*C0), F(1,4096*CU))
        cb = 64*CU
        assert 2*C0*C0 + 16*C0*LR*ca <= LR
        for k in range(1, 257):
            for b in (F(1,2**10*(k+1)), F(1,2**18*(k+1)), F(1,2**80*(k+1))):
                x = b*(k+1)
                ell = (32*x.denominator+x.numerator-1)//x.numerator
                assert 32/x <= ell <= 64/x
                # The exact upper bound / (b(k+1)H_k) after smoothing.
                DQ = 2*CU*(b*b/(cb*cb)+ca*x*x)
                q_gain = F(2,ell)/x + F(ell,2)*DQ/x
                z_gain = CU*(b*b/(cb*cb)+ca*x*x)/x
                assert q_gain <= F(4,9)
                assert z_gain <= F(4,9)
                checks += 1
    return checks


def check_row_identities():
    checks = 0
    for _ in range(250):
        h = rng.randint(2,18)
        N = rng.randint(12,28)
        # Arbitrary synthetic q,z columns; reconstruct widths using exact
        # top recurrence and centered second differences. These are algebraic
        # charts, not claims of realizability or small mass defect.
        z = [F(rng.randint(-400,400)) for _ in range(N)]
        q = [[F(rng.randint(-400,400)) for _ in range(N)] for _ in range(h-1)]
        # Each width list is indexed by i=1,...,N-2.
        U = [None]*h
        U[-1] = [-t for t in fd(z,1)[:-1]]
        for j in range(h-1,0,-1):
            U[j-1] = [a-b for a,b in zip(U[j],fd(q[j-1],2))]
        for k in range(min(9,N-2)):
            assert fd(z,k+1)[:-1] == [-t for t in fd(U[-1],k)]
            for j in range(1,h):
                assert fd(q[j-1],k+2) == [a-b for a,b in zip(fd(U[j],k),fd(U[j-1],k))]
                checks += 1
            for xs in (z,q[0],q[-1]):
                vs = fd(xs,k)
                for ell in (1, min(5,len(vs)-1),len(vs)-1):
                    if ell<=0: continue
                    for i in (0,len(vs)-ell-1):
                        t = sum((ell-1-j)*(vs[i+j+2]-2*vs[i+j+1]+vs[i+j]) for j in range(ell-1))
                        assert vs[i+ell]-vs[i] == ell*(vs[i+1]-vs[i])+t
                        assert abs(vs[i+1]-vs[i]) <= 2*maxabs(vs)/ell + F(ell,2)*maxabs(fd(vs,2))
                        checks += 1
        # Independently test exact shifted product rule for signed sequences.
        for k in range(min(9,N-1)):
            a,b = z,q[0]
            for i, val in enumerate(fd(prod(a,b),k)):
                assert val == sum(comb(k,l)*fd(a,l)[i]*fd(b,k-l)[i+l] for l in range(k+1))
                checks += 1
    return checks


def padd(a,b):
    c = [F(0)]*max(len(a),len(b))
    for i,x in enumerate(a): c[i] += x
    for i,x in enumerate(b): c[i] += x
    while len(c)>1 and c[-1]==0: c.pop()
    return c


def pmul(a,b):
    c = [F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j] += x*y
    while len(c)>1 and c[-1]==0: c.pop()
    return c


def pdelta(a):
    c = [F(0)]*max(1,len(a)-1)
    for k,x in enumerate(a):
        for j in range(k): c[j] += x*comb(k,j)
    while len(c)>1 and c[-1]==0: c.pop()
    return c


def polynomial(d):
    a = [F(rng.randint(-8,8),rng.randint(1,5)) for _ in range(d+1)]
    if a[-1]==0: a[-1] = F(1)
    return a


def check_polynomial_closure():
    checks = 0
    for _ in range(1500):
        h = rng.randint(1,15)
        dz = rng.randint(1,9)
        z = polynomial(dz)
        q = [polynomial(rng.randint(0,9)) for _ in range(h-1)]
        sz = pmul(z,z)
        sq = [F(0)]
        for p in q: sq = padd(sq,pdelta(pmul(p,p)))
        if any(len(p)>1 for p in q):
            d = max(len(p)-1 for p in q)
            lc = 2*d*sum(p[-1]**2 for p in q if len(p)==d+1)
            assert len(sq)-1 == 2*d-1 and sq[-1]==lc and lc>0
        else:
            assert sq==[0]
        cap = padd(sz,sq)
        assert len(cap)-1>=2 and cap[-1]>0
        checks += 1
    return checks


if __name__ == '__main__':
    m = check_majorants()
    d = check_row_identities()
    p = check_polynomial_closure()
    print(f'PASS: {m:,} majorant/constant cases; {d:,} exact recurrence/product/window identities; {p:,} polynomial cap obstructions.')
