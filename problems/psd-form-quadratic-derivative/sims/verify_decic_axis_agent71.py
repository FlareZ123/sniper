#!/usr/bin/env python3
"""Exact symmetric-orbit coefficient verification, no numeric SDP."""
from fractions import Fraction as F
from itertools import combinations
from math import prod

PARTS = [(5,), (4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1), (1,1,1,1,1)]
OUT = [(3,), (2,1), (1,1,1)]

def falling(n, k):
    return prod(range(n-k+1, n+1)) if n >= k else 0

def partition(v):
    return tuple(sorted((i for i in v if i), reverse=True))

def matrices(m):
    """For a fixed output monomial, sum all original monomials differentiating to it."""
    axis, cross = [], []
    for p in OUT:
        q = list(p) + [0]*(m-len(p))
        a, b = [0]*7, [0]*7
        for i in range(m):
            v = q.copy(); v[i] += 2
            a[PARTS.index(partition(v))] += falling(2*v[i],4)
        for i,j in combinations(range(m),2):
            v = q.copy(); v[i] += 1; v[j] += 1
            b[PARTS.index(partition(v))] += 2*falling(2*v[i],2)*falling(2*v[j],2)
        axis.append(a); cross.append(b)
    return axis, cross

def solve(a,b):
    c = [[F(x) for x in row]+[F(y)] for row,y in zip(a,b)]
    n = len(c)
    for j in range(n):
        i = next(i for i in range(j,n) if c[i][j])
        c[j], c[i] = c[i], c[j]
        v = c[j][j]; c[j] = [x/v for x in c[j]]
        for i in range(n):
            if i != j:
                v = c[i][j]; c[i] = [x-v*y for x,y in zip(c[i],c[j])]
    return [r[-1] for r in c]

def check(m):
    axis,cross=matrices(m)
    expected=[[5040,0,24*(m-1),0,0,0,0],
              [0,1680,360,0,24*(m-2),0,0],
              [0,0,0,1080,0,24*(m-3),0]]
    assert axis==expected, (axis,expected)
    a,b,d=1,12,800
    c=F(-210,m-1); e=-(70*b+15*c)/(m-2); f=F(-45*d,m-3)
    g=2251*(10**8*(m-4))**5
    orig=list(map(F,[a,b,c,d,e,f,g])); unknown=[2,4,5]
    fixed=[0,1,3,6]
    assert all(sum(x*y for x,y in zip(row,orig))==0 for row in axis)
    for n in range(1,1000):
        eps=F(1,2**n)
        M=[[(1+eps)*a+eps*b for a,b in zip(u,v)] for u,v in zip(axis,cross)]
        try: answer=solve([[row[i] for i in unknown] for row in M],[-sum(row[i]*orig[i] for i in fixed) for row in M])
        except StopIteration: continue
        delta=sum(abs(x-orig[i]) for x,i in zip(answer,unknown))
        if delta<=F(1,2048):
            out=orig.copy()
            for i,x in zip(unknown,answer): out[i]=x
            assert all(sum(x*y for x,y in zip(row,out))==0 for row in M)
            print('PASS',m,n,'correction <= 1/2048; exact orbit coefficients zero')
            from math import lcm
            den=lcm(*(x.denominator for x in out))
            return n,den,[int(den*x) for x in out]
    raise AssertionError('dyadic search cap (diagnostic only)')

if __name__=='__main__':
    for m in (19,20,25):
        n,den,nums=check(m)
        print('Lean input:',m,n,den,nums)
