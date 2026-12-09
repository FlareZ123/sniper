#!/usr/bin/env python3
"""Seeded exact checks of the degree-two unequal-clique quotient criterion.

No numerical rank tolerance. The theorem is analytic; these checks stress
Hall deficiencies, matroid parallel classes, and disconnected pair deletions.
"""
from itertools import combinations
from random import Random
from collections import Counter

RNG = Random(202612091639)

def subsets(a):
    return range(1 << a)

def union_masks(rows, mask):
    ans = 0
    for i, row in enumerate(rows):
        if mask >> i & 1:
            ans |= row
    return ans

def deficiency(rows):
    a = len(rows)
    return [s.bit_count() - union_masks(rows,s).bit_count() for s in subsets(a)]

def hall(ns, nt, r):
    a = len(ns)
    return all(union_masks(ns,s).bit_count() + union_masks(nt,s).bit_count() >= s.bit_count()+r
               for s in range(1,1<<a))

def literal_rank(ns, nt, r, primes=(2,3)):
    a = len(ns); b = r+2; n = a+b
    defects = deficiency(ns)
    delta = max(defects)
    assert delta <= 2
    full = (1<<a)-1
    dm = [0]*(1<<a)
    for mask in subsets(a):
        s=mask
        while True:
            dm[mask] = max(dm[mask], defects[s])
            if s == 0: break
            s=(s-1)&mask
    R = full
    for mask in subsets(a):
        if defects[mask] == delta: R &= mask
    assert defects[R] == delta
    for u in range(a):
        assert (delta-dm[full^(1<<u)] == 1) == bool(R>>u&1)
    if delta == 2:
        classes=[]
        for u in range(a):
            if not R>>u&1: continue
            C = 0
            for v in range(a):
                if R>>v&1 and delta-dm[full&~((1<<u)|(1<<v))] == 1:
                    C |= 1<<v
            if C not in classes: classes.append(C)
        assert len(classes)>=2 and sum(c.bit_count() for c in classes)==R.bit_count()
        for C in classes:
            assert defects[R&~C]==1
            assert union_masks(nt,R&~C).bit_count()>=r+1
        for x,y in combinations(range(b),2):
            assert any(u!=v and (nt[u]>>x&1) and (nt[v]>>y&1)
                       and delta-dm[full&~((1<<u)|(1<<v))]==2
                       for u in range(a) for v in range(a))
    pairs=list(combinations(range(n),2)); index={p:i for i,p in enumerate(pairs)}
    def adjacent(u,v):
        return (u<a)==(v<a) or (nt[min(u,v)]>>(max(u,v)-a))&1
    def entries(u,v,x,y):
        return [(index[tuple(sorted((u,x)))],1),(index[tuple(sorted((u,y)))],-1),
                (index[tuple(sorted((v,x)))],-1),(index[tuple(sorted((v,y)))],1)]
    target=n*(n-3)//2
    bases={p:{} for p in primes}
    edges=[(u,v) for u,v in pairs if adjacent(u,v)]
    seen=0
    for (u,v),(x,y) in combinations(edges,2):
        if len({u,v,x,y})!=4: continue
        used=sum(1<<j for j in (u,v,x,y) if j<a)
        if dm[full&~used]: continue
        seen+=1
        terms=entries(u,v,x,y)
        if 2 in primes and len(bases[2])<target:
            vec=sum(1<<i for i,_ in terms)
            while vec:
                i=vec.bit_length()-1
                if i not in bases[2]: bases[2][i]=vec;break
                vec^=bases[2][i]
        for p in primes:
            if p==2 or len(bases[p])>=target: continue
            vec={i:c%p for i,c in terms}
            while vec:
                i=max(vec); c=vec[i]
                if i not in bases[p]:
                    inv=pow(c,-1,p);bases[p][i]={j:v*inv%p for j,v in vec.items()};break
                for j,v0 in bases[p][i].items():
                    v1=(vec.get(j,0)-c*v0)%p
                    if v1:vec[j]=v1
                    else:vec.pop(j,None)
        if all(len(B)==target for B in bases.values()): break
    assert all(len(B)==target for B in bases.values()), (a,r,delta,ns,nt,{p:len(B) for p,B in bases.items()},target)
    return delta, R.bit_count(), seen

def random_rows(a,r,delta):
    s=a+r-2; t=r+2
    q=RNG.randrange(max(1,delta),a+1) if delta else 0
    s0=q-delta
    ns=[];nt=[]
    for j in range(a):
        allowed=s0 if j<q else s
        ns.append(sum(1<<i for i in range(allowed) if RNG.random()<0.75))
        nt.append(sum(1<<i for i in range(t) if RNG.random()<(0.85 if j<q else 0.55)))
    return ns,nt

def disconnected_case(a,r,delta):
    # R={0,1}; all A' cross edges go to S, all T edges hit R only.
    s=a+r-2; t=r+2
    ns=[(1 if delta==1 else 0)]*2+[(1<<s)-1]*(a-2)
    nt=[((1<<t)-1)^1,((1<<t)-1)^2]+[0]*(a-2)
    return ns,nt

def main():
    counts=Counter(); anchor_sizes=Counter(); rows=0; tries=0
    for delta in [0,1,2]:
        while counts[delta]<120:
            tries+=1
            r=RNG.randrange(3,8);a=RNG.randrange(max(1,delta),8)
            ns,nt=random_rows(a,r,delta)
            if not hall(ns,nt,r) or max(deficiency(ns))!=delta: continue
            d,q,seen=literal_rank(ns,nt,r)
            counts[d]+=1;anchor_sizes[d,q]+=1;rows+=seen
    for delta in [1,2]:
        for a in range(3,8):
            for r in range(3,8):
                ns,nt=disconnected_case(a,r,delta)
                assert hall(ns,nt,r)
                d,q,seen=literal_rank(ns,nt,r)
                assert (d,q)==(delta,2)
                counts[d]+=1;anchor_sizes[d,q]+=1;rows+=seen
    print('seed=202612091639; random attempts',tries,'; cases by deficiency',dict(counts))
    print('anchor sizes',sorted(anchor_sizes.items()),'; admissible rows examined',rows)
    print('exact GF(2), GF(3) full-rank and deficiency/parallel-class checks PASS')
if __name__=='__main__':main()
