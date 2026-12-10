#!/usr/bin/env python3
"""Exact rational diagnostics for the analytic exponential-profile theorem.
No sampling claim is a premise of the proof. All comparisons are Fraction/int.
"""
from fractions import Fraction as F
from random import Random
from itertools import product

def rank(xs):
    p = {}
    for x in xs:
        while x:
            j = x.bit_length() - 1
            if j in p:
                x ^= p[j]
            else:
                p[j] = x
                break
    return len(p)

def rank_table(xs):
    return [rank([x for i, x in enumerate(xs) if mask >> i & 1])
            for mask in range(1 << len(xs))]

def tutte(R, x, y):
    r = R[-1]
    return sum((x-1)**(r-s)*(y-1)**(a.bit_count()-s)
               for a, s in enumerate(R))

def scalar_rates_sq(u0, v0):
    """a=1+u0^2, b=1+v0^2, a,b>=2. Return gamma^2 and eta^4."""
    u0, v0 = F(u0), F(v0)
    u, v = u0*u0, v0*v0
    a, b = 1+u, 1+v
    gamma2 = min((a*b/(u0+v0)**2)**2,
                 a*b*b/(u0+2*v0)**2,
                 b*a*a/(v0+2*u0)**2)
    eta4 = min((a*b/(4*u0*v0))**4, (a*b)**3/(81*u*v))
    return a, b, gamma2, eta4

def connected_components(R):
    """Exact component count from fundamental circuits of a greedily chosen basis."""
    n = (len(R)-1).bit_length()
    bas = 0
    for i in range(n):
        if R[bas | (1 << i)] > R[bas]:
            bas |= 1 << i
    parent = list(range(n))
    def root(i):
        while parent[i] != i:
            i = parent[i]
        return i
    for i in range(n):
        if bas >> i & 1:
            continue
        for j in range(n):
            if bas >> j & 1 and R[(bas ^ (1 << j)) | (1 << i)] == R[-1]:
                parent[root(i)] = root(j)
    return len(set(root(i) for i in range(n)))

def check_small():
    params = [scalar_rates_sq(u, v) for u, v in
              [(1,1),(1,F(5,4)),(1,2),(F(3,2),2),(2,2),(2,5),(5,1)]]
    rng = Random(20261210)
    mats = [[1,1], [1,2,3], [1,1,2,2,3,3], [1,2,4,3,5,6,7],
            [1,1,2,2,4,4], [1,1,2,2,4,4,7]]
    for n in range(3, 10):
        for trial in range(80):
            r = rng.randrange(1,n)
            mats.append([rng.randrange(1,1<<r) for _ in range(n)])
    count = 0
    for xs in mats:
        n = len(xs); R = rank_table(xs)
        if any(R[1<<i] == 0 or R[-1] > R[(len(R)-1) ^ (1<<i)] for i in range(n)):
            continue
        B = tutte(R,F(1),F(1)); kap = connected_components(R)
        for a,b,g2,e4 in params:
            A=tutte(R,a,F(0)); C=tutte(R,F(0),b)
            D=tutte(R,b,F(0)); E=tutte(R,F(0),a)
            L=A*C/B**2; P=A*C*D*E/B**4
            assert L**2 >= g2**n
            assert P**2 >= e4**n
            if g2 <= 1:
                assert L**2 >= g2**(n-2*kap)
            if e4 <= 1:
                assert P**2 >= e4**(n-2*kap)
            count += 1
    print('Exact binary matroid/parameter comparisons:',count)

def exceptions():
    for j in range(1,80):
        assert 2**(j+1)-2 >= j*j+1
        assert 2**(j+1)*j >= (j+1)**2
        for w in (F(1,100),F(1,5),F(3,2),F(7,3),F(10)):
            assert sum((1+w)**i for i in range(1,j+1)) >= 1+j*j*w
    count=0
    for u,v in [(1,1),(1,2),(F(5,4),2),(3,1),(2,2),(5,1),(1,5)]:
        a,b,g2,e4=scalar_rates_sq(u,v)
        A=[sum(a**i for i in range(1,j+1)) for j in range(1,31)]
        B=[sum(b**i for i in range(1,j+1)) for j in range(1,31)]
        for t,h in product(range(1,31),repeat=2):
            L=A[t-1]*B[h-1]/(1+t*h)**2
            P=A[t-1]*B[t-1]*A[h-1]*B[h-1]/(1+t*h)**4
            assert L**2 >= g2**(t+h)
            assert P**2 >= e4**(t+h)
            count+=1
    print('Exact exceptional family comparisons:',count)

def scalar_discrete():
    count=0
    for u0,v0 in product([F(1),F(6,5),F(2),F(5),F(100)],repeat=2):
        a,b,g2,e4=scalar_rates_sq(u0,v0)
        u,v=u0*u0,v0*v0
        for h in range(1,31):
            assert (a*b**h/(u0+h*v0)**2)**2 >= g2**h
            assert (b*a**h/(v0+h*u0)**2)**2 >= g2**h
            assert ((a*b)**(h+1)/(u*v*(h+1)**4))**2 >= e4**h
            count+=1
    print('Exact scalar class-size comparisons:',count)

if __name__ == '__main__':
    check_small();exceptions();scalar_discrete()
