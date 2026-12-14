#!/usr/bin/env python3
"""Exact scalar diagnostics for the degree-two R=0 frontier.
The manuscript, not these bounded loops, proves the all-order theorem.
"""
from fractions import Fraction

def canonical(p,N):
    q,t=divmod(N-p*(p+1)//2,p)
    assert q>=0
    return [q+i+(i>p-t) for i in range(1,p+1)]
def F(p,N):return sum(x*x for x in canonical(p,N))
def W(p,D,N):
    c=canonical(p,N)
    return sum(c[-1-j//2] for j in range(D))
def L(p):return (3*p*p-9*p)//2-2

def delta(p,q,t,D):
    P=sum(j//2 for j in range(D))
    z=D*(q-p+D+1)+P
    if t<=p-D:return z+2*D*(p-D-t)
    w=t+D-p
    return z+2*w*(p+1-D)-min(D,2*w)

checks=0
for p in range(1,61):
    for q in sorted({0,max(0,p-6),max(0,p-5),max(0,p-4),max(0,p-3),p-1,p+5}):
        for t in range(p):
            N=p*(p+1)//2+p*q+t
            f=F(p,N)
            for D in range(1,p+1):
                d=F(p,N+D)-f-W(p,D,N+D)
                assert d==delta(p,q,t,D),(p,q,t,D,d)
                if p>=6 and N>L(p) and D>=4:assert d>=0
                if p>=6 and N>L(p) and q==p-6 and D>=2:assert d>=0
                if p>=6 and N>L(p) and D==3 and q>=p-5 and (q,t)!=(p-5,p-3):assert d>=0
                checks+=1
            for D in (p+1,2*p):
                if D<=2*p:assert F(p,N+D)-f-W(p,D,N+D)>0
            if p>=3 and N>L(p) and q>=p-5:
                d=F(p,N+2)-f-2*canonical(p,N+2)[-2]
                if p>=6 and (q,t)!=(p-5,p-2):assert d>=0
                if p>=6 and (q,t)==(p-5,p-2):assert d==-2
print('residue/scalar checks',checks)
for p in range(3,501):
    N=max(26,L(p)+1)
    s=p-2
    assert N-3>=s*(s+1)//2+s*(s-1)
    lower=10+Fraction((N-3)**2,p-2)-Fraction(N*N,p)-Fraction((p-1)**2,2)-Fraction(p*(p+1),4)
    assert lower>0
    if p>=6:
        numerator=15*p**4-135*p**3+278*p*p+56*p+8
        assert lower==Fraction(numerator,4*p*(p-2))
print('exceptional-pair inequalities through p=500 PASS')
for r in range(6,501):
    N=L(r)+1
    assert all(F(p,N)>F(r,N) for p in (1,max(1,r-2),r-1))
print('fewer-part checks through r=500 PASS')
