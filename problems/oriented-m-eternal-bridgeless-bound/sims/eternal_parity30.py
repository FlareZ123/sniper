#!/usr/bin/env python3
"""Independent exact directed-state solver for cycle bouquets and odd-petal coronas."""
from itertools import combinations
from functools import lru_cache

def arcs_for_blocks(core, petals):
    n=core; arcs=[]
    if core>=3: arcs.extend((i,(i+1)%core) for i in range(core))
    for i, lengths in enumerate(petals):
        for p in lengths:
            path=[i]+list(range(n,n+p))+[i]; n+=p
            arcs.extend(zip(path,path[1:]))
    return n,arcs

def win(n, arcs, k):
    f=[1<<i for i in range(n)]
    for u,v in arcs: f[u]|=1<<v
    full=(1<<n)-1
    S=[]
    for occ in combinations(range(n),k):
        cov=0; a=0
        for i in occ: cov|=f[i];a|=1<<i
        if cov==full: S.append(a)
    ind={a:i for i,a in enumerate(S)}; T=[]
    for a in S:
        opts=[f[i] for i in range(n) if (a>>i)&1]
        opts.sort(key=int.bit_count)
        dest=set()
        def visit(j,b):
            if j==k:
                if b in ind: dest.add(ind[b])
                return
            c=opts[j]&~b
            while c:
                d=c&-c;c-=d;visit(j+1,b|d)
        visit(0,0)
        T.append(dest)
    alive=set(range(len(S))); rounds=0
    while True:
        keep=set()
        for i in alive:
            cov=S[i]
            for j in T[i]&alive: cov|=S[j]
            if cov==full: keep.add(i)
        rounds+=1
        if keep==alive: return len(alive),len(S),rounds
        alive=keep

def bouquet_formula(p):
    q=sum(x//2 for x in p)
    return q+1+(len(p)>1 and any(x%2 for x in p))

def check(core,petals,k):
    n,a=arcs_for_blocks(core,petals)
    # monotonicity in guard count follows from larger sets containing winning sets,
    # but checking all smaller k directly avoids using it here.
    for j in range(k):
        assert win(n,a,j)[0]==0,(core,petals,k,j)
    got=win(n,a,k); assert got[0],(core,petals,k,got)
    print(core,petals,n,k,got,flush=True)

if __name__=='__main__':
    from itertools import combinations_with_replacement
    for count in range(1,5):
        for p in combinations_with_replacement(range(2,8),count):
            if sum(p)+1<=13: check(1,[p],bouquet_formula(p))
    for t,petals in [(3,[(2,),(2,),(4,)]),(3,[(2,),(4,),(4,)]),(3,[(2,2),(2,),(2,)]),(4,[(2,),(2,),(2,),(2,)]),(4,[(2,),(2,),(2,),(4,)])]:
        check(t,petals,sum(sum(p//2 for p in P) for P in petals)+(t+1)//2+1)
    print('PASS',flush=True)
