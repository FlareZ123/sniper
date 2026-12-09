"""Exact missing endpoint check for Bela-Favacchio-Tran, arXiv:1809.08796, Example 4.3.
All code is exact standard-library Python. See independent-all-powers-review-agent92.md.
"""
from itertools import combinations, combinations_with_replacement
from functools import lru_cache

edges = [(1,2),(1,5),(1,9),(1,12),(2,3),(2,6),(2,10),
         (3,4),(3,7),(3,11),(4,8),(4,9),(4,12),(5,6),(5,8),
         (5,9),(6,7),(6,10),(7,8),(7,11),(8,12),(9,10),(10,11),(11,12)]
E = [(i-1,j-1) for i,j in edges if (i,j)!=(1,5)]
N=12
masks=[m for m in range(1<<N) if all(not ((m>>i)&(m>>j)&1) for i,j in E)]
assert len(masks)==131
triangles=[t for t in combinations(range(N),3)
           if all((min(i,j),max(i,j)) in E for i,j in combinations(t,2))]
assert triangles==[(1,5,9),(2,6,10),(3,7,11)]
base=5
powers=[base**i for i in range(N)]
def code(d):
    return sum(v*x for v,x in zip(d,powers))
sets={code([(m>>i)&1 for i in range(N)]) for m in masks}
pairs={x+y for x,y in combinations_with_replacement(sets,2)}
triples={x+y for x in pairs for y in sets}
assert (len(pairs),len(triples))==(4898,81714)

@lru_cache(None)
def feasible(d,s):
    c=code(d)
    if s==0:return c==0
    if s==1:return c in sets
    if s==2:return c in pairs
    if s==3:return c in triples
    assert s==4
    # Require digitwise p<=d to prohibit a borrow, not merely code(p)<=code(d).
    return any(c-p in pairs and all((p//pw)%base<=v for pw,v in zip(powers,d))
               for p in pairs)

expected=[(0,0),(0,0),(5,3),(708,206)]
for s in range(1,5):
    count=bad=0
    witnesses=[]
    # A full socle demand d has all coordinates in 1..s.
    # A proper clique with sum(d)>s cannot be repaired by lowering a coordinate
    # outside the clique, so edges and triangles give valid exhaustive pruning.
    def cand(d):
        if len(d)==N:
            yield tuple(d)
            return
        i=len(d)
        for v in range(1,s+1):
            t=d+[v]
            if any(j<i+1 and k<i+1 and t[j]+t[k]>s for j,k in E):continue
            if any(all(j<i+1 for j in c) and sum(t[j] for j in c)>s
                   for c in triangles):continue
            yield from cand(t)
    for d in cand([]):
        count+=1
        if feasible(d,s):continue
        bad+=1
        if all(feasible(d[:i]+(d[i]-1,)+d[i+1:],s) for i in range(N)):
            witnesses.append(d)
    print(s,count,bad,witnesses)
    assert (count,bad)==expected[s-1] and not witnesses
print("PASS: no full maximal socle in B^s for s=1,2,3,4")
