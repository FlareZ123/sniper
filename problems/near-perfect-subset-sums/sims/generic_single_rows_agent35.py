#!/usr/bin/env python3
"""Exact diagnostics for single-row generic-extra incidence and packing."""
from itertools import combinations
from math import comb
from random import Random

def subset_data(E,p):
    out=[]; seen=set()
    for k in range(len(E)+1):
        for T in combinations(range(len(E)),k):
            v=sum(E[i] for i in T)%p
            if (k,v) in seen: return None
            seen.add((k,v)); out.append((k,v))
    return out

def rows(p,E,s):
    data=subset_data(E,p); assert data is not None
    M=len(data); good=[]; allrows=[]
    for y in range(p):
        q=[0]*p; support=[]
        for k,t in data:
            x=(y-t)*pow(s-k,-1,p)%p
            q[x]+=(-1)**k; support.append(x)
        assert sum(q)==0 and all(q[e]==0 for e in E)
        if len(set(support))==M:
            assert sum(v==1 for v in q)==sum(v==-1 for v in q)==M//2
            good.append((y,set(support)))
        allrows.append(q)
    H=(M*M-comb(2*len(E),len(E)))//2
    assert len(good)>=p-H
    assert all(sum(x in S for _,S in good)<=M for x in range(p))
    used=set(); take=[]
    for y,S in good:
        if not (used&S):
            take.append(y); used|=S
    assert len(take)*(1+M*(M-1))>=len(good)
    assert len(used)==M*len(take)
    assert all(sum(q[x] for q in allrows)==0 for x in range(p))
    return allrows,len(good),len(take)

def direct_incidence(p,E,c,b,s,B):
    m=c*p+len(E); r=b*p+s
    labels=list(range(p))*c+list(E)
    bits=m+1; mod=(1<<(p*bits))-1; mask=(1<<bits)-1
    def rot(x,y):
        a=(x<<(y*bits)); return (a&mod)+(a>>(p*bits))
    # Exact packed radix DP: each coefficient < 2^m, hence no carry.
    F=[0]*(r+1); F[0]=1
    for n,x in enumerate(labels,1):
        for k in range(min(n,r),0,-1): F[k]+=rot(F[k-1],x)
    C=comb(m-1,r-1); assert C%p==0; C//=p
    lam=(-1)**(r-1+b)*comb(c-1,b)
    for x in range(p):
        G=[1]
        for k in range(1,r): G.append(F[k]-rot(G[-1],x))
        v=rot(G[-1],x)
        assert [(v>>(bits*y))&mask for y in range(p)]==[C+lam*B[y][x] for y in range(p)]
    return p*p

def main():
    rng=Random(3508); profiles=layers=inc=good=packed=0
    for p in (3,5,7,11,13,17,19,23,29,31):
        for j in range(1,min(4,p-2)+1):
            for E in combinations(range(p),j):
                if E[0]!=0 or subset_data(E,p) is None: continue
                profiles+=1
                for s in range(j+1,p):
                    B,g,L=rows(p,E,s);layers+=1;good+=g;packed+=L
                    if rng.randrange(200)==0 or (p<=5):
                        c=rng.choice([1,2,3,p,p+1]); b=rng.randrange(c)
                        inc+=direct_incidence(p,E,c,b,s,B)
    print('profiles',profiles,'layers',layers,'good rows',good,'packed rows',packed,'exact incidence entries',inc)

if __name__=='__main__':main()
