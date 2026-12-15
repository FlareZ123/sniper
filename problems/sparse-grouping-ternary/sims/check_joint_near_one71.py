#!/usr/bin/env python3
"""Finite diagnostics for the joint near-one theorem (not its proof)."""
from fractions import Fraction as F
from math import ceil, floor, log, log1p, sqrt
from random import Random

def terminal_geometry():
    cases = 0
    for m in range(2, 13):
        for k in range(1, m):
            N = m*k
            full = []
            for i in range(k):
                W = (i*m, (i+1)*m)
                cells = [j for j in range(m) if W[0] <= j*k and (j+1)*k <= W[1]]
                if 4*k <= m:
                    assert len(cells)*k >= F(m, 2)
                full.append(cells)
            if 4*k > m:
                for j in range(m):
                    start = min(j*k, N-m)
                    assert 0 <= start <= j*k <= (j+1)*k <= start+m <= N
            for mask in range(1 << m):
                if 4*k <= m:
                    marked = sum(1 for cells in full if 4*sum(k for j in cells if mask >> j & 1) >= m)
                    assert marked*m <= 4*mask.bit_count()*k
                cases += 1
    return cases

def adaptive_geometry():
    cases = 0
    for m in range(2, 50):
        for n in range(m*m, m*m+300):
            k, r = divmod(n, m)
            children = [(j*k,(j+1)*k) for j in range(m)]
            if r:
                children.append((n-k,n))
            assert all(0 <= a < b <= n and b-a == k for a,b in children)
            assert children[0][0] == 0 and children[-1][1] == n
            assert all(children[j+1][0] <= children[j][1] for j in range(len(children)-1))
            assert len(children)*k*m <= n*(m+1)
            cases += 1
    rng = Random(71)
    for _ in range(2000):
        m = rng.randrange(2, 2000)
        s = rng.randrange(1, 21)
        n = rng.randrange(m**s, m**(s+1))
        z, d = n, 0
        while z >= m*m:
            z //= m
            d += 1
        assert d == s-1 and m <= z < m*m
        cases += 1
    return cases

def scalar_checks():
    cases = 0
    for den in range(512, 4608):
        eta = F(1, den)
        assert ((1+4*eta)/(1-4*eta))**2 <= 1+20*eta
        assert (1+36*eta)/(1-24*eta) <= 1+64*eta
        assert (1-eta)*(1-36*eta) >= 1-37*eta
        assert (1-10*eta)*(1-36*eta) >= 1-46*eta
        assert (1-eta)*(1-9*eta) >= 1-10*eta
        a, b, g = 112*eta, 128*eta, 12*eta
        assert a+g+a*g <= b <= F(1,4)
        for beta in [F(1,4), F(1,32), F(1,128), F(1,1024), 128*eta]:
            if beta >= 128*eta and beta < 1:
                assert (1-beta)*(1+64*eta) <= 1-beta/2
                assert (1-eta)**2*(1-beta/4) >= 1-beta/2
                assert beta/4-2*eta >= beta/8
            cases += 1
    return cases

def spine_moments():
    cases = 0
    for den in (2048,4096,8192,16384):
        eta = F(1,den)
        g, b = 12*eta,128*eta
        for h in (1,2,4,8,16,24,32):
            vals = [(F(1,2**(j+1)), (1-g)**j*(1+g)) for j in range(h)]
            vals.append((F(1,2**h),(1-g)**h))
            assert sum(p*x for p,x in vals) == 1
            assert sum(p*abs(x-1) for p,x in vals) <= 28*eta
            for s in range(1, floor(F(1,8)/b)+1):
                M = 1+4*s*(s+1)*b*b
                assert sum(p/x**s for p,x in vals) <= M
                cases += 1
    return cases

def upper_tail_arithmetic():
    cases = 0
    for eta in [0.5,0.1,1e-2,1e-5,1e-8,1e-12]:
        A = ceil(128/eta)
        lam = 2*log1p(1/A)
        assert eta/129 <= lam <= eta/64
        for beta in [1/64,1/100,1e-4,1e-8,1e-20,1e-30,1e-50,1e-100]:
            L = log(8/beta)
            t = 3*beta/lam
            D = ceil(16384*(1+t+t*t/L))
            F0 = 1+beta/eta+(beta/eta)**2/L
            assert 3*D <= 1e10*F0
            assert -3*beta < log1p(-beta)
            for p in (0.4, 3/7, 4/9, 0.499999999):
                if L <= 64:
                    assert t <= sqrt(D*p*(1-p))/(4*sqrt(3))
                    assert beta < 1/48
                else:
                    d = (t+sqrt(D))/D
                    pp = p-d
                    assert 0.2 <= pp <= p <= 0.5
                    u = t/sqrt(D)
                    assert 5*(u+1)**2+7*(u+1) <= 14*u*u+21+1e-10
                    assert log(0.75)-14*u*u-21 >= log(beta)
                cases += 1
    return cases

def terminal_single_defect():
    cases = 0
    for m in (513, 641, 1024):
        eta = F(1,512)
        assert eta*m > 1
        for k in (1,2,m//4,m//4+1,m-1):
            for r in (0,m//2,m-1):
                n=m*k+r
                for pos in (0,n//2,n-1):
                    a=F(1,100)
                    mu=(n-1+a)/n
                    assert 1 >= (1-46*eta)*mu
                    assert 1 <= 10*eta*n
                    assert n < m*m
                    cases += 1
    return cases

if __name__ == '__main__':
    for f in (terminal_geometry, adaptive_geometry, scalar_checks,
              spine_moments, upper_tail_arithmetic, terminal_single_defect):
        print(f.__name__, f(), 'PASS')
