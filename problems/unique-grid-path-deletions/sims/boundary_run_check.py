from itertools import product
import random

def components(S):
 S=set(S)
 while S:
  W={S.pop()}; stack=list(W)
  while stack:
   x,y=stack.pop()
   for dx,dy in product((-1,0,1),repeat=2):
    p=x+dx,y+dy
    if p in S:S.remove(p);W.add(p);stack.append(p)
  yield W

def verify(m,n,S):
 T={p for p in S if min(p)==1}
 I=S-T
 t={p:(p[0]-1 if p[1]==1 else 1-p[1]) for p in T}
 order=sorted(t.values()); run={}; k=0; prev=None
 for v in order:
  if prev is None or v!=prev+1:k+=1
  run[v]=k;prev=v
 rootruns={run[t[p]] for p in T if p[0]==m or p[1]==n}
 specials=0
 for W in components(I):
  adj={run[t[p]] for p in T if any(max(abs(p[0]-q[0]),abs(p[1]-q[1]))==1 for q in W)}
  b=int(any(x==m or y==n for x,y in W) and not(adj&rootruns))
  spec=int((2,2) in W or {(2,3),(3,2)}<=W)
  specials+=spec
  assert len(adj)+b <= len(W)+1+spec,(m,n,S,W,adj,b,spec)
 assert specials<=1
 if (1,1) in S and all(any(x==m or y==n for x,y in W) for W in components(S)):
  assert k<=len(I)+1+len(rootruns),(m,n,S,k,len(I),rootruns)
  E={(0,u) for u in range(m) if (u,1) in T or (u+1,1) in T}|{(1,v) for v in range(n) if (1,v) in T or (1,v+1) in T}
  assert len(E)<=len(S)+3
  if len(E)==m+n:assert len(S)>=m+n-3

if __name__=='__main__':
 P=list(product(range(1,5),repeat=2))
 for z in range(1<<len(P)):verify(4,4,{p for i,p in enumerate(P) if z>>i&1})
 print('exhausted all 65536 subsets of 4x4',flush=True)
 rng=random.Random(22)
 for i in range(30000):
  m=rng.randrange(4,13); n=rng.randrange(4,13); d=rng.random()
  S={p for p in product(range(1,m+1),range(1,n+1)) if rng.random()<d}
  verify(m,n,S)
 print('random 30000 additional rectangles passed',flush=True)
