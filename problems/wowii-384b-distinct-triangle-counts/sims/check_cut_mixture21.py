#!/usr/bin/env python3
"""Exact arithmetic for the balanced-cut and z=41 mixture reductions.
No graph search or external packages. See ../im-results/cut-mixture-agent21.md.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb

def C(n,k): return comb(n,k) if 0<=k<=n else 0

def qbound(c,t,f,other_t,other_f,e):
    q=0
    for a in range(min(c,2*t)+1):
        for w in range(c-a+1):
            if C(w,2)-w//2 <= 3*f//2: q=max(q,C(a,2)+(w if a else w//2))
    if t==0:
        if f<4:q=min(q,1)
        if f==4:
            rich_min=max(0,f-(5+e-other_t-other_f))
            if rich_min>2*e:q=min(q,1)
    return q

def fragmax(t,other_t):
    if other_t==0:return 6
    return 8 if t==0 else 9 if t==1 else 10

def feasible_relaxation(c,e,tA,tB,fA,fB):
    T=tA+tB
    if T+max(0,fA-2*tB)+max(0,fB-2*tA)>5+e:return False
    ma,mb=fragmax(tA,tB),fragmax(tB,tA)
    if T+fA+fB>max(ma,mb)-1+e or T+fA>ma-1+e or T+fB>mb-1+e:return False
    qa=qbound(c,tA,fA,tB,fB,e); qb=qbound(c,tB,fB,tA,fA,e)
    ra,rb=min(c,2*tB),min(c,2*tA)
    m=2*c-e-ra-rb; ca,cb=c-ra,c-rb; ba,bb=2*c*qb,2*c*qa
    dp={(0,0):0}
    for i,t in enumerate(range(2,m+2)):
        nd={}
        xa=t-qa if t>qa+1 else 0; xb=t-qb if t>qb+1 else 0
        for (ac,sa),sb in dp.items():
            bc=i-ac
            if ac<ca and t<=qa+c and sa+xa<=ba:
                key=(ac+1,sa+xa);nd[key]=min(nd.get(key,10**9),sb)
            if bc<cb and t<=qb+c and sb+xb<=bb:
                key=(ac,sa);nd[key]=min(nd.get(key,10**9),sb+xb)
        dp=nd
        if not dp:return False
    return bool(dp)

def census(c,e):
    return [(ta,tb,fa,fb) for ta in range(3+e) for tb in range(ta+1)
        if ta+tb<=2+e for fa in range(10+e-ta-tb)
        for fb in range(10+e-ta-tb-fa)
        if ta+fa<=c and tb+fb<=c and feasible_relaxation(c,e,ta,tb,fa,fb)]

def mindeg(t):
    d=3
    while C(d,2)<t:d+=1
    return d

@lru_cache(None)
def loss(n,r,k,s,d,q,b):
    assert 0<r<=n and 0<=s<=k and 0<=q<=min(k,d) and d-q<=n-1
    return F(r,n)*sum((F(C(q,a)*C(k-q,s-a)*C(d-q,j)*C(n-1-d+q,r-1-j),
        C(k,s)*C(n-1,r-1)) for a in range(min(q,s)+1)
        for j in range(max(0,b-a),min(d-q,r-1)+1)),F(0))

def worst_loss(n,r,k,s,d,b=None):
    if b is None:b=d-1
    return max(loss(n,r,k,s,d,q,b) for q in range(max(0,d-n+1),min(k,d)+1))

def plain_loss(h,s,d):
    return F(s,h)*F(C(h-1-d,s-1-d)+d*C(h-1-d,s-d),C(h-1,s-1))

def avail(n,r):return F((n-r)*(n-r-1),n*(n-1))

def anchor_safe(ds,d,r):
    h=len(ds);n=h-d-1;out=list(ds);out.remove(d);out=sorted(out)[:n]
    losses=[worst_loss(n,r,d,d-2,a) for a in range(3,max(ds)+1)]
    assert all(x>=y for x,y in zip(losses,losses[1:]))
    p=min(F(2,d*(d-1)),avail(n,r),F(2*(n-r),d*n),F(2,d),F(n-r,n))
    return F(d-1+r)+p-sum(worst_loss(n,r,d,d-2,a) for a in out)

def mixture41():
    n,rA,rB,w=35,22,21,F(3,10)
    ds=[mindeg(t) for t in range(2,41)];ds.remove(3)
    triples=sorted(set(combinations([d for d in ds if d>=4],3)))
    probs=[(avail(n,rA),avail(n,rB)),(F(2*(n-rA),3*n),F(0)),(F(1,3),F(0)),(F(n-rA,n),F(n-rB,n)),(F(2,3),F(0))]
    penalties={d:max((1-w)*loss(n,rA,3,1,d,q,d-1)+w*loss(n,rB,3,3,d,q,d-1)
        for q in range(min(3,d)+1)) for d in range(3,max(ds)+1)}
    worst=None
    for cl in triples:
        out=list(ds)
        for d in cl:out.remove(d)
        bad=min(F(1),sum(F(C(n-(d-3),rB-(d-3)),C(n,rB)) for d in cl))
        L=sum(penalties[d] for d in out)
        for pA,pB in probs:
            v=(1-w)*(2+rA+pA)+w*(3+rB+pB-bad)-L
            worst=v if worst is None else min(worst,v)
            assert v>20,(cl,pA,pB,v)
    print("z41 K4 mixtures",len(triples)*len(probs),"minimum margin",worst-20)

def other41():
    ds=[mindeg(t) for t in range(2,41)]
    ds.remove(3);ds.append(4)
    for d in (4,5):
        val=anchor_safe(ds,d,21)
        print("z41 anchor",d,"margin",val-20);assert val>20
        ds.remove(d);ds.append(d+1)
    val=max(F(s)+avail(39,s)-sum(plain_loss(39,s,d) for d in ds) for s in range(21,40))
    print("z41 no first three anchors margin",val-20);assert val>20

def main():
    for e,lo,hi in ((0,11,20),(1,18,20)):
        for c in range(lo,hi+1):assert not census(c,e),(c,e,census(c,e))
        print("balanced closure e=",e,"c=",lo,"..",hi)
    for e in (0,1):print("relaxation survivor counts",e,[(c,len(census(c,e))) for c in range(5,21)])
    mixture41();other41();print("PASS exact cut and mixture arithmetic")

if __name__=="__main__":main()
