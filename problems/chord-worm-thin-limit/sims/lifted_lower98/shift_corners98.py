"""Enumerate a vertex-covering set of exact clipped box corners."""
from itertools import product

def shift_corners(sh,D):
 # sh includes the anchored zero. A vertex of the box intersected with
 # max(s)-min(s)<=D is a box corner or has a diameter-active component
 # anchored at a bound; all non-bound entries are then at common extrema.
 k=len(sh)-1
 def corners(L,U):
  a=[(max(x,L),min(y,U)) for x,y in sh]
  if any(x>y for x,y in a):return
  for v in product(*(sorted(set(p)) for p in a)):
   assert v[0]==0
   yield v
 out=set()
 if max(b for a,b in sh)-min(a for a,b in sh)<=D:
  out.update(product(*(sorted(set(p)) for p in sh)))
 else:
  for L in sorted({v for a,b in sh for v in (a,b,a-D,b-D)}):
   if L<=0<=L+D:out.update(corners(L,L+D))
  # Include feasible unclipped corners explicitly (some have diameter < D).
  out.update(v for v in product(*(sorted(set(p)) for p in sh)) if max(v)-min(v)<=D)
 assert out and all(v[0]==0 and max(v)-min(v)<=D and all(a<=s<=b for s,(a,b) in zip(v,sh)) for v in out)
 return sorted(out)
