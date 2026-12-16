"""Verify every leaf of packp.cpp at p=7, length 32, and its extensions."""
import itertools as it
import sys
from collections import Counter, defaultdict
p=7
V=[(1,0),(0,1),(p-1,0),(0,p-1)]+[(i,0) for i in range(2,p-1)]+[(0,i) for i in range(2,p-1)]+list(it.product(range(1,p),repeat=2))
P=[tuple(map(int,l.split())) for l in open(sys.argv[1])]
assert len(P)==len(set(P))==190
assert Counter((m[0],m[1]) for m in P)=={(6,6):188,(6,5):2}

def patterns(m,W,maxlen):
 c=[0]*len(m)
 def rec(i,l,x,y):
  if i==len(m):
   if l and x%p==0 and y%p==0: yield tuple(c),x,y
   return
  for z in range(min(m[i],maxlen-l)+1):
   c[i]=z
   yield from rec(i+1,l+z,x+z*W[i][0],y+z*W[i][1])
 yield from rec(0,0,0,0)

def solve(Z,s):
 # RREF with two right hand sides, carries for e1,e2 fixed to zero
 rows={}
 for c,x,y in Z:
  a=list(c[2:])+[-(x//p)%p,-(y//p)%p]
  for i,b in sorted(rows.items()):
   if a[i]:
    z=a[i];a=[(u-z*v)%p for u,v in zip(a,b)]
  j=next((i for i in range(s-2) if a[i]),None)
  if j is None:
   assert not any(a), (c,x,y,a)
   continue
  z=pow(a[j],-1,p);a=[v*z%p for v in a];rows[j]=a
 assert len(rows)==s-2, 'Nonunique virtual carries'
 ans=[None]*(s-2)
 for j,b in sorted(rows.items(),reverse=True):
  ans[j]=tuple((b[s-2+k]-sum(b[i]*ans[i][k] for i in range(j+1,s-2)))%p for k in range(2))
 return [(0,0),(0,0)]+ans

def good(m,L,maxlen=2*p-1):
 for c,x,y in patterns(m,L,maxlen):
  if x%(p*p) or y%(p*p): yield c

hist=Counter(); pairs=0; extensions=0
for j,m0 in enumerate(P):
 assert len(m0)==48 and sum(m0)==32 and max(m0)<=6
 idx=[i for i in range(len(V)) if m0[i]]
 m=tuple(m0[i] for i in idx);W=[V[i] for i in idx]
 Z=list(patterns(m,W,p))
 assert all(m[i]==1 or any(0<c[i]<m[i] for c,x,y in Z) for i in range(len(m))), 'Unforced repeated lift'
 a=solve(Z,len(m)); L=[(v[0]+p*b[0],v[1]+p*b[1]) for v,b in zip(W,a)]
 assert not any(good(m,L,p)), 'Not short-bad'
 G=list(good(m,L))
 pair=next(((c,d) for c in G for d in good(tuple(a-b for a,b in zip(m,c)),L)),None)
 assert pair, (j,m,W,L)
 pairs+=1
 # Record all seed sums of length <= p-1, retaining full residues mod p^2.
 S=defaultdict(set)
 def rec(i,l,x,y):
  if i==len(m):
   S[(l,x%p,y%p)].add((x%(p*p),y%(p*p)));return
  for z in range(min(m[i],p-1-l)+1):
   rec(i+1,l+z,x+z*L[i][0],y+z*L[i][1])
 rec(0,0,0,0)
 caps=[]; lifts={}
 for i,(x,y) in enumerate(V):
  cands={((-u)%(p*p),(-v)%(p*p)) for l in range(1,p) for u,v in S[(l,-x%p,-y%p)]}
  if len(cands)>1:continue # incompatible constraints for even one appended term
  assert cands, 'No one-term lift constraint'
  u,v=next(iter(cands)); lifts[i]=(u,v); cap=0
  for z in range(1,p-m0[i]+1):
   if any((z*u+a)%(p*p) or (z*v+b)%(p*p) for l in range(p-z+1) for a,b in S[(l,-z*x%p,-z*y%p)]):break
   cap=z
  if cap:caps.append((i,cap))
 total=sum(c for i,c in caps);hist[total]+=1
 if total>=5:
  assert total==5
  LL=[];M=[];allm=list(m0)
  for i,c in caps:allm[i]+=c
  orig=dict(zip(idx,L))
  for i,c in enumerate(allm):
   if c:
    M.append(c);LL.append(orig.get(i,lifts.get(i)))
    if i in orig and i in lifts and allm[i]>m0[i]:assert orig[i]==lifts[i]
  wit=next(good(M,LL,maxlen=p),None)
  assert wit is not None, (j,M,LL)
  extensions+=1
print('Disjoint pairs:',pairs)
print('Extension capacity histogram:',sorted(hist.items()))
print('Forced five-term extensions ruled out:',extensions)
assert pairs==190 and extensions==37 and hist=={0:18,1:20,2:80,4:35,5:37}
