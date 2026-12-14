#!/usr/bin/env python3
"""Exact certificate of A129's target-six Perron-profile theorem."""
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import isqrt

lo=F(1801937735,10**9); hi=F(1801937736,10**9)
poly=lambda x:x**3-x*x-2*x+1
assert poly(lo)<0<poly(hi)
for a,b in [(F(-1247,1000),F(-1246,1000)),(F(445,1000),F(446,1000))]:
    assert poly(a)*poly(b)<0
    assert max(abs(a),abs(b))<F(7,10)*lo
Slo=lo*lo+lo; Shi=hi*hi+hi
wl=(1/Shi,lo/Shi,(lo*lo-1)/Shi)
wu=(1/Slo,hi/Slo,(hi*hi-1)/Slo)
assert max(wu)<F(446,1000)
assert 2*Shi**2/(1+lo*lo+(lo*lo-1)**2)<F(5485,1000)
assert F(5485,1000)+6*F(7,10)**17<F(11,2)

def dot(x,y):return sum(a*b for a,b in zip(x,y))
R=((1,2,2),(1,1,2),(0,1,1))
C=R+((0,0,1),)
k0=F(1033,1000); c=F(107,20)
for a,b in combinations_with_replacement(C,2):
    assert dot(wl,[x*y for x,y in zip(a,b)])>=k0*dot(wu,a)*dot(wu,b)
max_b=49
ru=[dot(wu,r)for r in R]
pows=[[r**j for j in range(max_b+3)]for r in ru]
def mins(k):
    W=None;U=None
    for a in range(k+1):
        for b in range(k-a+1):
            d=k-a-b
            prod=(int(d==0),2**a,2**(a+b))
            den=pows[0][a]*pows[1][b]*pows[2][d]
            w=dot(wl,prod)/den; u=2*sum(prod)/den
            W=w if W is None else min(W,w)
            U=u if U is None else min(U,u)
    return W,U
K=[None]+[mins(k)for k in range(1,max_b+3)]
ks=[None]
for a in range(1,max_b+1):
    x=min(K[a+1][0],K[a+2][1]/c)
    x=F((x*10**6).__floor__(),10**6)
    assert x>=k0
    ks.append(x)
assert 2/max(wu)*k0**50>=22+2/lo**17
Pmax=F(33,8)
assert c*Pmax>=22+2/lo**17
rho2=3/lo**2
assert rho2<1
scale=10**8
def sqrtup(x):
    z=(x.numerator*scale*scale+x.denominator-1)//x.denominator
    y=isqrt(z)
    if y*y<z:y+=1
    return F(y,scale)
G=[None]+[F(2**a*(2**(a+1)+1),3**(a+1))for a in range(1,max_b+1)]
M=[None]+[max(G[a]**2,F(4,3)**a)for a in range(1,max_b+1)]
V=[None]+[max(F(1),G[a]**2/F(4,3)**a)for a in range(1,max_b+1)]
rho=rho2**108
cnt=0
def rec(last,b,p,mp,vp):
    global cnt
    if b>=3:
        cnt+=1
        U=F(8,3)*sqrtup(mp)+2*sqrtup(vp)
        gap=c*p-F(11,2)
        assert gap>0 and gap**2>=U**2*rho
    for a in range(last,max_b-b+1):
        q=p*ks[a]
        if q<Pmax:
            rec(a,b+a,q,mp*M[a],vp*V[a])
rec(1,0,F(1),F(1),F(1))
assert cnt==5023
print("PASS: 10 ray pairs, 49 branch types, 5023 profiles; n>=109")
