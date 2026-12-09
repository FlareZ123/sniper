"""Exact fixed-horizontal signed support completion; standard library only.
This decides existence of a sign-symmetric union, not an interval cover.
Input horizontal placements (type 0..2, center in signed odd-label units).
Return scaled-side placements (type 0..2, center) or None.
"""
from functools import lru_cache
from collections import defaultdict
H1=((-1,-1,1,-1),(1,-1,1,1),(-1,-1,-1,1),(1,-1,-1,-1))
H2=((-1,1,-1,1),(-1,-1,-1,-1),(1,1,-1,-1),(-1,1,1,-1))
def frames(u):
 return (tuple(2*x for x in u),)+tuple(tuple(sum(a*b for a,b in zip(row,u)) for row in h) for h in (H1,H2))
def labels(f,c):
 return tuple((c if i<2 else -c)+sgn*x for i,x in enumerate(f) for sgn in (-1,1))
def verify(f):
 assert all(len(set(map(abs,t)))==4 and all(t) and len({x%2 for x in t})==1 for t in f)
 assert sum(f[0])%4==2

def fill(hits,lo,hi,moves,optional,span):
 """Fixed occupied (row,track) cells; moves(row) -> (mask,(type,center)).
 All moves anchored at row. optional(row) allows starting in an empty row.
 Masks relative to current row. A solution has either both or neither track
 at every row. Return exact list, or None. Recursion depth finite.
 """
 if not hits:return []
 assert all(lo<=r<=hi for r,k in hits)
 bits=defaultdict(int)
 for r,k in hits:bits[r]|=1<<k
 fixed={r:sum(bits.get(r+j,0)<<(2*j) for j in range(span+1)) for r in range(lo,hi+1)}
 @lru_cache(None)
 def dfs(r,p):
  if r>hi:return () if p==0 else None
  f=fixed[r]; assert not(p&f)
  b=(p|f)&3
  if b==3:
   return dfs(r+1,p>>2)
  if b==0:
   s=dfs(r+1,p>>2)
   if s is not None:return s
   if not optional(r):return None
  need=1 if not b&1 else 2
  for m,t in moves(r):
   if m&need and not(m&(p|f)) and r+(m.bit_length()-1)//2<=hi:
    s=dfs(r,p|m)
    if s is not None:return (t,)+s
  return None
 s=dfs(lo,0)
 return None if s is None else list(s)

def complete(q,U,V,hor):
 assert q>0 and q%2
 u,v=frames(U),frames(V);verify(u);verify(v)
 du=max(abs(x) for f in u for x in f)
 H=[x for t,C in hor for x in labels(v[t],C)]
 if len(H)!=len(set(H)) or any(not x%2 for x in H):return None
 pairs=defaultdict(set)
 for L in H:
  n=(L-1)//2;r,c=divmod(n,q);c2=q-1-c
  if c==c2:
   k=int(r<0);x=r if r>=0 else -r-1;pairs[c].add((x,k))
  elif c<c2:pairs[c].add((r,0))
  else:pairs[c2].add((-r-1,1))
 result=[]
 for c,hits in sorted(pairs.items()):
  if c!=q-1-c:
   lo=min(r for r,k in hits);hi=max(r for r,k in hits)
   def moves(r):
    for t,f in enumerate(u):
     D=max(map(abs,f));C=2*c+1+q*(2*r+D)
     for k in (0,1):
      m=sum(1<<(2*((D+s*x)//2)+(i//2^k)) for i,x in enumerate(f) for s in (-1,1))
      yield m,(t,C if not k else -C)
   got=fill(hits,lo,hi,moves,lambda r:False,du)
  else:
   lo=0;hi=max(max(r for r,k in hits),du-1);pm=defaultdict(list)
   for t,f in enumerate(u):
    D=max(map(abs,f));lim=2*hi+1-D
    for C in range(-lim,lim+1):
     if C%2==D%2:continue
     z=labels(f,C)
     if len(set(z))<8:continue
     cells=[((abs(x)-1)//2,int(x<0)) for x in z];a=min(r for r,k in cells)
     m=sum(1<<(2*(r-a)+k) for r,k in cells)
     pm[a].append((m,(t,q*C)))
   got=fill(hits,lo,hi,lambda r:pm[r],lambda r:r<du,du)
  if got is None:return None
  result.extend(got)
 Ulabels=[x for t,C in result for x in labels(tuple(q*x for x in u[t]),C)]
 allL=H+Ulabels
 assert len(set(allL))==len(allL) and set(allL)==set(-x for x in allL)
 return result

def test():
 U=(2,4,1,8);V=(1,3,4,5)
 for q in (1,3,23,31):
  for t in range(3):
   C=101+(frames(V)[t][0]%2)
   assert complete(q,U,V,[(t,C),(t,-C)])==[]
  for t in range(3):
   C=101+(frames(U)[t][0]%2)
   assert complete(1,U,U,[(t,C)])==[(t,-C)]
  if q>=23:
   uf,vf=frames(U),frames(V)
   for s in range(3):
    for t in range(3):
     A=uf[s];B=vf[t];DA=max(map(abs,A));DB=max(map(abs,B));base=100*q
     hor=[]
     for i,x in enumerate(A):
      for eps in (-1,1):
       row=(DA+eps*x)//2
       C=2*(base+q*row)+DB+1
       hor.append((t,C if i<2 else -C))
     got=complete(q,U,V,hor)
     assert got is not None,(q,s,t)
 print('PASS: opposite mates and 18 Cartesian half-products, signed-label checks')
if __name__=='__main__':test()
