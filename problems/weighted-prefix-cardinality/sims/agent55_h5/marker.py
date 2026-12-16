"""Exact capacity-one rows for marker-normalized concatenations."""
from pack import *
@lru_cache(None)
def bslot(w,m):
 c=w.strip('b')
 assert c
 return c,(len(w)-len(w.lstrip('b')))%m,(len(w)-len(w.rstrip('b')))%m

def marker_rows(F,V,m,T):
 if not m:return set(),set()
 marker='b'*m;fb=[w.count('b') for w in F]
 seq=[[('',False,False)]]+[[] for _ in range(T)]
 for n in range(1,T+1):
  seq[n]=[(u+w,first if u else w==marker,w==marker) for w,b in zip(F,fb) if b<=n for u,first,last in seq[n-b]]
 fix=Counter()
 for st in seq[1:]:
  for w,first,last in st:
   if not first and not last:fix[bslot(w,m)]+=1
 if any(n>1 for n in fix.values()):return None,None
 opt=defaultdict(list);bad=set()
 for i,v in enumerate(V):
  b=v.count('b');d=Counter()
  for a in range(T-b+1):
   for e in range(T-b-a+1):
    for u,uf,ul in seq[a]:
     if uf:continue
     for w,wf,wl in seq[e]:
      if not wl:d[bslot(u+v+w,m)]+=1
  if 2*b<=T:
   assert 3*b>T
   for a in range(T-2*b+1):
    for e in range(T-2*b-a+1):
     for f in range(T-2*b-a-e+1):
      for u,uf,ul in seq[a]:
       if uf:continue
       for w,_,_ in seq[e]:
        for z,zf,zl in seq[f]:
         if not zl:d[bslot(u+v+w+v+z,m)]+=1
  if any(n>1 or c in fix for c,n in d.items()):bad.add(i);continue
  for c in d:opt[c].append(i)
 rows={tuple(i for i in v if i not in bad) for v in opt.values()}
 return {(v,1) for v in rows if len(v)>1},bad
