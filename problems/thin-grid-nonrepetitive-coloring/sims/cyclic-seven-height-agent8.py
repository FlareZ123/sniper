#!/usr/bin/env python3
"""Exact certificate of 7-color signed-height strip lift. No length cutoff."""
from itertools import product
from collections import Counter
M=('035264','026315','031524'); L=6
val=[int(x) for w in M for x in w]; N=len(val); H=(0,1,2,5,6)
def sf(w):
 return all(w[i:i+d]!=w[i+d:i+2*d] for d in range(1,len(w)//2+1) for i in range(len(w)-2*d+1))
def comps(S,nb):
 T=set(S)
 while T:
  z=T.pop();Q=[z]
  for v in Q:
   for w in nb(v):
    if w in T:T.remove(w);Q.append(w)
  yield Q

def step(x):
 a,u=divmod(x,L)
 for e in (-1,1):
  if 0<=u+e<L:yield x+e,0
  else:
   for b in range(3):
    if a!=b:yield b*L+(u+e)%L,e
G={(x,y):[((z,w),a,b) for z,a in step(x) for w,b in step(y) if (val[w]-val[z]-val[y]+val[x])%7==0]
   for x,y in product(range(N),repeat=2) if (val[y]-val[x])%7 in H}
assert len(G)==232
stats=Counter()
for Q in comps(G,lambda z:[w for w,a,b in G[z]]):
 h=(val[Q[0][1]]-val[Q[0][0]])%7
 R=[Q[0]];p={R[0]:(0,0)};err=[]
 for z in R:
  x,y=p[z]
  for w,a,b in G[z]:
   t=x+a,y+b
   if w not in p:p[w]=t;R.append(w)
   elif p[w]!=t:err.append((t[0]-p[w][0],t[1]-p[w][1]))
 assert len(p)==len(Q)
 if not err:
  stats['finite',h]+=1
  assert all(max(v[k] for v in p.values())-min(v[k] for v in p.values())<=1 for k in (0,1))
 elif h==0:
  stats['parallel',h]+=1;assert len(Q)==28
  assert all(x%L==y%L for x,y in Q)
  assert all(a==b for z in Q for w,a,b in G[z])
 else:
  stats['opposite',h]+=1;assert h in (2,5) and len(Q)==14
  assert all(L*(a+b)+sum(v%L for v in w)-sum(v%L for v in z)==0 for z in Q for w,a,b in G[z])
assert stats=={('finite',0):12,('finite',1):15,('finite',2):15,('finite',5):15,('finite',6):15,('parallel',0):1,('opposite',2):1,('opposite',5):1}
assert all(x[:3]!=y[:3] and x[-2:]!=y[-2:] for x,y in product(M,repeat=2) if x!=y)
S=[w for w in product(range(3),repeat=4) if sf(w)];assert len(S)==18
cnt=Counter()
for w in S:
 s=[int(x) for i in w for x in M[i]]; n=len(s)
 assert all((b-a)%7 in (2,3,4,5) for a,b in zip(s,s[1:]))
 assert all(a!=b for a,b in zip(s,s[2:]))
 for h in H:
  T={(x,y) for x in range(n) for y in range(x+1,n) if (s[y]-s[x])%7==h}
  def nb(z):
   x,y=z
   return [(u,v) for u in (x-1,x+1) for v in (y-1,y+1) if 0<=u<v<n and (s[v]-s[u])%7==h]
  for Q in comps(T,nb):
   assert max(x for x,y in Q)+(h in (0,1,6))<min(y for x,y in Q)
   cnt[h]+=1
print('PASS abstract',len(G),sum(stats.values()),sorted(stats.items()),'actual jobs',len(S),'components',sum(cnt.values()),sorted(cnt.items()))
# Direct product regression, supplementary only.
f=(1,2,1,0,1,2,3,2,1,0,1,2,1);m=len(f);njob=0;ncomp=0
for w in S:
 s=[int(x) for i in w for x in M[i]];n=len(s)
 C=[(s[c]+f[r])%7 for c in range(n) for r in range(m)]
 A=[[(c+dc)*m+r+dr for dc,dr in ((1,0),(-1,0),(0,1),(0,-1)) if 0<=c+dc<n and 0<=r+dr<m] for c in range(n) for r in range(m)]
 assert all(C[x]!=C[y] for x in range(n*m) for y in A[x])
 T={(x,y) for x in range(n*m) for y in range(n*m) if x!=y and C[x]==C[y]}
 for Q in comps(T,lambda z:[(x,y) for x in A[z[0]] for y in A[z[1]] if x!=y and C[x]==C[y]]):
  X={x for x,y in Q};Y={y for x,y in Q};assert not X&Y and not any(y in Y for x in X for y in A[x]);ncomp+=1
 njob+=1
print('PASS direct 13-row jobs',njob,'components',ncomp)
