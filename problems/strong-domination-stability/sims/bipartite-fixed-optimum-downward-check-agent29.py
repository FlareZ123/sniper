#!/usr/bin/env python3
"""Direct residual-coverage checks for the fixed-g Set Cover reduction."""
from itertools import combinations
from functools import lru_cache
import random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length()-1
        mask ^= bit


def direct_leq(adj, removed, bound):
    live = ((1<<len(adj))-1) & ~removed
    deg = [(x & live).bit_count() for x in adj]
    cov = {v: (1<<v) | sum(1<<u for u in bits(adj[v] & live) if deg[v]>=deg[u])
           for v in bits(live)}
    mandatory = [v for v in cov if not any(deg[u]>=deg[v] for u in bits(adj[v]&live))]
    if len(mandatory)>bound:
        return False
    left = live
    for v in mandatory:
        left &= ~cov[v]
    opts = {u: tuple(v for v in cov if cov[v]>>u&1) for u in bits(left)}
    @lru_cache(None)
    def go(left,k):
        if not left:
            return True
        if not k:
            return False
        u=min(bits(left),key=lambda u:len(opts[u]))
        return any(go(left & ~cov[v],k-1) for v in opts[u])
    return go(left,bound-len(mandatory))


def build(sets, m, g):
    h=len(sets); K=h+2; r=K+1; a=m*r+g-1
    assert m>=2 and all(s != (1<<m)-1 for s in sets)
    assert all(any(s>>i&1 for s in sets) for i in range(m))
    u,w=0,1; guards=list(range(g-1)); groups=[list(range(g-1+i*r,g-1+(i+1)*r)) for i in range(m)]
    adj=[0]*a
    def add(neighbors):
        v=len(adj); adj.append(0)
        for x in neighbors:
            adj[x] |= 1<<v; adj[v] |= 1<<x
        return v
    v=add(range(a))
    setverts=[add([u,w]+[x for i in bits(s) for x in groups[i]]) for s in sets]
    fillers=[]
    for i,grp in enumerate(groups):
        f=a-1-sum(s>>i&1 for s in sets)
        assert f>=0
        fillers.append([add([u,w]+grp) for _ in range(f)])
    padding=[add([u,w]) for _ in range(a+K+1)]
    uprivate=[add([u]) for _ in range(K+g)]
    c=add([w])
    private={z:[add([z]) for _ in range(a+K+1)] for z in guards[2:]}
    assert all(adj[x].bit_count()==a for grp in groups for x in grp)
    return adj,a,K,guards,groups,v,setverts,fillers,padding,uprivate,c,private


def predicted(data,T):
    adj,a,K,guards,groups,v,setverts,fillers,padding,uprivate,c,private=data
    u,w=guards[:2]
    if not (T>>w&1 and T>>c&1) or T>>v&1 or any(T>>z&1 for z in guards if z!=w):
        return False
    dA=(T&((1<<a)-1)).bit_count()
    return all((adj[grp[0]]&T).bit_count()>=dA for grp in groups)


def check_instance(sets,m,g,rng,stats):
    data=build(sets,m,g)
    adj,a,K,guards,groups,v,setverts,fillers,padding,uprivate,c,private=data
    n=len(adj); w=guards[1]; base=(1<<w)|(1<<c)
    assert direct_leq(adj,0,g) and not direct_leq(adj,0,g-1)
    stats['instances']+=1
    # Every set selection, including noncovers, checked directly.
    best=K+1; optimum=K+1
    for mask in range(1<<len(sets)):
        union=0; T=base
        for j in bits(mask):
            union |= sets[j]; T |= 1<<setverts[j]
        ok=union==(1<<m)-1
        actual=direct_leq(adj,T,g-1)
        assert actual==ok==predicted(data,T)
        if ok:
            best=min(best,T.bit_count()); optimum=min(optimum,mask.bit_count())
        stats['canonical']+=1
    assert best==optimum+2
    # Mixed random and adversarial residuals, including deliberate deletion
    # of guards, the escape vertex, selected element copies, and singleton fillers.
    for trial in range(120):
        if trial<40:
            T=sum(1<<x for x in rng.sample(range(n),rng.randrange(K+1)))
        elif trial<80:
            T=base
            pool=[x for x in range(n) if not T>>x&1]
            for x in rng.sample(pool,rng.randrange(K-1)):
                T |= 1<<x
        else:
            T=base
            pool=setverts+[rng.choice(f) for f in fillers]+[v]+guards[::2]+[rng.choice(grp) for grp in groups]
            pool=list(set(x for x in pool if not T>>x&1))
            for x in rng.sample(pool,min(len(pool),rng.randrange(K-1))):
                T |= 1<<x
        assert T.bit_count()<=K
        actual=direct_leq(adj,T,g-1)
        assert actual==predicted(data,T),(g,sets,m,T,actual)
        if actual:
            assert T.bit_count()>=optimum+2
            stats['positive_mixed']+=1
        stats['mixed']+=1
    stats['max_order']=max(stats['max_order'],n)


def main():
    rng=random.Random(20261201); stats=dict(instances=0,canonical=0,mixed=0,positive_mixed=0,max_order=0)
    # All proper nonempty set types for 2 or 3 elements, every covering family.
    for m in (2,3):
        types=list(range(1,(1<<m)-1))
        for fam in range(1,1<<len(types)):
            sets=[types[i] for i in bits(fam)]
            union=0
            for s in sets: union|=s
            if union!=(1<<m)-1: continue
            for g in (3,4,5):
                check_instance(sets,m,g,rng,stats)
    # Random 4-6 element systems, with proper sets, and higher fixed g.
    for _ in range(70):
        m=rng.randrange(4,7); h=rng.randrange(2,8)
        sets=[rng.randrange(1,(1<<m)-1) for _ in range(h)]
        union=0
        for s in sets: union|=s
        if union!=(1<<m)-1: continue
        check_instance(sets,m,rng.randrange(3,8),rng,stats)
    print(stats,flush=True)


if __name__=='__main__':
    main()
