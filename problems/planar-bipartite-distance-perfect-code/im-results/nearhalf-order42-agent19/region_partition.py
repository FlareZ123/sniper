#!/usr/bin/env python3
import ordinary_balance as B,region_budget as R,collections as C,itertools as I,functools as F
G=B.G;INF=10**8
@F.lru_cache(maxsize=200000)
def block_cost(w,r=0):
 c=w[0][1];cnt=C.Counter(t for t,i,s in w);a,b,z,d,e,f=[cnt[t] for t in 'ABCDEF'];u=r+f+z-b;v=r+f+a+e-d-b
 if min(u,v)<0 or (r+a+b+d+f)%2:return INF
 if not G.parity(w,r,u,v,True):return INF
 if r==u==v==0:
  if not G.emptyword(G.changed_word(w)) or not all(G.emptyword([q for t,c,s in w if (q:=G.L[t,s,i]) is not None]) for i in range(len(G.H))):return INF
 ds=[0]*20
 for t,i,s in w:ds[B.ZI[B.LAB[t,s]]]+=(-1)**s
 best=INF
 for fa,ua,va in I.product(range(r+1),range(u+1),range(v+1)):
  z=ds.copy()
  for t,x,y in [('F',fa,r-fa),('U',ua,u-ua),('V',va,v-va)]:z[B.ZI[B.LAB[t,0]]]+=x;z[B.ZI[B.LAB[t,1]]]-=y
  x=B.minimal(tuple(z))
  if x is not None:best=min(best,sum(x))
 return best
@F.lru_cache(maxsize=200000)
def part_cost(w):
 if not w:return 0
 pos=[i for i in range(1,len(w)) if w[i][1]==w[0][1]];best=INF
 for mask in range(1<<len(pos)):
  inds=[0]+[p for i,p in enumerate(pos) if mask>>i&1];ww=tuple(w[i] for i in inds)
  s=block_cost(ww)
  if s>=best:continue
  for a,b in zip(inds,inds[1:]+[len(w)]):
   s+=part_cost(w[a+1:b])
   if s>=best:break
  best=min(best,s)
 return best
@F.lru_cache(maxsize=100000)
def disk_cost(w,internal):
 q=R.region(w,internal)
 if internal==0:q=max(q,part_cost(w))
 return q
@F.lru_cache(maxsize=50000)
def annular_cost(w1,w2,internal=0):
 bound=R.region(w1+w2,internal)
 if internal:return bound
 if bound>=INF:return INF
 best=part_cost(w1)+part_cost(w2)
 for a,x in enumerate(w1):
  for b,y in enumerate(w2):
   if x[1]!=y[1]:continue
   for rev in (0,1):
    z1=w1[a+1:]+w1[:a];z2=w2[b+1:]+w2[:b]
    if rev:z2=z2[::-1]
    w=z1+z2;pos=[i for i,z in enumerate(w) if z[1]==x[1]]
    for mask in range(1<<len(pos)):
     inds={p for i,p in enumerate(pos) if mask>>i&1};ww=(x,y)+tuple(w[i] for i in sorted(inds))
     s=block_cost(ww)
     if s>=best:continue
     rr=tuple(z for i,z in enumerate(w) if i not in inds);best=min(best,s+part_cost(rr))
 return max(bound,best)
