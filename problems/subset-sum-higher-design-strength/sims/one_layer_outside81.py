#!/usr/bin/env python3
"""Exact diagnostics for the one-layer complete-zero-fiber argument."""
from itertools import product
from math import gcd,prod
from random import Random
from high_prime_fiber81 import add,mul,prime


def bridge(ds,hd,p,k,b):
    G=list(product(*(range(d) for d in ds)))
    idx={x:i for i,x in enumerate(G)}
    n=len(G);zero=(0,)*len(ds);allowed=[x for x in G if x not in (zero,b)]
    E=list(product(range(p),repeat=hd));ei={x:i for i,x in enumerate(E)}
    qr=lambda x:tuple(a%p for a in x[:hd]);eds=(p,)*hd
    small=k-p;coeff=len(E)//p;sgn=(-1)**(k-1)
    qtarget=[ei[qr(x)] for x in G]
    dp=[[0]*n for _ in range(k+1)];dp[0][0]=1
    for y in allowed:
        perm=[idx[add(x,y,ds)] for x in G]
        for s in range(k,0,-1):
            prev=dp[s-1]
            for i,j in enumerate(perm):dp[s][j]+=prev[i]
    fibers={};tests=0
    for y in allowed:
        forced=[0]*n;raw=[0]*n;low=[0]*len(E)
        for i in range(1,k+1):
            iy=mul(i,y,ds)
            for a,x in enumerate(G):forced[idx[add(x,iy,ds)]]+=(-1)**(i-1)*dp[k-i][a]
            for j in range(k-i+1):raw[idx[add(iy,mul(j,b,ds),ds)]]+=1
        for i in range(1,small+1):
            for j in range(small-i+1):low[ei[add(mul(i,qr(y),eds),mul(j,qr(b),eds),eds)]]+=1
        val=[f-sgn*r+sgn*coeff*low[qtarget[a]] for a,(f,r) in enumerate(zip(forced,raw))]
        w=y[hd:]
        if w in fibers:assert val==fibers[w];tests+=n
        else:fibers[w]=val
    return tests


def arithmetic():
    checks=crt=low_count=0
    for p in range(5,501,2):
        if not prime(p):continue
        assert (2*p)//3+(p-2)//3<p
        T=(p-1)//2;k=2*p-1
        for e in range(3,p,2):
            assert (k+e-1)//e<p
            assert any(i%e==1 and i!=p for i in range(T+1,k-T+1))
            full=sum(2*p-i for i in range(1,k+1,e))-sum(2*p-i for i in range(e-1,k+1,e))
            cut=full-p*(p%e==1)+p*(p%e==e-1)
            assert 0<abs(cut)<3*p
            if p%e==1:assert full==2*((p-1)//e)*(e-2)+1
            checks+=1
        for D in range(3,502,2):
            if D%p:assert any(gcd(c,D)==gcd(c+p,D)==1 for c in range(D));crt+=1
    for p in range(3,102,2):
        if not prime(p):continue
        for b in (0,1):
            for r in range(1,p+1):
                for T in range(p):
                    R=[0]*p
                    for i in range(1,min(r,p-1)+1):
                        inv=pow(i,-1,p)
                        for j in range(r-i+1):R[(T-j*b)*inv%p]+=1
                    if len(set(R))==1:assert b==1 and r==p-1 and T==(p-1)//2
                    low_count+=1
    return checks,crt,low_count


def resonance(ds,pmax):
    G=list(product(*(range(d) for d in ds)));ids={x:i for i,x in enumerate(G)};m=len(G)
    addtab=[[ids[add(x,y,ds)] for y in G] for x in G]
    mult=[[ids[mul(i,x,ds)] for x in G] for i in range(max(2*pmax,m)+1)]
    directions=([b for b in range(1,m) if gcd(b,m)==b] if len(ds)==1 else list(range(1,m)))
    profiles=div_surv=raw_surv=coset_checks=0
    for p in range(5,pmax+1,2):
        if not prime(p) or m%p==0:continue
        k=2*p-1;T=(p-1)//2
        for b in directions:
            D=next(i for i in range(1,m+1) if mult[i][b]==0);B={mult[i][b] for i in range(D)}
            S=[[0]*m for _ in range(m)]
            for i in range(1,k+1):
                if i==p:continue
                for j in range(k-i+1):
                    jb=mult[j][b]
                    for w,iw in enumerate(mult[i]):S[addtab[iw][jb]][w]+=1
            for t in range(m):
                if t in B:continue
                profiles+=1
                e=next(i for i in range(1,m+1) if mult[i][t] in B)
                for a in range(1,e):
                    if gcd(a,e)!=1:continue
                    vals=[S[t][addtab[mult[a][t]][u]] for u in B]
                    assert max(vals)-min(vals)<p
                    coset_checks+=1
                if any(S[t][w]%p for w in range(m) if w not in (0,b)):continue
                div_surv+=1
                R=[[0]*p for _ in range(m)]
                for i in range(1,k+1):
                    if i==p:continue
                    inv=pow(i,-1,p)
                    for j in range(k-i+1):
                        v=(T-j)*inv%p;jb=mult[j][b]
                        for w,iw in enumerate(mult[i]):
                            if addtab[iw][jb]==t:R[w][v]+=1
                unif=all(len({R[w][v] for v in range(p) if (v,w) not in ((0,0),(1,b))})==1 for w in range(m))
                raw_surv+=unif
                assert not unif,(ds,p,b,t)
    return profiles,coset_checks,div_surv,raw_surv


if __name__=='__main__':
    rng=Random(81);tests=profiles=0
    for ds,hd,p in [((5,7),1,5),((7,5),1,7),((25,3),1,5),((5,5,3),2,5),((9,5),1,3),((3,3,5),2,3)]:
        for _ in range(4):
            k=rng.randrange(p+1,min(2*p,(prod(ds)-3)//2)+1)
            b=tuple(rng.randrange(d) for d in ds)
            if not any(b):b=(1,)+b[1:]
            tests+=bridge(ds,hd,p,k,b);profiles+=1
    print('full integer DP correction contrasts:',tests,'across',profiles,'profiles')
    print('arithmetic, CRT, complete low raw cases:',arithmetic())
    totals=[0]*4
    groups=[(m,) for m in range(3,42,2)]+[(3,3),(3,9),(5,5),(3,3,3)]
    for ds in groups:totals=[a+b for a,b in zip(totals,resonance(ds,43))]
    print('resonant profiles, coset bounds, divisibility survivors, raw survivors:',tuple(totals),'across',len(groups),'groups')
