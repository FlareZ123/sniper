#!/usr/bin/env python3
"""Independent GL(4,2)-orbit compression of the binary support census."""
from collections import deque, Counter
from functools import reduce
from itertools import combinations
ALL=(1<<15)-1
# elementary transvections generate GL(4,2) over F2; no need to enumerate matrices
maps=[]
for i in range(4):
 for j in range(4):
  if i!=j:
   maps.append(tuple((v^(((v>>j)&1)<<i))-1 for v in range(1,16)))
def image(m,p):
 ans=0
 while m:
  low=m&-m; k=low.bit_length()-1; m^=low
  ans|=1<<p[k]
 return ans
rows=[sum(1<<(v-1) for v in range(1,16) if (a&v).bit_count()%2) for a in range(16)]
A={r^(1<<i) for r in rows[1:] for i in range(15) if r>>i&1}
B={ALL^(1<<(a-1))^(1<<(b-1))^(1<<((a^b)-1))^(1<<(c-1))
   for a,b in combinations(range(1,16),2) for c in range(1,16) if c not in (a,b,a^b)}
assert len(A)==120 and len(B)==420 and not A&B

def maxw(O,x):return max(O.bit_count()-2*((x^r)&O).bit_count() for r in rows)
unseen=set(range(1<<15)); orbits=[]
while unseen:
 root=min(unseen); q=deque([root]); unseen.remove(root); orbit={root}
 while q:
  m=q.popleft()
  for p in maps:
   t=image(m,p)
   if t in unseen:unseen.remove(t);orbit.add(t);q.append(t)
 # each orbit has constant exact family membership (not just size)
 label='A' if root in A else 'B' if root in B else '-'
 assert all(('A' if o in A else 'B' if o in B else '-')==label for o in orbit)
 best=(16,0); x=root
 while True:
  best=min(best,(maxw(root,x),x))
  if not x:break
  x=(x-1)&root
 delta,sgn=best
 assert (delta<=4 if root.bit_count()%2==0 else delta<=5)
 assert (delta>3 and root.bit_count()%2==1)==(label!='-')
 orbits.append((root,len(orbit),root.bit_count(),delta,sgn,label))
print('orbits',len(orbits),'total',sum(r[1] for r in orbits))
print('root size weight delta witness label')
for r in orbits: print(*r)
print('delta histogram',sorted(Counter((r[2]%2,r[3]) for r in orbits).items()))
for start,forbidden in [(9,range(1,8)),(5,range(1,4))]:
 O=sum(1<<(v-1) for v in range(start,16))
 for v in forbidden:
  best=None;x=O
  while True:
   for c in (-2,2):
    m=max(O.bit_count()-2*((x^r)&O).bit_count()+c*(-1 if r>>(v-1)&1 else 1) for r in rows)
    if best is None or (m,x,c)<best:best=(m,x,c)
   if not x:break
   x=(x-1)&O
  assert best[0]<=3
  print('repair',start,v,*best)
