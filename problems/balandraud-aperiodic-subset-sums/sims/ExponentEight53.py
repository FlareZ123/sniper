#!/usr/bin/env python3
"""Exact scalar and conditional active-character lift sieve for exponent eight."""
from bisect import bisect_left
from collections import Counter
from functools import lru_cache
from fractions import Fraction
from math import log2,ceil
import json
D=2**80;N=200
F=lambda m:(m+1)**2//4+1
FS=[F(i) for i in range(N+1)]
CD=lambda a,b:(a+b-1)//b
AM=lambda x:bisect_left(FS,x)-1
C=(Fraction(231,250),Fraction(383,1000));SQ=Fraction(707107,1000000)
scale=lambda x:CD(x.numerator*D,x.denominator)
assert 2*SQ*SQ>1
# cos(pi/8)^2=(2+sqrt(2))/4, cos(3pi/8)^2=(2-sqrt(2))/4
assert 4*C[0]**2>2 and (4*C[0]**2-2)**2>2
assert 4*C[1]**2<2 and (2-4*C[1]**2)**2<2
O={(t,u):scale(sum(c**(t*u) for c in C)/2) for t in (1,2) for u in range(N+1)}
H={(t,u):scale(SQ**(t*u)) for t in (1,2) for u in range(N+1)}
@lru_cache(None)
def rootpow(x,u,L):
    assert 0<=x<=D and u>=0 and L>=1
    num=x**u;target=CD(num,D**(u-L)) if u>=L else num*D**(L-u)
    if target<=1:return target
    y=min(D,max(1,ceil(2**(log2(target)/L+1e-10))))
    while y**L<target:y=min(D,2*y)
    assert y**L>=target
    return y

def quotient_table():
    s=[[set() for v in range(4)] for u in range(8)];s[0][0]={1}
    def add(mask,j):return mask|(((mask<<j)|(mask>>(8-j)))&255)
    for u in range(8):
        for v in range(4):
            if u:s[u][v].update(add(x,j) for x in s[u-1][v] for j in (1,3))
            if v:s[u][v].update(add(x,2) for x in s[u][v-1])
    q=[[min(x.bit_count() for x in s[u][v]) for v in range(4)] for u in range(8)]
    print('qtable',q,flush=True)
    return q
Q=quotient_table()

def upper_chord(values,p,num,den):
    hull=[]
    for x,y in values.items():
        if x>p:break
        while len(hull)>=2:
            a,b=hull[-2],hull[-1]
            if (b[1]-a[1])*(x-b[0])>(y-b[1])*(b[0]-a[0]):break
            hull.pop()
        hull.append((x,y))
    if not hull or num<hull[0][0]*den or num>hull[-1][0]*den:return None
    for a,b in zip(hull,hull[1:]):
        if num<=b[0]*den:
            return CD((b[0]*den-num)*a[1]+(num-a[0]*den)*b[1],(b[0]-a[0])*den)
    return hull[-1][1]

def cap(m,M,q):return min(AM(M),AM(CD(F(m),q)),m-1)

def feasible(u,m,M):
    vs=[]
    for l,h in ((0,0),(1,1),(2,2),(3,m-u)):
        q=Q[min(u,7)][l];a=cap(m,M//8,q)
        v0=max(l,m-u-a)
        if v0<=min(h,m-u):vs.extend(range(v0,min(h,m-u)+1))
    return tuple(vs)

def reject(M,m,b1,b2):return b1<D or (F(m)-1)*(D+b2)<M*D

@lru_cache(None)
def b8(t,u,v,d,m,caps,z):
    # Active square-kernel rank l in the binary projected space.
    a=m-u-v
    best=0
    for l in range(d):
        if a>caps[l] or (l==0 and a>z):continue
        L=max([CD(u,d-l)]+[CD(min(u,max(0,caps[l+j]-a)),j) for j in range(1,d-l)])
        val=CD(min(O[t,u],rootpow(O[t,L],u,L))*H[t,v],D*2**l)
        best=max(best,val)
    return best

def sieve():
    cnt=Counter();res=[]
    for m in range(1,N):
      for d in range(1,min(m,(F(m)-1).bit_length()-1)+1):
       for r in range(1,d+1):
        for a in range(1,r+1):
            M=2**(a+r+d);N4=2**(d+r)-2**d;N8=M-2**(d+r)
            if M==8 or F(m-1)>=M or m>=M:continue
            # order 2 elements individually yield a period
            if m>M-2**d:continue
            caps=tuple(cap(m,2**(a+r+h),2**(d-h)) for h in range(d));A=caps[-1]
            if A<d-1:continue
            vals={u:feasible(u,m,M) for u in range(m-A,m+1)}
            v4={u:m-u<=cap(m,M//4,min(4,u+1)) for u in vals}
            c4={t:{u:H[t,u] if v4[u] else 0 for u in vals} for t in (1,2)}
            c8={t:{u:CD(O[t,u]*H[t,min(vs)],D) if vs else 0 for u,vs in vals.items()} for t in (1,2)}
            if reject(M,m,*[N4*max(c4[t].values())+N8*max(c8[t].values()) for t in (1,2)]):continue
            cnt['coarse']+=1
            # kernel ranks and order-eight conditional Holder
            profiles=[]
            maxz=min(caps[0],2**(a+r)-2**r)
            minP8=max(a,m-cap(m,M//2**a,2**a))
            minP2=max(r,m-cap(m,M//2**r,2**r))
            for z in range(maxz+1):
                n=m-z
                if n<d:continue
                bd4={};bd8={}
                for t in (1,2):
                    bd4[t]={};bd8[t]={}
                    for u,vs in vals.items():
                        if u>n:break
                        k=m-u
                        l=next((l for l in range(d) if k<=caps[l] and (l or k<=z)),None)
                        bd4[t][u]=CD(H[t,u],2**l) if v4[u] and l is not None else 0
                        bd8[t][u]=max((b8(t,u,v,d,m,caps,z) for v in vs),default=0)
                if not bd4[1]:continue
                if reject(M,m,*[N4*max(bd4[t].values())+N8*max(bd8[t].values()) for t in (1,2)]):continue
                c2b={};c8b={}
                for P2 in range(minP2,n+1):
                    b=[upper_chord(bd4[t],P2,P2*2**(r-1),2**r-1) for t in (1,2)]
                    if None not in b:c2b[P2]=b
                for P8 in range(minP8,n+1):
                    b=[upper_chord(bd8[t],P8,P8*2**(a-1),2**a-1) for t in (1,2)]
                    if None not in b:c8b[P8]=b
                for P2,c2 in c2b.items():
                    for P8,c8 in c8b.items():
                        if P8>P2:continue
                        if not reject(M,m,N4*c2[0]+N8*c8[0],N4*c2[1]+N8*c8[1]):profiles.append([z,P2,P8])
            if profiles:
                res.append([m,a,r,d,profiles]);cnt['enhanced']+=1
            if len(res)%100==0 and res and profiles:print('interim',m,len(res),flush=True)
    return cnt,res

if __name__=='__main__':
    for m in range(200,208):assert F(m)*231**(5*m//8)<=250**(5*m//8)
    # 231^5 ((m+9)^2+4) <= 250^5 (m+1)^2 for m>=200.
    assert min(250**5-231**5,2*(201*250**5-209*231**5),201**2*250**5-(209**2+4)*231**5)>=0
    cnt,res=sieve();print(cnt);print('by rank',dict(sorted(Counter((a,r,d) for m,a,r,d,p in res).items())));print('max m',max((m for m,a,r,d,p in res),default=0));print('profiles',sum(len(p) for m,a,r,d,p in res))
    json.dump(res,open('/tmp/ExponentEight53-residual.json','w'))
