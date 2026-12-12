#!/usr/bin/env python3
"""Exact PG(2,17) obstruction to 8 points with 8 triple secants and 4 ordinary secants."""
from itertools import combinations
from functools import lru_cache

P=17
PAIRS=list(combinations(range(1,9),2)); matching={(1,2),(3,4),(5,6),(7,8)}
T=[t for t in combinations(range(1,9),3) if not matching.intersection(combinations(t,2))]
M=[sum(1<<PAIRS.index(q) for q in combinations(t,2)) for t in T]
mask=sum(1<<PAIRS.index(q) for q in PAIRS if q not in matching)

def systems(rem):
 if not rem:
  yield ()
  return
 bit=rem&-rem
 for t,m in zip(T,M):
  if m&bit and m&rem==m:
   for ss in systems(rem^m):yield (t,)+ss

@lru_cache(None)
def norm(a):
 if not any(a):return None
 c=pow(next(x for x in a if x),-1,P)
 return tuple(c*x%P for x in a)
@lru_cache(None)
def cross(a,b):
 return norm(tuple((a[(i+1)%3]*b[(i+2)%3]-a[(i+2)%3]*b[(i+1)%3])%P for i in range(3)))
def dot(a,b):return sum(x*y for x,y in zip(a,b))%P
points=[(1,x,y) for x in range(P) for y in range(P)]+[(0,1,x) for x in range(P)]+[(0,0,1)]
@lru_cache(None)
def on(l):return frozenset(a for a in points if not dot(l,a))

# A realization must have exactly the prescribed triples, and no coincident points.
def realize(ts):
 ts=frozenset(ts); frame=next(f for f in combinations(range(1,9),4) if not any(t in ts for t in combinations(f,3)))
 A=dict(zip(frame,((1,0,0),(0,1,0),(0,0,1),(1,1,1))))
 nodes=0
 def dfs():
  nonlocal nodes
  nodes+=1
  if len(A)==8:return True
  domains={i:set(points)-set(A.values()) for i in range(1,9) if i not in A}
  for i,D in domains.items():
   for j,k in combinations(sorted(A),2):
    l=cross(A[j],A[k]);assert l is not None
    if tuple(sorted((i,j,k))) in ts:D.intersection_update(on(l))
    else:D.difference_update(on(l))
    if not D:return False
  i=min(domains,key=lambda i:len(domains[i]))
  for a in sorted(domains[i]):
   A[i]=a
   if dfs():return True
   del A[i]
  return False
 return dfs(),nodes

def main():
 assert __debug__
 ss=list(systems(mask));n=0
 for ts in ss:
  ok,m=realize(ts);n+=m;assert not ok,(ts,m)
 print('EXACT PASS: abstract systems',len(ss),'projective search nodes',n)
if __name__=='__main__':main()
