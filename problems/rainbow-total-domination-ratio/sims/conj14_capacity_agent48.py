#!/usr/bin/env python3
"""Independent exact Conj.14 review: support packing/capacity certificate.
Only Python standard library. No SAT solver, residual-cover optimization, or author code.
"""
from collections import Counter
from functools import lru_cache

ROWS = (
 (0,3,7,15),(0,3,7,16),(0,3,8,15),(0,3,8,16),
 (0,4,9,16),(0,4,10,16),(0,4,11,15),(0,4,12,15),
 (0,5,8,17),(0,5,8,18),(0,6,8,14),
 (1,3,9,16),(1,3,10,16),(1,3,11,15),(1,3,12,15),
 (1,4,9,16),(1,4,10,16),(1,4,11,15),(1,4,12,15),
 (1,5,7,17),(1,5,7,18),(1,5,8,17),(1,5,8,18),
 (1,6,7,13),(1,6,7,14),(1,6,8,13),(1,6,8,14),
 (2,3,7,15),(2,3,7,16),(2,3,8,15),(2,3,8,16),
 (2,4,7,13),(2,4,7,14),(2,4,8,13),(2,4,8,14),(2,6,8,13),
)
C=19; N=C+len(ROWS); ALL=(1<<C)-1
mask=lambda it:sum(1<<v for v in it)
colors=[1]*3+[2]*4+[3]*6+[4]*6+[0]*len(ROWS)
assert len(set(ROWS))==len(ROWS)==36
assert all(tuple(colors[v] for v in t)==(1,2,3,4) for t in ROWS)
supp_edges=[(0,1),(0,2)]+[(i,i+1) for i in range(3,C,2)]
edges=supp_edges+[(C+i,v) for i,t in enumerate(ROWS) for v in t]
adj=[set() for _ in range(N)]
for u,v in edges:
 assert u!=v and v not in adj[u]
 adj[u].add(v);adj[v].add(u)
assert len(edges)==154 and N==55
seen={0}; stack=[0]
while stack:
 for w in adj[stack.pop()]-seen: seen.add(w);stack.append(w)
assert len(seen)==N
assert sum(c!=0 for c in colors)==19
assert all(any(colors[u]==colors[v] for u in adj[v]) if colors[v] else
           {colors[u] for u in adj[v]}=={1,2,3,4} for v in range(N))
D={0,1,2,3,5,7,9,11,13,15,17}
assert len(D)==11 and all(v in D or adj[v]&D for v in range(N))

T=[mask(t) for t in ROWS]
B=[mask([v]+[u for u in adj[v] if u<C]) for v in range(C)]
# Co-occurrence graph: every leaf covers at most one vertex of an independent set.
conflict=[1<<v for v in range(C)]
for t in T:
 for v in range(C):
  if t>>v&1: conflict[v]|=t
@lru_cache(None)
def alpha(r):
 if not r:return 0
 b=r&-r; v=b.bit_length()-1
 return max(alpha(r^b),1+alpha(r&~conflict[v]))
# One extra 2-capacity witness; every leaf covers at most two of these 5 vertices.
W=mask([4,7,8,15,16])
assert W.bit_count()==5 and max((t&W).bit_count() for t in T)==2
stats=Counter(); exceptional=[]
for s in range(1<<C):
 k=s.bit_count()
 if k>10: continue
 hit=0
 for v in range(C):
  if s>>v&1: hit|=B[v]
 forced=[t for t in T if not (t&s)]
 q=10-k-len(forced)
 if q<0: stats['forced-budget']+=1; continue
 for t in forced: hit|=t
 r=ALL&~hit
 if alpha(r)>q:
  stats['co-occurrence-packing']+=1;continue
 # Capacity witness: any q further leaves cover <=2q of R intersect W.
 if (r&W).bit_count()>2*q:
  stats['capacity-two']+=1;exceptional.append((s,r,q));continue
 raise AssertionError((s,r,q))
assert sum(stats.values())==sum(__import__('math').comb(19,k) for k in range(11))
assert stats=={'forced-budget':210000,'co-occurrence-packing':144490,'capacity-two':32},stats
assert all(q==2 and (r&W)==W for s,r,q in exceptional)
print('PASS: graph connected simple; weight 19; explicit dominating set 11; all',sum(stats.values()),'support choices excluded at budget 10')
print(dict(stats),'independence DP states',alpha.cache_info().currsize,'capacity residuals',len(set(r for s,r,q in exceptional)))
