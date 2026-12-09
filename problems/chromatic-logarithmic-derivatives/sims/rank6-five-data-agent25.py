from itertools import permutations, combinations
from collections import defaultdict
from math import comb
from functools import lru_cache
v=5; p=v+5; pairs=list(combinations(range(v),2)); nPairs=len(pairs)
P=[]
for g in permutations(range(v)):
 P.append(tuple(pairs.index(tuple(sorted((g[i],g[j])))) for i,j in pairs))
def comp(n,k):
 if k==1:
  yield (n,);return
 for i in range(n+1):
  for v in comp(n-i,k-1):yield (i,)+v
def conn(m,exclude=None):
 seen={min(set(range(v))-{exclude})}
 while 1:
  w=seen.copy()
  for c,(i,j) in zip(m,pairs):
   if c and exclude not in (i,j) and (i in seen or j in seen):w.update([i,j])
  if seen==w:return len(seen)==v-(exclude is not None)
  seen=w
def good(m):
 return all(sum(c for c,(i,j) in zip(m,pairs) if ((s>>i)&1)!=((s>>j)&1))>=3 for s in range(1,1<<(v-1))) and all(conn(m,i) for i in range(v))
C=[m for m in comp(p,nPairs) if good(m) and m==min(tuple(m[i] for i in p) for p in P)]
assert len(C)==71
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

def cyc(g):
 vis=set();res=[]
 for i in range(len(g)):
  if i not in vis:
   j=i;k=0
   while j not in vis:vis.add(j);k+=1;j=g[j]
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
 p=list(range(v))
 def root(x):
  while x!=p[x]:x=p[x]
  return x
 k=0
 for j,(u,w) in enumerate(E):
  if mask>>j&1:
   u,w=root(u),root(w)
   if u!=w:p[u]=w;k+=1
 return k
# Coefficients in z^{-k}: F_T((z-1)/z)=sum_{S subset T} (-1)^|T-S| (1-z^{-1})^nullity(S).
with open('cores.txt','w') as f:
 print(len(C),file=f)
 for idx,m in enumerate(C):
  E=[e for e,c in zip(pairs,m) for _ in range(c)];assert len(E)==p
  starts=[sum(m[:i]) for i in range(nPairs)]
  G=[p for p in P if all(m[i]==m[p[i]] for i in range(nPairs))]
  A=[]
  for g in G:
   a=tuple(starts[g[i]]+j for i in range(nPairs) for j in range(m[i]));assert len(a)==p
   if a!=tuple(range(p)) and a not in A:A.append(a)
  assert len(A)==len(G)-1
  # z^{-k} coefficients from subset Mobius transform
  F=[[0]*7 for _ in range(1<<p)]
  for s in range(1<<p):
   n=s.bit_count()-rank(E,s)
   for k in range(n+1):F[s][k]=(-1)**k*comb(n,k)
  for i in range(p):
   for s in range(1<<p):
    if s>>i&1:
     for k in range(7):F[s][k]-=F[s^(1<<i)][k]
  terms=[(s,k,c) for s,row in enumerate(F) for k,c in enumerate(row) if c]
  counts=[0]*56
  for g in G:
   a=[1]+[0]*55
   for i,k in cyc(g):
    if m[i]:a=mul(a,bcount(m[i]),k)
   counts=[x+y for x,y in zip(counts,a)]
  assert all(t%len(G)==0 for t in counts);counts=[t//len(G) for t in counts]
  print(idx,len(A),len(terms),file=f)
  print(*m,file=f)
  for a in A:print(*a,file=f)
  for t in terms:print(*t,file=f)
  print(*counts,file=f)
  print(idx,m,len(G),len(terms),sum(counts),sum(abs(c) for _,_,c in terms))
