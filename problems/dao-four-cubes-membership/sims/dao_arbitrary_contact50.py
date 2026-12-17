#!/usr/bin/env python3
"""Exact scalar certificate for smooth quartic coefficients of arbitrary contact.
Geometric premises are proved in quartic-arbitrary-contact-agent50.md.
All costs are integers, BMY penalties in eighths.
"""
from functools import lru_cache
from itertools import product
from collections import Counter


def penalty(k):
    return 351 if k == 2 else 648 if k == 3 else 8*(33*k-36)


def choose2(n):
    return n*(n-1)//2


def ceildiv(a,b):
    return -((-a)//b)


@lru_cache(None)
def profiles(n=16,lo=2):
    return [()]+[(k,)+p for k in range(lo,n+1) for p in profiles(n-k,k)]


P=[(p,sum(p),len(p),sum(map(penalty,p))) for p in profiles()]


def coarse():
    compressed={}
    for p,b,t,c in P:
        compressed[b,t]=min(compressed.get((b,t),10**9),c)
    Q=[(b,t,c) for (b,t),c in compressed.items()]
    lanes={}
    for d in range(17):
        for h in range(max(d,1)):
            W,H=(h+1)//2,h//2
            for l in range(17):
                sig=25-2*d+h; w=l+2*d-16
                if sig<l or (sig-l)%3:
                    continue
                for a,b in product(Q,repeat=2):
                    if l>16-max(a[0],b[0]):
                        continue
                    if min(2*w+2*x[0]-x[1] for x in (a,b))<4*W:
                        continue
                    if sum(max(0,16-x[0]-l-4*H) for x in (a,b))>choose2(d-h):
                        continue
                    if d==0 and (l!=16 or a[1] or b[1]):
                        continue
                    cost=a[2]+b[2]; key=(d,l,h)
                    lanes[key]=min(lanes.get(key,10**9),cost)
    by_d={d:[(k,v) for k,v in lanes.items() if k[0]==d] for d in range(17)}
    count=Counter(); triples15=[]; budgets={}; singular=[]
    for d in range(17):
        for e in range(d,17-d):
            for f in range(e,17-d-e):
                for (k,v),(j,w),(i,z) in product(by_d[d],by_d[e],by_d[f]):
                    tr=(k,j,i)
                    if sum(x[1] for x in tr)>24:
                        continue
                    m=3*sum(sorted(25-2*x[0]+x[2] for x in tr)[-2:])
                    cap=2976*8-27*8*m
                    if v+w+z>cap:
                        continue
                    if sum(x[1] for x in tr)<=18:
                        singular.append((tr,v+w+z,cap))
                        assert v+w+z+54*8>cap,(tr,v+w+z,cap)
                    total=d+e+f
                    count[total]+=1
                    assert total>=15,tr
                    if total==15:
                        assert all(x[2]==0 for x in tr),tr
                        triples15.append((tuple(x[:2] for x in tr),cap))
                        for x,other in ((k,w+z),(j,v+z),(i,v+w)):
                            key=x[:2]
                            budgets[key]=max(budgets.get(key,-1),cap-other)
    assert count[15] and count[16]
    assert len(singular)==1,singular
    print('Singular coefficient cap 18:',len(singular),'coarse lane before penalty 54; zero afterward')
    print('Coarse:',len(Q),'contact profiles;',len(lanes),'lanes;',dict(sorted(count.items())))
    return triples15,budgets


@lru_cache(None)
def pair_profile(d,l):
    w=l+2*d-16
    if w%3:
        return []
    out=[]
    for p,b,t,c in P:
        if l>16-b or 2*w+2*b-t<0:
            continue
        if d==0 and (l!=16 or t):
            continue
        if sum(k>2 for k in p)>min(d,4):
            continue
        S=4*w//3+b
        if S<0:
            continue
        out.append((p,b,t,c,S,max(0,16-b-l)))
    return out


@lru_cache(None)
def contact_mult(U,V,k):
    out=[]
    def rec(seq,left,limit):
        if len(seq)==k:
            x,y=U-sum(seq),V-sum(seq)
            if seq[-1]==0 and (x or y):
                return
            if int(x>0)+int(y>0)>seq[-1]:
                return
            out.append((tuple(seq),x,y))
            return
        for m in range(0,min(left,limit)+1):
            if not seq and m==0:
                continue
            rec(seq+[m],left-m,m)
    rec([],min(U,V),min(U,V))
    return out


@lru_cache(None)
def tangent_models(S,d,k):
    out={}
    for beta in range(k%2,S+1,2):
        for gamma in range(k%2,S+1,2):
            ni,nj=(k+3*beta)//2,(k+3*gamma)//2
            if ni>4*d or nj>4*d:
                continue
            if beta==gamma==0:
                if k%2==0 and 1<=k//2-1<=4:
                    e=k//2-1
                    out[(0,0,e,e,1)]=0
                continue
            if beta==0 or gamma==0:
                continue
            for e,f in product(range(1,5),repeat=2):
                if not ((e==f and e<=k) or (min(e,f)==k)):
                    continue
                U=e+(beta-k+2)//2; V=gamma
                UU=beta; VV=f+(gamma-k+2)//2
                if min(U,V,UU,VV)<=0:
                    continue
                for a,b in product(contact_mult(U,V,k),contact_mult(UU,VV,k)):
                    m=ceildiv(1+3*min(a[0][0],b[0][0]),2)
                    if m>min(d,ni,nj):
                        continue
                    I=sum(x*y for x,y in zip(a[0],b[0]))+min(a[1],b[1])+min(a[2],b[2])
                    lb=max(choose2(m),ceildiv(3*I-beta-gamma-k+2+2*m,4))
                    gain=3*(beta+gamma)//2-2*lb
                    key=(beta,gamma,e,f,m)
                    out[key]=max(gain,out.get(key,gain))
    return list(out.items())


@lru_cache(None)
def pair_gain(d,l,p):
    b=sum(p); w=l+2*d-16; S=4*w//3+b
    if S<0:
        return {}
    dp={(0,0,0,0,0):0}
    for k in p:
        models=tangent_models(S,d,k)
        if k==2:
            models=models+[((0,0,0,0,0),0)]
        nxt={}
        for a,g in dp.items():
            for c,h in models:
                z=tuple(x+y for x,y in zip(a,c))
                if max(z[:2])>S or max(z[2:4])>4 or z[4]>d:
                    continue
                nxt[z]=max(g+h,nxt.get(z,g+h))
        dp=nxt
        if not dp:
            break
    out={}
    for (b,g,e,f,m),v in dp.items():
        if (S-b)%4 or (S-g)%4:
            continue
        out[m]=max(v,out.get(m,v))
    return out


def fine(triples,budgets):
    feasible={}
    for (d,l),cap in sorted(budgets.items()):
        pp=sorted(pair_profile(d,l),key=lambda p:p[3])
        for a in pp:
            for b in pp:
                cost=a[3]+b[3]
                if cost>min(cap,feasible.get((d,l),(10**10,))[0]-1):
                    break
                if a[5]+b[5]>choose2(d):
                    continue
                ga,gb=pair_gain(d,l,a[0]),pair_gain(d,l,b[0])
                base2=16*d-64+a[1]+b[1]+4*l
                if any(m+n<=d and base2-g-h<=2*choose2(d)
                       for m,g in ga.items() for n,h in gb.items()):
                    feasible[d,l]=(cost,a[0],b[0])
    survivors=[(tr,cap) for tr,cap in triples if all(x in feasible for x in tr)
               and sum(feasible[x][0] for x in tr)<=cap]
    assert not survivors,survivors
    print('Fine:',len(budgets),'candidate lanes;',len(triples),'compressed triples;',
          len(survivors),'survivors')


if __name__=='__main__':
    triples,budgets=coarse()
    fine(triples,budgets)
    # delta=16, contact excess=16, h>=3; then h<=2 remaining.
    assert 27*2*46+32*16>2976
    # only ordinary contacts, or at least one order-three contact and no higher.
    assert 27*2*43*8+351*16>2976*8
    assert 27*2*44*8+648*8>2976*8
    # unique quadruple line, at most four order-four contacts.
    assert 27*2*45*8+4*96*8+4*351>2976*8
    print('PASS: smooth arbitrary-contact scalar lanes excluded under geometric premises')
