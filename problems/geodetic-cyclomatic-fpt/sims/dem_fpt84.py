"""Exact weighted distance-edge-monitoring optimizer and exhaustive regression."""
from itertools import combinations
from random import Random
from math import inf
from geodetic_core84 import distances


def probe_masks(n,E):
    D=distances(n,E);M=[]
    for s in range(n):
        tight=[[] for _ in range(n)]
        for i,(u,v,w) in enumerate(E):
            if D[s][u]+w==D[s][v]:tight[v].append(i)
            elif D[s][v]+w==D[s][u]:tight[u].append(i)
        M.append(sum(1<<p[0] for p in tight if len(p)==1))
    return M


def optimize(n,E,cost,required=(),forbidden=()):
    R=set(required);F=set(forbidden)
    if R&F:return inf,set()
    M=probe_masks(n,E);allmask=(1<<len(E))-1
    initial=0
    for s in R:initial|=M[s]
    base=sum(cost[s] for s in R)
    if initial==allmask:return base,R
    best=(inf,set())
    seeds=[None] if R else [s for s in range(n) if s not in F]
    for s in seeds:
        C=R if s is None else {s};mask=initial if s is None else M[s]
        rem=[i for i in range(len(E)) if not mask>>i&1]
        assert len(rem)<=2*(len(E)-n+1)
        full=(1<<len(rem))-1;dp={0:(sum(cost[x] for x in C),frozenset(C))}
        for v in range(n):
            if v in C or v in F:continue
            a=sum(1<<j for j,i in enumerate(rem) if M[v]>>i&1)
            if not a:continue
            nxt=dp.copy()
            for k,(b,X) in dp.items():
                k2=k|a;b2=b+cost[v]
                if b2<nxt.get(k2,(inf,None))[0]:nxt[k2]=(b2,X|{v})
            dp=nxt
        if full in dp and dp[full][0]<best[0]:best=dp[full]
    return best


def oracle(n,E,cost,R,F):
    D=distances(n,E);M=[0]*n
    for i in range(len(E)):
        D2=distances(n,E,i)
        for s in range(n):
            if any(D2[s][t]>D[s][t] for t in range(n)):M[s]|=1<<i
    assert probe_masks(n,E)==M
    for z in M:assert len(E)-z.bit_count()<=2*(len(E)-n+1)
    best=inf
    for k in range(n+1):
        for S in combinations(range(n),k):
            if not R.issubset(S) or F.intersection(S):continue
            z=0
            for s in S:z|=M[s]
            if z==(1<<len(E))-1:best=min(best,sum(cost[s] for s in S))
    return best


def test(n,E,rng):
    if inf in distances(n,E)[0]:return False
    cost=[rng.randrange(8) for _ in range(n)]
    R={i for i in range(n) if rng.random()<.12}
    F={i for i in range(n) if rng.random()<.2}-R
    for W,A,B in [([1]*n,set(),set()),(cost,R,F)]:
        val,S=optimize(n,E,W,A,B)
        assert val==oracle(n,E,W,A,B),(n,E,W,A,B,val,S)
        if val<inf:
            assert A.issubset(S) and not B.intersection(S) and val==sum(W[s] for s in S)
            z=0;M=probe_masks(n,E)
            for s in S:z|=M[s]
            assert z==(1<<len(E))-1
    return True


if __name__=='__main__':
    rng=Random(8442);count=0
    for n in range(1,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            count+=test(n,[(*p,1) for i,p in enumerate(pairs) if mask>>i&1],rng)
    for _ in range(400):
        n=rng.randrange(3,10);pairs=list(combinations(range(n),2));rng.shuffle(pairs)
        E=[(*p,rng.randrange(1,8)) for p in pairs[:rng.randrange(n-1,min(len(pairs),n+5)+1)]]
        count+=test(n,E,rng)
    print({'connected_graphs':count,'exact_optimization_cases':2*count})
    print('PASS: independent edge-deletion oracle, missed-edge bound, exact weighted DEM optimizer')
