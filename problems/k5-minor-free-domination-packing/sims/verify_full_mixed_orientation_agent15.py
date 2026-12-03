#!/usr/bin/env python3
"""Exact diagnostics for the full loopless 2-orientable mixed quotient theorem."""
from functools import lru_cache
from itertools import combinations
import random
try:
    from verify_mixed_blocks_agent15 import blocks,qval,orientable
except ImportError:
    from verify_mixed_blocks import blocks,qval,orientable


def matching_prioritize_light(n,H1):
    adj=[set() for _ in range(n)]; d=[0]*n
    for u,v in H1:
        adj[u].add(v);adj[v].add(u);d[u]+=1;d[v]+=1
    @lru_cache(None)
    def rec(U):
        if not U: return (0,0,())
        u=(U&-U).bit_length()-1;V=U^(1<<u)
        best=rec(V)
        for v in adj[u]:
            if not(V>>v&1):continue
            a,b,M=rec(V^(1<<v)); z=(a+1,b+(d[u]==1)+(d[v]==1),M+((u,v),))
            if z[:2]>best[:2]:best=z
        return best
    return rec((1<<n)-1)[2],adj,d


def base_bound(n,H1,H2,q,p):
    """Check every quantitative bound in the irreducible leaf argument."""
    M,adj,d=matching_prioritize_light(n,H1); nu=len(M)
    d2=[0]*n
    for u,v in H2:d2[u]+=1;d2[v]+=1
    if not all(d):return None
    if any(d[u]==1 and d2[u]>=2 for u in range(n)):return None
    mate={u:v for a,b in M for u,v in [(a,b),(b,a)]}
    U=set(range(n))-mate.keys(); Ul={u for u in U if d[u]==1}
    S={next(iter(adj[u])) for u in Ul}; k=len(S)
    L={u for u in range(n) if d[u]==1 and adj[u]&S}
    assert len(L)==len(Ul)+k and all(mate[s] in L for s in S)
    B={u for u in U-Ul if len(adj[u])==1 and not (adj[u]&S) and d2[u]>0}
    G=U-Ul-B; R=set(range(n))-S-L
    assert G|B<=R and all(not(adj[u]&L) for u in G|B)
    h=mLR=mRR=mS=mLB=mBB=0
    for u,v in H2:
        if u in S or v in S:mS+=1
        elif u in L and v in L:h+=1
        elif u in R and v in R:
            mRR+=1;mBB+=u in B and v in B
        else:
            assert (u in L and v in R) or (v in L and u in R)
            mLR+=1;mLB+=u in B or v in B
    assert 2*h+mLR<=len(L)<=2*len(Ul)
    assert p>=nu+len(G)+len(B)
    assert p>=len(H1)-n+h
    # q >= nu+ul+3ug/8+ub/4-h-mLR/2+mLB/4-mRR/4+mBB/8
    q8=8*(nu+len(Ul)-h)+3*len(G)+2*len(B)-4*mLR+2*mLB-2*mRR+mBB
    assert 8*q>=q8,(n,H1,H2,q,q8)
    delta=3*q+2*p-n-len(H1)+len(H2)
    slack8=8*len(Ul)+len(G)-2*len(B)-8*h-4*mLR+2*mRR+8*mS+6*mLB+3*mBB
    assert 8*delta>=slack8>=len(G),(n,H1,H2,delta,slack8)
    return len(Ul),len(B),h


def main():
    rng=random.Random(151206); tested=base=light=heavy=pairs=0
    mins=None
    for trial in range(2200):
        n=rng.randint(2,8)
        H1=[];H2=[]
        # Half generated with a prescribed small core plus single-neighbor leaves,
        # so the light/parallel-heavy unmatched cases receive substantial coverage.
        if trial%2:
            core=rng.randint(1,n)
            for u,v in combinations(range(core),2):
                if rng.random()<.58:H1.extend([(u,v)]*rng.choices([1,2,3],[8,2,1])[0])
            for u in range(core,n):
                v=rng.randrange(core);H1.extend([(v,u)]*rng.choices([1,2,3],[8,3,1])[0])
        else:
            p=rng.uniform(.10,.60)
            for u,v in combinations(range(n),2):
                if rng.random()<p:H1.extend([(u,v)]*rng.choices([1,2,3],[8,2,1])[0])
        # Sparse type-2 samples, including matchings, plus denser samples.
        if trial%3==0:
            a=list(range(n));rng.shuffle(a);H2=[tuple(sorted((u,v))) for u,v in zip(a[::2],a[1::2]) if rng.random()<.85]
        else:
            p=rng.uniform(.05,.45)
            for u,v in combinations(range(n),2):
                if rng.random()<p:H2.extend([(u,v)]*rng.choices([1,2],[9,1])[0])
        if not orientable(n,H1):continue
        if len({v for e in H1+H2 for v in e})<n:continue
        q,_=qval(n,H1,H2); p=blocks(range(n),H1,H2)
        delta=3*q+2*p-n-len(H1)+len(H2)
        assert delta>=0,(n,H1,H2,q,p,delta)
        tested+=1;mins=delta if mins is None else min(mins,delta)
        out=base_bound(n,H1,H2,q,p)
        if out is not None:
            base+=1;light+=out[0]>0;heavy+=out[1]>0;pairs+=out[2]>0
    print(f'PASS {tested} full loopless orientable multigraphs, min Delta={mins}; {base} irreducible bound checks; light={light}, heavy={heavy}, leaf-pair={pairs}')
if __name__=='__main__':main()
