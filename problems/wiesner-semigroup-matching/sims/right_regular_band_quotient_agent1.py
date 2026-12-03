#!/usr/bin/env python3
"""Finite diagnostics for essential-support quotient embedding and rank products."""
from itertools import permutations
from random import Random
from right_regular_band_agent1 import close,word_mul,overwrite_mul,extensive_mul

def check(S,mul):
    n=len(S); ix={x:i for i,x in enumerate(S)}; P=[[ix[mul(a,b)] for b in S] for a in S]
    keys=[tuple(P[i][j]==j for j in range(n)) for i in range(n)]
    reps={}
    for i,k in enumerate(keys):reps.setdefault(k,i)
    sp=[reps[k] for k in keys]; R=tuple(reps.values());fib={t:[i for i in range(n) if sp[i]==t] for t in R}
    down={t:{i for i in range(n) if P[i][t]==t} for t in R}
    ess=set();ident=False
    for a in range(n):
        for b in range(a+1,n):
            dis={t for t in R if P[a][t]!=P[b][t]}
            if not dis:ident=True
            ess.update(t for t in dis if not any(t!=u and t in down[u] for u in dis))
    Q=sorted(ess)
    signatures=[frozenset(t for t in Q if i not in down[t]) for i in range(n)]
    tuples=[tuple(P[i][t] for t in Q) for i in range(n)]
    if not ident:assert len(set(tuples))==n
    for t in Q:
        assert all((P[i][t]==t)==(i in down[t]) for i in range(n))
        for a in range(n):
            for b in range(n):
                assert P[P[a][b]][t]==P[P[P[a][t]][P[b][t]]][t]
    ranks=0
    for c in R:
        for d in R:
            if c==d:continue
            j=sp[P[c][d]]
            rcd=len({P[x][d] for x in fib[c]});rdc=len({P[y][c] for y in fib[d]})
            assert len(fib[j])>=rcd*rdc
            ranks+=1
    for x in range(n):
        if ident:break
        candidates=[y for y in range(n) if not signatures[x]&signatures[y]]
        assert len({P[y][x] for y in candidates})==len(candidates)
        for y in candidates:assert signatures[P[y][x]]==signatures[x]|signatures[y]
    return len(Q),ranks,int(not ident)

def main():
    rng=Random(20261203);cases=0;rankchecks=0;injective=0;maxq=0
    for mode in ('word','overwrite','idempotent extensive'):
        for _ in range(500):
            d=rng.randrange(2,6);ng=rng.randrange(2,8)
            if mode=='word':
                pool=[w for j in range(1,d+1) for w in permutations(range(d),j)]
                G=[rng.choice(pool) for _ in range(ng)];mul=word_mul
            elif mode=='overwrite':
                G=[tuple(rng.randrange(3) if rng.random()<.6 else 0 for _ in range(d)) for _ in range(ng)]
                mul=overwrite_mul
            else:
                G=[]
                for _ in range(ng):
                    fixes={i for i in range(d) if rng.random()<.45}|{d-1}
                    G.append(tuple(i if i in fixes else rng.choice([j for j in fixes if j>i]) for i in range(d)))
                mul=extensive_mul
            S=close(G,mul,70)
            if S is None or len(S)<2:continue
            if mode=='idempotent extensive' and any(mul(x,x)!=x for x in S):continue
            q,r,i=check(S,mul);cases+=1;rankchecks+=r;injective+=i;maxq=max(maxq,q)
    print('PASS bands',cases,'rank products',rankchecks,'injective quotient embeddings',injective,'max essential',maxq)

if __name__=='__main__':main()
