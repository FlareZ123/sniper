#!/usr/bin/env python3
"""Exact finite diagnostic for the Alpha3Belt62 double-tie theorem.
The theorem itself is analytic, not inferred from this census.
"""
from fractions import Fraction as F
from math import gcd
from collections import Counter
from itertools import combinations_with_replacement
from random import Random

def top(h,blocks,strict=False):
    sel=[(a,b) for a,b,r in blocks if r>h or (r==h and not strict)]
    return sum(a+b for a,b in sel),sum(a*b for a,b in sel)

def left(d,blocks,t,strict=False):
    K=t;M=0;E=0
    for a,b,_ in blocks:
        if a<d or (a==d and not strict):K+=a+b;M+=a*b
        else:K+=a;E+=(a==b)
    return K,M,E

def assess_double(parts,t,s,h,R,d):
    bs=[(a,b,F(a*b,a+b)) for a,b in parts]
    KP,MP=top(h,bs,strict=True);KQ,MQ=top(h,bs)
    q=F(MP,h)-KP
    KL,ML,e=left(d,bs,t);Cl,_,_=left(d,bs,t,strict=True)
    KR,MR=top(R,bs);Cr,_=top(R,bs,strict=True)
    A=t+sum(a for a,b in parts)
    assert A>s and d<s<R and h<R and q>s
    assert F(d*KL-ML-d*s,s-d)==q
    assert (MR+R*(s-KR))/(R-s)==q
    T=sum(b for a,b in parts if a==d)
    U=sum(b for a,b in parts if a==d and b<d)
    assert T==KL-Cl and KR>Cr and T>0
    assert (KL,ML)!=(KQ,MQ) and (KR,MR)!=(KQ,MQ)
    XL=KL-s+q;XR=KR-s+q
    gL=gcd(KQ+s-KL,MQ+s*KQ-ML,s*MQ)
    gR=gcd(KQ+s-KR,MQ+s*KQ-MR,s*MQ)
    cap=min(F(MQ-MP,MQ),F(T,XL),F(KR-Cr,XR))
    V=MP*XL>T*MQ
    L=gcd(gL,gR)*cap<1
    VQ=MP*XL>U*MQ
    LQ=gcd(gL,gR//(gR&-gR))*cap<1
    return dict(V=V,L=L,VQ=VQ,LQ=LQ,E=e>0,MP=MP,MQ=MQ,
                XL=XL,T=T,gL=gL,gR=gR,cap=cap)

def doubles(parts):
    bs=[(a,b,F(a*b,a+b)) for a,b in parts]
    hs=sorted(set(r for a,b,r in bs),reverse=True)
    for i,h in enumerate(hs[1:],1):
        KP,MP=top(h,bs,strict=True)
        q=F(MP,h)-KP
        for R in hs[:i]:
            KR,MR=top(R,bs)
            HR=MR-R*KR
            s=(q*R-HR)/(q+R)
            if s.denominator!=1 or s<2:continue
            s=int(s)
            if R<=s:continue
            for d in set(a for a,b in parts if a<s):
                t=F(s)+(s-d)*q/d-sum(a for a,b in parts)-sum(F(b*(d-a),d) for a,b in parts if a<d)
                if t.denominator!=1 or t<0:continue
                t=int(t)
                if t+sum(a for a,b in parts)<=s:continue
                yield t,s,h,R,d

def main():
    for m in (1,2,3,7,37,97,105,999):
        r=assess_double([(9*m,3*m),(9*m,m),(m,m)],m,2*m,F(9*m,10),F(9*m,4),m)
        assert r['V'] and r['XL']==37*m and r['T']==m
    r=assess_double([(660,330)]+[(540,270)]*10+[(2,1)]*2965,0,110,F(180),F(220),2)
    assert not r['V'] and r['L'] and gcd(r['gL'],r['gR'])==5 and r['cap']==F(593,3013)
    print('Scaled family and strict limitation PASS',flush=True)
    rng=Random(62571); c=Counter()
    def check(parts):
        for t,s,h,R,d in doubles(parts):
            r=assess_double(parts,t,s,h,R,d)
            c['double']+=1;c['absval']+=r['V'];c['ratval']+=r['VQ']
    arr=[(a,b) for a in range(1,21) for b in range(1,a+1)]
    for parts in combinations_with_replacement(arr,3):check(parts)
    for _ in range(300000):
        parts=[(a:=rng.randint(1,100),rng.randint(1,a)) for _ in range(rng.randint(3,10))]
        check(parts)
    assert c==Counter(double=331,absval=331,ratval=331),c
    print(c,flush=True)
if __name__=='__main__':main()
