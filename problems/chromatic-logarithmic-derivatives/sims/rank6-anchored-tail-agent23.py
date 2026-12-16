#!/usr/bin/env python3
"""Exact anchored-geometric moment envelope, integer Bernstein replay."""
from math import comb, factorial

def conv(a,b):
    p=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): p[i+j]+=x*y
    return p

def coeff(m):
    # weights at indices 0,1,2,...,m: 1,2,2q,...,2q^(m-1).
    A=[3]+[2]*(m-1)
    B=[2*j for j in range(1,m+1)]
    C=[2*j*(j+1) for j in range(1,m+1)]
    return [(m+29)*a+b-c for a,b,c in zip(conv(A,A),conv(B,B),conv(C,A))]

def check(p):
    n=len(p)-1
    # q=u/(1-u); (1-u)^n p(q) = sum p_j u^j (1-u)^(n-j).
    # Bernstein coefficients p_j / binom(n,j), scaled by n!.
    b=[p[j]*factorial(j)*factorial(n-j) for j in range(n+1)]
    nodes=0;depth=0
    def visit(a,d):
        nonlocal nodes,depth
        nodes+=1;depth=max(depth,d)
        assert a[0]>0 and a[-1]>0
        if min(a)>=0: return
        assert d<20
        l=[a[0]<<n];r=[a[-1]<<n];v=a[:]
        for k in range(1,n+1):
            v=[x+y for x,y in zip(v,v[1:])]
            l.append(v[0]<<(n-k));r.append(v[-1]<<(n-k))
        assert l[-1]==r[-1]>0
        visit(l,d+1);visit(r[::-1],d+1)
    visit(b,0)
    return nodes,depth

if __name__=='__main__':
    total=0;dep=0
    for m in range(2,22):
        n,d=check(coeff(m));total+=n;dep=max(dep,d);print(m,n,d)
    print('PASS',total,dep)
