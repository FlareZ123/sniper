from itertools import permutations
from collections import defaultdict
from math import comb
from functools import lru_cache
pairs=[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
P=[]
for p in permutations(range(4)):
 P.append(tuple(pairs.index(tuple(sorted((p[i],p[j])))) for i,j in pairs))
def comp(n,k):
 if k==1:
  yield (n,);return
 for i in range(n+1):
  for v in comp(n-i,k-1):yield (i,)+v
def conn(m,exclude=None):
 v={min(set(range(4))-{exclude})}
 while 1:
  w=v.copy()
  for c,(i,j) in zip(m,pairs):
   if c and exclude not in (i,j) and (i in v or j in v):w.update([i,j])
  if v==w:return len(v)==4-(exclude is not None)
  v=w
def good(m):
 return all(sum(c for c,(i,j) in zip(m,pairs) if ((s>>i)&1)!=((s>>j)&1))>=3 for s in range(1,8)) and all(conn(m,i) for i in range(4))
C=[m for m in comp(9,6) if good(m) and m==min(tuple(m[i] for i in p) for p in P)]
assert len(C)==24
# independently count sorted bundles with at most one unit path
@lru_cache(None)
def bcount(m):
 a=[[0]*56 for _ in range(m+1)];a[0][0]=1
 for ell in range(1,22):
  if ell==1:
   for k in range(m,0,-1):
    for t in range(55,0,-1):a[k][t]+=a[k-1][t-1]
  else:
   for k in range(1,m+1):
    for t in range(ell,56):a[k][t]+=a[k-1][t-ell]
 return a[m]

def cyc(p):
 vis=set();res=[]
 for i in range(len(p)):
  if i not in vis:
   j=i;k=0
   while j not in vis:vis.add(j);k+=1;j=p[j]
   res.append((i,k))
 return res

def mul(a,b,k=1):
 v=[0]*56
 for i,x in enumerate(a):
  if x:
   for j in range((55-i)//k+1):
    if b[j]:v[i+k*j]+=x*b[j]
 return v

def rank(E,mask):
 p=list(range(4))
 def root(x):
  while x!=p[x]:x=p[x]
  return x
 k=0
 for j,(u,v) in enumerate(E):
  if mask>>j&1:
   u,v=root(u),root(v)
   if u!=v:p[u]=v;k+=1
 return k
# Coefficients in z^{-k}: F_T((z-1)/z)=sum_{S subset T} (-1)^|T-S| (1-z^{-1})^nullity(S).
with open('cores.txt','w') as f:
 print(len(C),file=f)
 for idx,m in enumerate(C):
  E=[e for e,c in zip(pairs,m) for _ in range(c)];assert len(E)==9
  starts=[sum(m[:i]) for i in range(6)]
  G=[p for p in P if all(m[i]==m[p[i]] for i in range(6))]
  A=[]
  for p in G:
   a=tuple(starts[p[i]]+j for i in range(6) for j in range(m[i]));assert len(a)==9
   if a!=tuple(range(9)) and a not in A:A.append(a)
  assert len(A)==len(G)-1
  # z^{-k} coefficients from subset Mobius transform
  F=[[0]*7 for _ in range(512)]
  for s in range(512):
   n=s.bit_count()-rank(E,s)
   for k in range(n+1):F[s][k]=(-1)**k*comb(n,k)
  for i in range(9):
   for s in range(512):
    if s>>i&1:
     for k in range(7):F[s][k]-=F[s^(1<<i)][k]
  terms=[(s,k,c) for s,row in enumerate(F) for k,c in enumerate(row) if c]
  counts=[0]*56
  for p in G:
   a=[1]+[0]*55
   for i,k in cyc(p):
    if m[i]:a=mul(a,bcount(m[i]),k)
   counts=[x+y for x,y in zip(counts,a)]
  assert all(t%len(G)==0 for t in counts);counts=[t//len(G) for t in counts]
  print(idx,len(A),len(terms),file=f)
  print(*m,file=f)
  for a in A:print(*a,file=f)
  for t in terms:print(*t,file=f)
  print(*counts,file=f)
  print(idx,m,len(G),len(terms),sum(counts),sum(abs(c) for _,_,c in terms))
