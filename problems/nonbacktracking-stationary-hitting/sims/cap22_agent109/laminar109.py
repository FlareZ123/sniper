"""Exact weighted laminar packing of centroid-away nontrivial tree cuts.
Each resource vector counts available vertices by degree, with ordinary d=8.
Uses a degree-only lower bound on both sides' boundaries. The forest recursion
permits unused vertices, while each chosen subtree removes its top vertex.
"""
from fractions import Fraction as F
from itertools import product,combinations
from functools import lru_cache
from collections import Counter

@lru_cache(None)
def boundary(counts,degrees):
    ds=[d for d,c in zip(degrees,counts) for _ in range(c)]
    o=ds.count(8);sp=[d for d in ds if d!=8];m=len(sp)
    ee=list(combinations(range(m),2));best=0
    for mask in range(1<<len(ee)):
        d=[0]*m;e=0
        for i,(u,v) in enumerate(ee):
            if mask>>i&1:d[u]+=1;d[v]+=1;e+=1
        if all(a<=b for a,b in zip(d,sp)):
            best=max(best,e+sum(min(o,a-b) for a,b in zip(sp,d)))
    return max(0,sum(ds)-o*(o-1)-2*best)

@lru_cache(None)
def weighted(deg,beta=F(1,7),floor=2):
    cs=Counter(deg);ds=tuple(sorted(cs));full=tuple(cs[d] for d in ds);n=sum(full)
    types=[]
    for t in product(*(range(c+1) for c in full)):
        if not 2<=sum(t)<=n//2:continue
        comp=tuple(a-b for a,b in zip(full,t));lb=max(floor,boundary(t,ds),boundary(comp,ds))
        w=max(F(0),F(2,lb)-beta)
        if w:types.append((t,w))
    weights=dict(types)
    @lru_cache(None)
    def forest(av):
        return max([F(0)]+[tree(t)+forest(tuple(a-b for a,b in zip(av,t))) for t,w in types if all(b<=a for a,b in zip(av,t))])
    @lru_cache(None)
    def tree(t):
        return weights[t]+max(forest(tuple(a-int(i==j) for i,a in enumerate(t))) for j,b in enumerate(t) if b)
    return max(forest(tuple(a-int(i==j) for i,a in enumerate(full))) for j,b in enumerate(full) if b)

if __name__=='__main__':
 for n in (21,22):
  for k in (2,4,6):
   z=weighted(tuple([8]*(n-1)+[k]),floor=8)
   print(n,k,z,float(z))
 for n,k in [(12,2),(13,2),(12,6),(13,6),(13,4),(11,4),(12,4),(10,4)]:
  print('local',n,k,weighted(tuple([8]*(n-2)+[k,4])))
