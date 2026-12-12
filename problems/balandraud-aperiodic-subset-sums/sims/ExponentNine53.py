#!/usr/bin/env python3
"""Exact scalar/cube-lift reduction for BGGH exponent 9. Python stdlib only.
Every scaled value is an upper bound; floating logs merely propose a root
upper bound, which is validated by an exact integer power comparison.
"""
from bisect import bisect_left
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import log2, ceil
import json

D=2**80
N=240
F=lambda m:(m+1)**2//4+1
FS=[F(i) for i in range(N+1)]
C=(Fraction(47,50),Fraction(77,100),Fraction(7,40))
SQ=Fraction(707107,1000000) # strictly above 1/sqrt(2)
assert 2*SQ*SQ>1
CD=lambda a,b:(a+b-1)//b
scale=lambda x:CD(x.numerator*D,x.denominator)
AM=lambda x:bisect_left(FS,x)-1

def quotient_table():
    s=[[set() for v in range(3)] for u in range(9)]
    s[0][0]={1}
    def add(mask,j):return mask|(((mask<<j)|(mask>>(9-j)))&511)
    for u in range(9):
        for v in range(3):
            if u:s[u][v].update(add(x,j) for x in s[u-1][v] for j in (1,2,4))
            if v:s[u][v].update(add(x,3) for x in s[u][v-1])
    q=[[min(x.bit_count() for x in s[u][v]) for v in range(3)] for u in range(9)]
    assert q==[[1,2,3],[2,4,6],[3,6,9],[4,7,9],[5,8,9],[6,9,9],[7,9,9],[8,9,9],[9,9,9]]
    return q
Q=quotient_table()
O={(t,u):scale(sum(c**(t*u) for c in C)/3) for t in (1,2) for u in range(N+1)}
@lru_cache(None)
def B(t,L,half=False):
    s=SQ**(t*L) if half else Fraction(1,2)**(t*L)
    return scale((1+2*s)/3)

@lru_cache(None)
def prod_root(a,b,u,n,L):
    """Integer X with X/D >= ((a/D)^u*(b/D)^(n-u))^(1/L)."""
    assert 0<=u<=n and L>=1 and 0<=a<=D and 0<=b<=D
    num=a**u*b**(n-u)
    target=CD(num,D**(n-L)) if n>=L else num*D**(L-n)
    if target<=1:return target
    x=min(D,max(1,ceil(2**(log2(target)/L+1e-10))))
    while x**L<target:x=min(D,2*x)
    assert x**L>=target
    return x

@lru_cache(None)
def half_decay(t,v):return scale(SQ**(t*v))

def feasible(u,m,M):
    vs=[]
    for l,h in ((0,0),(1,1),(2,m-u)):
        q=Q[min(u,8)][l]
        amax=min(AM(M//9),AM(CD(F(m),q)))
        v=max(l,m-u-amax)
        if v<=h and v<=m-u:vs.append(v)
    return min(vs) if vs else None

def pure_upper(m,d,z,A,t):
    N3=3**d-1
    n=m-z
    wa=n*(3**(d-1)-1) # sum of a-z over order-three chars
    if A<z or wa>N3*(A-z):return None
    if A==z:return CD(D*N3,2**(t*(m-z)))
    # chord for 2^{-t(m-a)} at endpoints z,A; multiply by N3
    x=CD(D,2**(t*(m-z)));y=CD(D,2**(t*(m-A)))
    return CD((N3*(A-z)-wa)*x+wa*y,A-z)

def upper_chord(values,p,mean_num,mean_den):
    """Max expectation at given mean, domain u<=p; upper concave hull."""
    hull=[]
    for x,y in values.items():
        if x>p:break
        while len(hull)>=2:
            a,b=hull[-2],hull[-1]
            # remove middle if slopes increase (or tie)
            if (b[1]-a[1])*(x-b[0])>(y-b[1])*(b[0]-a[0]):break
            hull.pop()
        hull.append((x,y))
    if not hull or mean_num<hull[0][0]*mean_den or mean_num>hull[-1][0]*mean_den:return None
    for a,b in zip(hull,hull[1:]):
        if mean_num<=b[0]*mean_den:
            return CD((b[0]*mean_den-mean_num)*a[1]+(mean_num-a[0]*mean_den)*b[1],(b[0]-a[0])*mean_den)
    return hull[-1][1]

def reject(M,m,b1,b2):return b1<D or (F(m)-1)*(D+b2)<M*D

def sieve():
    counts=Counter();res=[]
    for m in range(1,N):
        for d in range(1,min(m,(F(m)-1).bit_length()-1)+1):
            for r in range(1,d+1):
                M=3**(r+d);N3=3**d-1;N9=M-3**d
                if M==9 or F(m-1)>=M or m>=M:continue
                A=min(AM(M//3),AM(CD(F(m),3)),m-2)
                if 2*F(m-1)<F(m) and F(m-1)<M//3:A=m-1
                if A<d-1:continue
                vals={u:v for u in range(max(1,m-A),m+1) if (v:=feasible(u,m,M)) is not None}
                if not vals:continue
                orb={t:{u:CD(O[t,u],2**(t*v)) for u,v in vals.items()} for t in (1,2)}
                if reject(M,m,*[N3*CD(D,2**(t*(m-A)))+N9*max(orb[t].values()) for t in (1,2)]):continue
                counts['coarse']+=1
                caps=[min(AM(CD(F(m),2**(d-h))),AM(3**(r+h)),m-1) for h in range(d)]
                caps[-1]=min(caps[-1],A)
                maxTors=min(AM(CD(F(m),2**r)),AM(3**d),m-1)
                profiles=[];simple=False
                for z in range(caps[0]+1):
                    n=m-z
                    if n<d:continue
                    L=max([CD(n,d)]+[CD(max(0,caps[h]-z),h) for h in range(1,d)])
                    pure=[pure_upper(m,d,z,A,t) for t in (1,2)]
                    if None in pure:continue
                    # Monotone geometric interpolation: maximum over u at an endpoint.
                    lo,hi=min(vals),min(n,max(vals))
                    if lo>hi:continue
                    h0=[]
                    for t in (1,2):
                        a,b=O[t,L],B(t,L)
                        h0.append(prod_root(a,b,hi if a>=b else lo,n,L))
                    if reject(M,m,*[pure[t-1]+N9*h0[t-1] for t in (1,2)]):continue
                    simple=True
                    bd={}
                    for t in (1,2):
                        a,b,bh=O[t,L],B(t,L),B(t,L,True)
                        bd[t]={}
                        for u,v in vals.items():
                            if u>n:continue
                            bd[t][u]=min(orb[t][u],prod_root(a,b,u,n,L),
                                         CD(prod_root(a,D,u,n,L),2**(t*v)),
                                         CD(prod_root(a,bh,u,n,L)*half_decay(t,v),D))
                    if not bd[1]:continue
                    if reject(M,m,*[pure[t-1]+N9*max(bd[t].values()) for t in (1,2)]):continue
                    for P in range(max(m-maxTors,r),n+1):
                        num,den=P*2*3**(r-1),3**r-1
                        bs=[upper_chord(bd[t],P,num,den) for t in (1,2)]
                        if None in bs:continue
                        if not reject(M,m,*[pure[t-1]+N9*bs[t-1] for t in (1,2)]):profiles.append([z,P])
                if simple:counts['holder']+=1
                if profiles:
                    counts['enhanced']+=1;res.append([m,r,d,profiles])
    return counts,res

if __name__=='__main__':
    # Unbounded cutoff base and positive-coefficient step polynomial in m=240+x.
    for m in (240,241,242):assert F(m)*47**(2*m//3)<=50**(2*m//3)
    # 47^2*((m+4)^2+4) <= 50^2*(m+1)^2, coefficients of difference.
    assert all(x>=0 for x in (50**2-47**2,2*241*50**2-2*244*47**2,50**2*241**2-47**2*(244**2+4)))
    counts,res=sieve()
    print(dict(counts));print('residual by (r,d):',dict(sorted(Counter((r,d) for m,r,d,_ in res).items())))
    print('max m,d,r:',max(m for m,r,d,_ in res),max(d for m,r,d,_ in res),max(r for m,r,d,_ in res))
    for key in sorted({(r,d) for m,r,d,_ in res}):print(key,[m for m,r,d,_ in res if (r,d)==key])
    with open('/tmp/ExponentNine53-residual.json','w') as f:json.dump(res,f,separators=(',',':'))
