#!/usr/bin/env python3
"""Exact histogram and support-ideal formula checks for right regular bands."""
from collections import Counter
from itertools import permutations
from random import Random
import argparse

def close(gens,mul,cap=160):
    seen=set(gens); q=list(seen); i=0
    while i<len(q):
        x=q[i];i+=1
        for y in gens:
            z=mul(x,y)
            if z not in seen:
                seen.add(z);q.append(z)
                if len(q)>cap:return None
    return tuple(sorted(seen))

def word_mul(a,b):return tuple(x for x in a if x not in b)+b
def overwrite_mul(a,b):return tuple(y if y else x for x,y in zip(a,b))
def extensive_mul(a,b):return tuple(a[y] for y in b)
def overlap(a,b):return sum(min(v,b[k]) for k,v in a.items())
def removed(h,*v):
    h=h.copy()
    for z in v:
        h[z]-=1
        assert h[z]>=0
    return h

def check(S,mul):
    n=len(S)
    if n<2:return None
    ind={x:i for i,x in enumerate(S)}
    P=[[ind[mul(a,b)] for b in S] for a in S]
    for i in range(n):
        assert P[i][i]==i
    for i in range(n):
        for j in range(n):
            assert P[P[i][j]][i]==P[j][i]
    support_keys=[tuple(P[i][j]==j for j in range(n)) for i in range(n)]
    reps={}
    for i,k in enumerate(support_keys):reps.setdefault(k,i)
    rep=[reps[k] for k in support_keys]; R=tuple(reps.values())
    down={t:frozenset(i for i in range(n) if P[i][t]==t) for t in R}
    W={t:len(down[t]) for t in R}
    covers={t:[u for u in R if t!=u and t in down[u] and not any(v!=t and v!=u and t in down[v] and v in down[u] for v in R)] for t in R}
    mL=min((W[t] for t in R if len(covers[t])==1),default=n+1)
    mE=n+1
    hist=[Counter(row) for row in P]
    exact=[0,0,0,0];terminal_pairs=0
    for a in range(n):
        for b in range(a+1,n):
            D={i for i in range(n) if P[a][i]!=P[b][i]}
            M=overlap(hist[a],hist[b])
            w=overlap(removed(hist[a],P[a][b]),removed(hist[b],P[b][a]))
            s=overlap(removed(hist[a],P[a][a],P[a][b]),removed(hist[b],P[b][a],P[b][b]))
            exact=[max(u,v) for u,v in zip(exact,[M,n-len(D),w,s])]
            if not D:
                assert rep[a]==rep[b]
                assert M==n and w==s==n-2
                mE=0;continue
            maximal=[t for t in R if t in D and not any(u!=t and u in D and t in down[u] for u in R)]
            assert maximal
            for t in maximal:
                A,B=P[a][t],P[b][t]
                assert A!=B and P[A][t]==A and P[B][t]==B
                assert {i for i in range(n) if P[A][i]!=P[B][i]}==down[t]
                term=overlap(hist[A],hist[B]);assert term==n-W[t] and M<=term
                penalty=1 if P[A][B]==P[B][A] else 2
                tw=overlap(removed(hist[A],P[A][B]),removed(hist[B],P[B][A]))
                assert tw==n-W[t]-penalty and w<=tw
                if rep[A]==rep[B]:mE=min(mE,W[t])
                terminal_pairs+=1
    expected=[n-min(mL,mE)]*2+[max(n-1-mL,n-2-mE)]*2
    assert exact==expected,(n,exact,expected,mL,mE)
    return n,mL,mE,exact,terminal_pairs

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--rounds',type=int,default=300);args=ap.parse_args()
    for k in range(2,5):
        S=tuple(w for j in range(1,k+1) for w in permutations(range(k),j))
        F=lambda l:sum(len(tuple(permutations(range(l),j))) for j in range(1,l+1))
        res=check(S,word_mul);n,mL,mE,score,t=res
        assert mL==F(k-1) and mE==F(k-2)
        print('free rank',k,res,flush=True)
        res=check(((),)+S,word_mul);n,mL,mE,score,t=res
        assert mL==1+F(k-1) and mE==1+F(k-2)
        print('free monoid rank',k,res,flush=True)
    rng=Random(20261203);cases=0;total_pairs=0;term=0;advantage=0
    for mode in ('word','overwrite','idempotent extensive'):
        for _ in range(args.rounds):
            d=rng.randrange(2,6);ng=rng.randrange(2,8)
            if mode=='word':
                pool=[w for j in range(1,d+1) for w in permutations(range(d),j)]
                G=[rng.choice(pool) for _ in range(ng)];mul=word_mul
            elif mode=='overwrite':
                G=[tuple(rng.randrange(3) if rng.random()<.6 else 0 for _ in range(d)) for _ in range(ng)];mul=overwrite_mul
            else:
                G=[]
                for _ in range(ng):
                    fixes={i for i in range(d) if rng.random()<.45}|{d-1}
                    G.append(tuple(i if i in fixes else rng.choice([j for j in fixes if j>i]) for i in range(d)))
                mul=extensive_mul
            S=close(G,mul,70)
            if S is None or len(S)<2:continue
            if mode=='idempotent extensive' and any(mul(x,x)!=x for x in S):continue
            n,mL,mE,score,t=check(S,mul)
            cases+=1;total_pairs+=n*(n-1)//2;term+=t;advantage+=n-2-mE>n-1-mL
        print(mode,'cumulative cases',cases,'pairs',total_pairs,'terminal projections',term,'same-support improvement',advantage,flush=True)
    print('PASS',cases,total_pairs,term)
if __name__=='__main__':main()
