"""Finite exact checks for the large-delta crossover proof.
Not a substitute for the universal mathematical argument.
"""
from fractions import Fraction as F
from math import comb
from random import Random
from itertools import product


def ceilq(x):
    return -((-x.numerator)//x.denominator)


def weak(a, beta):
    mu = sum(a)/len(a)
    return sum(x < (1-beta)*mu for x in a) <= beta*len(a)


def avoids(a, m, eta):
    n = len(a)
    pre = [F(0)]
    for x in a:
        pre.append(pre[-1]+x)
    for k in range(1, n//m+1):
        for start in range(n-m*k+1):
            v = [pre[start+(j+1)*k]-pre[start+j*k] for j in range(m)]
            mu = sum(v)/m
            if sum(x < (1-eta)*mu for x in v) >= eta*m:
                return False
    return True


def covers(n, L):
    return [0, (n-L)//2, n-L]


def check_geometry():
    tests = 0
    for m in range(2, 51):
        for k in range(1, m+1):
            n = m*k
            r = m//k
            starts = list(range(0, m-r+1, r))
            if starts[-1] != m-r:
                starts.append(m-r)
            assert r*k*2 >= m
            count = [0]*m
            for s in starts:
                for j in range(s, s+r):
                    count[j] += 1
                v = min(s*k, n-m)
                assert 0 <= v <= s*k <= (s+r)*k <= v+m <= n
            assert all(1 <= c <= 2 for c in count)
            tests += 1
        b = 1 << (m-1).bit_length()
        for n in range(m, min(m**3, 800)+1):
            d = 0
            while m*b**(d+1) <= n:
                d += 1
            q = n//(m*b**d)
            L = m*q*b**d
            assert 1 <= q < b and L <= n < 2*L
            starts = covers(n,L)
            assert all(2*(L-(y-x)) >= L for x,y in zip(starts, starts[1:]))
            assert starts[0] == 0 and starts[-1]+L == n
            K = max(0,d-1)
            leaf = L//b**K
            assert m <= leaf < 4*m**3 and leaf <= m**5
            for level in range(K):
                child = L//b**(level+1)
                assert child % b == 0
                r = 1
                while r <= b:
                    assert (r*child) % b == 0
                    assert child % (r*child//b) == 0
                    r *= 2
            tests += 1
    return tests


def check_prefix_and_base():
    rng = Random(75)
    tests = 0
    for m in range(2, 15):
        for eta in [F(1, 200), F(1, 50), F(1, 15)]:
            for k in [1, 2, min(m, 4), m]:
                n = m*k
                for _ in range(4):
                    a = [F(1)+eta*F(rng.randrange(-40,41),100) for j in range(n)]
                    if rng.randrange(3) == 0:
                        a[rng.randrange(n)] *= F(1)+eta*m/5
                    if not avoids(a,m,eta):
                        continue
                    assert weak(a,10*eta)
                    T = sum(a)
                    pre = F(0)
                    for j, x in enumerate(a,1):
                        pre += x
                        assert abs(pre-F(j,n)*T) <= 14*eta*T
                        if j % m == 0:
                            assert abs(pre-F(j,n)*T) <= 12*eta*T
                        tests += 1
    return tests


def check_moments():
    rng = Random(751)
    tests = 0
    for depth in range(1,9):
        for alpha in [F(1,128), F(1,1024), F(1,4096)]:
            for _ in range(8):
                values = [F(1)]
                for level in range(depth):
                    vals = []
                    for mu in values:
                        s = alpha*F(rng.randrange(1,17),32)
                        vals.extend([mu*(1-s),mu*(1+s)])
                    values = vals
                n = len(values)
                # Independently check the local L1 hypothesis.
                if any(sum(abs(x/(sum(values[i:i+L])/L)-1) for x in values[i:i+L]) > alpha*L
                       for L in [2**j for j in range(depth+1)] for i in range(0,n,L)):
                    continue
                for p in [1,2,4,8,16]:
                    if 64*alpha*p > 1:
                        continue
                    moment = sum(x**(-p) for x in values)/n
                    assert moment <= 1+2048*p*(p+1)*alpha**2
                    tests += 1
                # Follow first-stop ratios along each path; check tail by counting.
                counts = [0]*(depth+1)
                for i in range(n):
                    old = F(1)
                    j = 0
                    for L in [2**q for q in reversed(range(depth))]:
                        start = (i//L)*L
                        mu = sum(values[start:start+L])/L
                        if abs(mu/old-1) > 4*alpha:
                            assert abs(mu/old-1) <= 8*alpha
                            old = mu
                            j += 1
                    counts[j] += 1
                for j in range(depth+1):
                    assert sum(counts[j:])*4**j <= n
                    tests += 1
    return tests


def check_rademacher():
    tests = 0
    for L in range(1,513):
        mass = sum(comb(L,j) for j in range(L+1)
                   if 2*j-L < 0 and 2*(2*j-L)**2 >= L)
        assert 24*mass >= 2**L
        if L <= 64:
            assert sum(comb(L,j)*(2*j-L)**2 for j in range(L+1)) == L*2**L
            assert sum(comb(L,j)*(2*j-L)**4 for j in range(L+1)) == (3*L*L-2*L)*2**L
        tests += 1
    for e, h, num in product(range(5,101), range(1,8), range(1,11)):
        t = F(1, 2**e)
        u = F(num, h)*e
        budget = 1
        while t*24**(budget+1) <= 1:
            budget += 1
        r = min(max(1,ceilq(u)),budget)
        L = max(1,ceilq(2*u*u/(r*r)))
        assert t*24**r <= 1
        assert r*r*L >= 2*u*u
        assert r*L <= r+2*u*u/r
        tests += 1
    return tests


if __name__ == '__main__':
    counts = [check_geometry(), check_prefix_and_base(), check_moments(), check_rademacher()]
    print('PASS geometry, prefix/base, negative moments/stops, Rademacher:', counts, 'total', sum(counts))
