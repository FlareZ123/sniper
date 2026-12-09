from itertools import permutations
from collections import Counter
from math import prod

def matchings(vertices):
    if not vertices:
        yield ()
        return
    a,*rest=vertices
    for i,b in enumerate(rest):
        for tail in matchings(rest[:i]+rest[i+1:]):
            yield ((a,b),)+tail

def partner(m,n):
    p=[-1]*n
    for a,b in m: p[a]=b; p[b]=a
    return p

def connected(a,b):
    seen={0}; stack=[0]
    while stack:
        v=stack.pop()
        for u in (a[v],b[v]):
            if u not in seen: seen.add(u); stack.append(u)
    return len(seen)==len(a)

for k in range(2,7):
    n=2*k
    allp=[partner(m,n) for m in matchings(list(range(n)))]
    a=[i^1 for i in range(n)]
    hs=[e for e in allp if connected(a,e)]
    assert len(hs)==2**(k-1)*prod(range(1,k))
    # Relabeling fixing a makes every other perfect matching equivalent to
    # its multiset of alternating-component sizes with a. Test one per type.
    reps={}
    for d in allp:
        unseen=set(range(n)); sizes=[]
        while unseen:
            v=next(iter(unseen)); stack=[v]; unseen.remove(v); size=0
            while stack:
                x=stack.pop(); size+=1
                for y in (a[x],d[x]):
                    if y in unseen: unseen.remove(y); stack.append(y)
            sizes.append(size)
        reps[tuple(sorted(sizes))]=d
    vals=[sum(connected(d,e) for e in hs) for d in reps.values()]
    lb=prod(range(1,2*k-2,2))
    assert min(vals)>=lb
    print('k',k,'types',len(reps),'connected',len(hs),'minimum',min(vals),'bound',lb)
