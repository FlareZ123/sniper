#!/usr/bin/env python3
"""Exhaustive small / seeded larger check of the sharp critical incidence theorem."""
from itertools import combinations, combinations_with_replacement
from functools import lru_cache
from collections import Counter
from random import Random


def cost(cols):
    return sum((d+1)//2 for m in cols if (d:=m.bit_count())>=2)


def exceptional(p,cols):
    if len(cols)!=3:return False
    types=Counter(tuple(j for j,m in enumerate(cols) if m>>r&1) for r in range(p))
    return set(types)=={(0,1),(0,2),(1,2)} and all(n%2 for n in types.values())


def compression(p,cols,tr):
    mask=sum(1<<i for i in tr)
    pairs={m&mask for m in cols if (m&mask).bit_count()==2}
    if len(pairs)==3:return None
    a,*other=tr
    remaining=sorted(set(range(p))-set(other));out=[]
    for m in cols:
        m1=(m&~mask)|(((m&mask).bit_count()%2)<<a)
        new=sum(1<<i for i,j in enumerate(remaining) if m1>>j&1)
        if new.bit_count()>=2:out.append(new)
    return tuple(sorted(out))


@lru_cache(None)
def solve(p,cols):
    if p==1:return True
    # Use the already-proved sparse lemma as a base for recursive search.
    if cost(cols)<=p-1:return True
    for tr in combinations(range(p),3):
        nxt=compression(p,cols,tr)
        if nxt is not None and solve(p-2,nxt):return True
    return False


def test():
    for p in (3,5):
        masks=[m for m in range(1<<p) if m.bit_count()>=2]
        count=bad=0
        for k in range(1,p+1):
            for cols in combinations_with_replacement(masks,k):
                if cost(cols)!=p:continue
                count+=1
                x=not solve(p,cols)
                assert x==exceptional(p,cols),(p,cols,x)
                bad+=x
        print('exhaustive',p,count,'exceptions',bad)
    rng=Random(20261201)
    total=0
    for p in (7,9,11,13,15,17):
        count=bad=0
        for _ in range(10000):
            C=p;cols=[]
            while C:
                d=rng.randint(2,min(p,2*C))
                cols.append(sum(1<<i for i in rng.sample(range(p),d)))
                C-=(d+1)//2
            cols=tuple(sorted(cols));count+=1
            x=not solve(p,cols)
            assert x==exceptional(p,cols),(p,cols,x)
            bad+=x
        total+=count
        print('seeded',p,count,'exceptions',bad)
    print('PASS',total,'seeded matrices')


if __name__=='__main__':test()
