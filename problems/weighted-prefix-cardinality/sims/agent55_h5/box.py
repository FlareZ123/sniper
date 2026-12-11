"""Marker insertion boxes for normalized positive-factor lists.
All rows are exact: a family of intersecting boxes contains a common word.
"""
from pack import *
@lru_cache(200000)
def box(factors,m):
 word=''.join(factors);gaps=tuple(map(len,word.split('a')))
 # Adjustable gaps: endpoints plus cumulative a-count at factor boundaries.
 a=0;free=1
 for w in factors:
  a+=w.count('a');free|=1<<a
 assert a==len(gaps)-1 and all(w.count('a')>0 for w in factors)
 return tuple(k%m for k in gaps),tuple(k//m for k in gaps),free

def overlap(p,q):
 a,F=p;b,G=q
 for i,(x,y) in enumerate(zip(a,b)):
  if x==y:continue
  # The shorter lower endpoint must be adjustable.
  if x<y:
   if not(F>>i&1):return False
  elif not(G>>i&1):return False
 return True

def box_rows(F,V,m,T):
 if not m:return set(),set()
 F=[w for w in F if w!='b'*m];fb=[w.count('b') for w in F]
 seq=[[()]]+[[] for _ in range(T)]
 for n in range(1,T+1):
  seq[n]=[u+(w,) for w,b in zip(F,fb) if b<=n for u in seq[n-b]]
 groups=defaultdict(list)
 for st in seq[1:]:
  for L in st:c,q,f=box(L,m);groups[c].append((-1,q,f))
 for i,v in enumerate(V):
  b=v.count('b')
  for a in range(T-b+1):
   for e in range(T-b-a+1):
    for u in seq[a]:
     for w in seq[e]:c,q,f=box(u+(v,)+w,m);groups[c].append((i,q,f))
  if 2*b<=T:
   assert 3*b>T
   for a in range(T-2*b+1):
    for e in range(T-2*b-a+1):
     for f in range(T-2*b-a-e+1):
      for u in seq[a]:
       for w in seq[e]:
        for z in seq[f]:c,q,fr=box(u+(v,)+w+(v,)+z,m);groups[c].append((i,q,fr))
 bad=set();rows=set()
 # Distinct token boxes are genuinely disjoint in an admissible code.
 # Same-variable overlap excludes that candidate; fixed overlap excludes
 # either the candidate or the entire base.
 for D in groups.values():
  if len(D)<2:continue
  fixed=[(q,f) for i,q,f in D if i<0];opt=[(i,q,f) for i,q,f in D if i>=0]
  if any(overlap(p,q) for p,q in combinations(fixed,2)):return None,None
  for i,q,f in opt:
   if any(overlap((q,f),p) for p in fixed):bad.add(i)
  for (i,q,f),(j,r,g) in combinations(opt,2):
   if i==j and i not in bad and overlap((q,f),(r,g)):bad.add(i)
 # In each residue group, build token overlap graph and use exact cliques.
 # Any pairwise intersecting product of 1D rays/singletons has common point.
 for D in groups.values():
  L=[(i,q,f) for i,q,f in D if i>=0 and i not in bad]
  if len(L)<2:continue
  G=[0]*len(L)
  for k,(i,q,f) in enumerate(L):
   for l in range(k):
    j,r,g=L[l]
    if i!=j and overlap((q,f),(r,g)):G[k]|=1<<l;G[l]|=1<<k
  # Greedy clique extension of every edge, no exponential maximal-clique step.
  for k,i in enumerate(G):
   for l in indices(i&((1<<k)-1)):
    C=[k,l];T=G[k]&G[l]
    while T:
     s=max(indices(T),key=lambda s:(T&G[s]).bit_count());C.append(s);T&=G[s]
    row=tuple(sorted(L[s][0] for s in C));assert len(set(row))==len(row);rows.add((row,1))
 return rows,bad
