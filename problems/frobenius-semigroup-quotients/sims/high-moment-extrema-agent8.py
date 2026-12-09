#!/usr/bin/env python3
"""Exact rational certificates for valuation monotonicity and spectrum separation."""
from fractions import Fraction as F
from collections import Counter
from math import gcd

def phi(n):
    return sum(gcd(n,u)==1 for u in range(n))

def cubert_floor(n):
    lo,hi=0,1
    while hi**3<=n: hi*=2
    while hi-lo>1:
        m=(hi+lo)//2
        if m**3<=n:lo=m
        else:hi=m
    return lo

def valuation_bound():
    L=10**8
    N=512
    S=F(0)
    for m in range(2,N+1):
        c=cubert_floor(m*m*L**3)
        assert c**3<=m*m*L**3<(c+1)**3
        S+=F(phi(2*m)*L,m*m*c)
    S+=F(3,128)
    assert S<F(97,100)
    print('valuation tail upper (exact certificate):', float(S))

def parity_gap():
    N=16
    S=sum((F(phi(x)*32,x**5) for x in range(3,N+1)),F(0))
    S+=F(32,3*N**3)
    S*=2*F(67,64)
    assert S<F(17,20)
    print('parity gap bound:',float(S))

def atoms(q,P,N):
    a=Counter()
    for u in range(1,q):
        if gcd(q,u)!=1:continue
        k=(-pow(P,-1,q)*u*u)%q
        assert 0<k<q
        a[min(F(k,q*u),F(q-k,q*(q-u)))]+=1
        for n in range(N):
            a[F(k,q*(q*(n+1)+u))]+=1
            a[F(q-k,q*(q*(n+2)-u))]+=1
    return a

def normalized_fourth_ceil(num,den,L):
    n=20*num;d=3*den
    return (L*n**4+d**4-1)//d**4

def q5_negative_bound(N=32):
    a=F(3,20)
    A=atoms(5,1,N);B=atoms(5,2,N)
    assert (B-A)[a]==1
    C=A-B
    assert max(C)<=F(4,35)
    assert F(1,5*(N+1))<=F(4,35)
    S=sum((m*(v/a)**4 for v,m in C.items()),F(0))
    S+=F(2*phi(5),3*N**3)*F(20,15)**4
    assert S<F(575,1000)
    print('mod-5 unmatched negative bound:',float(S))
    return S

def prime_tail_bound(Q=200,N=16,L=10**12):
    assert Q%5==0
    total=F(0)
    for q in range(10,Q+1,5):
        units=[u for u in range(1,q) if gcd(u,q)==1]
        rows={}
        for u in units:
            row={}
            for k in units:
                C=0
                if k!=u:
                    if k*(q-u)<=(q-k)*u:
                        C+=normalized_fourth_ceil(k,q*u,L)
                    else:
                        C+=normalized_fourth_ceil(q-k,q*(q-u),L)
                for n in range(N):
                    C+=normalized_fourth_ceil(k,q*(q*(n+1)+u),L)
                    C+=normalized_fourth_ceil(q-k,q*(q*(n+2)-u),L)
                row[k]=C
            rows[u]=row
        mx=max(sum(rows[u][(-pow(P,-1,q)*u*u)%q] for u in units) for P in units)
        total+=F(mx,L)+F(2*len(units),3*N**3)*F(20,3*q)**4
    total+=F(53,48)*F(20,3)**4/F(250*(Q//5)**2)
    assert total<F(425,1000)
    print('all mod-5 multiple tail bound:',float(total))
    return total

if __name__=='__main__':
    valuation_bound();parity_gap()
    A=q5_negative_bound(); B=prime_tail_bound()
    assert A+B<F(49,50)
    print('uniform local mod-5 gap certificate:',float(1-A-B))
    D=F(53,48)*F(20,3)**4/72
    R=F(575,1000)*F(16,21)**15+D*F(50,63)**15
    assert R<1
    print('global prime-profile gap bound:',float(R))
