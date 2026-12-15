#!/usr/bin/env python3
"""Exact 2-adic modular regression for signed-label Catalan valuations."""
from fractions import Fraction
from math import prod
M=1<<24
def v2(x):
    assert x
    return (abs(x)&-abs(x)).bit_length()-1
def series(k,N):
    a=v2(k+1) if k%2 else v2(k)
    j=1
    labels=[]
    while j*(j+1)//2<=N:
        T=j*(j+1)//2
        plus=Fraction((-1)**(j+1)*k**j*(1<<(a*T)),prod(range(k+1,k+j+1)))
        labels.append((T,-j,plus))
        if j<k:
            minus=Fraction((-1)**j*prod(range(k-j,k))*(1<<(a*T)),k**j)
            labels.append((T,j+1,minus))
        j+=1
    labels=[(t,e,c.numerator*pow(c.denominator,-1,M)%M) for t,e,c in labels]
    lo=min(-1,min(e for t,e,c in labels));hi=max(1,max(e for t,e,c in labels))
    P={e:[1]+[0]*N for e in range(lo,hi+1)}
    for n in range(1,N+1):
        en=sum(c*P[e][n-t] for t,e,c in labels if t<=n)%M
        P[1][n]=-en%M
        P[-1][n]=-sum(P[1][i]*P[-1][n-i] for i in range(1,n+1))%M
        for e in range(2,hi+1):
            P[e][n]=sum(P[e-1][i]*P[1][n-i] for i in range(n+1))%M
        for e in range(-2,lo-1,-1):
            P[e][n]=sum(P[e+1][i]*P[-1][n-i] for i in range(n+1))%M
        ve=n.bit_count()-1;vx=(n+1).bit_count()-1
        if k%2==0:ve,vx=vx,ve
        assert v2(en)==ve,(k,n,'E',v2(en),ve)
        assert v2(P[-1][n])==vx,(k,n,'X',v2(P[-1][n]),vx)
def good(k):
    if k==1:return True
    a=v2(k+1) if k%2 else v2(k)
    if a<2:return False
    if k%2:return k.bit_count()<=(a-1)*(2**a+1)*(2**a+2)//2-2**(a-1)
    return k.bit_count()<=(a-1)*2**a*(2**a+1)//2+(a-2)*2**a
K=sorted({k for k in range(1,129) if good(k)}|{2**a-b for a in range(2,13) for b in (0,1)})
for k in K:series(k,128)
print('EXACT_BINARY_REGRESSION',len(K),'indices',128,'degrees',2*len(K)*128,'checks',flush=True)
