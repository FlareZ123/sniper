#!/usr/bin/env python3
"""Scalar bounded integral local lifting, via label enumeration and difference constraints."""
from itertools import permutations
from functools import lru_cache
from reconstruct30 import reconstruct,views
from bounded_gap30 import construct,all_views
import argparse,json,random

@lru_cache(None)
def model(n):
 P=list(permutations(range(n)));V=all_views(n);pairs=list(permutations(range(n),2));tr=list(permutations(range(n),3));B,_,_=reconstruct(n);return P,V,pairs,tr,B

def normalize(n,h):
 P,V,pairs,tr,B=model(n);assert set(h)==set(P)
 W={v:sum(a*h[p] for p,a in f.items()) for v,f in B.items()}
 if any(sum(W[v] for v in views(p))!=h[p] for p in P):return None
 L={p:W[(-1,)+p] for p in pairs};J={p:W[p]-L[p[1:]]+L[p[:2]] for p in tr};K={p:W[p+(-1,)]+L[p] for p in pairs}
 return J,K

def graph(n,J,K,A,lo,hi):
 """Arc (u,v,w) encodes ell_v-ell_u<=w; root is fixed to zero by shift."""
 _,_,pairs,tr,_=model(n);pi={p:i+1 for i,p in enumerate(pairs)};E=[];T=sum(A)
 for p in pairs:
  i=pi[p];l=(-1,)+p;r=p+(-1,);a,b=p;P=K[p]-T+A[a]+A[b]
  E.extend(((0,i,hi[l]),(i,0,-lo[l]),(0,i,P-lo[r]),(i,0,hi[r]-P)))
 for a,b,c in tr:
  p,q=pi[a,b],pi[b,c];j=J[a,b,c]+A[a]
  E.extend(((q,p,j-lo[a,b,c]),(p,q,hi[a,b,c]-j)))
 return len(pi)+1,E

def potentials(N,E):
 """Return integral potentials or explicit negative directed cycle of arc indices."""
 d=[0]*N;pred=[-1]*N
 for _ in range(N):
  x=-1
  for i,(u,v,w) in enumerate(E):
   if d[v]>d[u]+w:d[v]=d[u]+w;pred[v]=i;x=v
  if x<0:
   assert all(d[v]-d[u]<=w for u,v,w in E)
   return [z-d[0] for z in d],None
 assert x>=0
 for _ in range(N):assert pred[x]>=0;x=E[pred[x]][0]
 cycle=[];y=x
 while True:
  i=pred[y];assert i>=0;cycle.append(i);y=E[i][0]
  if y==x:break
  assert len(cycle)<=N
 cycle=cycle[::-1];assert all(E[i][1]==E[j][0] for i,j in zip(cycle,cycle[1:]+cycle[:1]));assert sum(E[i][2] for i in cycle)<0
 return None,cycle

def lift_scalar(n,h,U=None,lower=None,upper=None):
 """U=None allows any nonnegative integer; per-view bounds may tighten further."""
 P,V,pairs,tr,B=model(n);assert set(h)==set(P) and all(isinstance(z,int) and z>=0 for z in h.values())
 nk=normalize(n,h)
 if nk is None:return None,{'reason':'linear consistency'}
 J,K=nk;lo={v:0 if lower is None else lower[v] for v in V};hi={v:max(h.values()) if U is None else U for v in V}
 if upper is not None:hi={v:min(hi[v],upper[v]) for v in V}
 for p in P:
  for v in views(p):hi[v]=min(hi[v],h[p])
 if any(lo[v]>hi[v] for v in V):return None,{'reason':'invalid view bounds'}
 domain=[]
 for a in range(n):
  mn=max(lo[a,b,c]-J[a,b,c]-hi[-1,b,c]+lo[-1,a,b] for x,b,c in tr if x==a)
  mx=min(hi[a,b,c]-J[a,b,c]-lo[-1,b,c]+hi[-1,a,b] for x,b,c in tr if x==a)
  if mn>mx:return None,{'reason':'empty label domain','label':a}
  domain.append(range(mn,mx+1))
 order=sorted(range(n),key=lambda a:(len(domain[a]),a));A={};stats={'domains':[(d.start,d.stop-1) for d in domain],'nodes':0,'pruned':0,'negative cycles':0,'leaves':0};fail=[]
 def possible():
  for d,e in pairs:
   mn=sum(A[a] if a in A else domain[a].start for a in range(n) if a not in (d,e));mx=sum(A[a] if a in A else domain[a].stop-1 for a in range(n) if a not in (d,e));l=(-1,d,e);r=(d,e,-1)
   if mn>K[d,e]-lo[l]-lo[r] or mx<K[d,e]-hi[l]-hi[r]:return False
  return True
 def dfs(i):
  stats['nodes']+=1
  if i==n:
   stats['leaves']+=1;aa=[A[a] for a in range(n)];N,E=graph(n,J,K,aa,lo,hi);x,C=potentials(N,E)
   if x is None:
    stats['negative cycles']+=1;fail.append((aa,C,sum(E[j][2] for j in C)));return None
   ell={p:x[j+1] for j,p in enumerate(pairs)};T=sum(aa)
   Z={(-1,)+p:ell[p] for p in pairs}|{p+(-1,):K[p]-ell[p]-T+aa[p[0]]+aa[p[1]] for p in pairs}|{p:J[p]+ell[p[1:]]-ell[p[:2]]+aa[p[0]] for p in tr}
   assert all(lo[v]<=Z[v]<=hi[v] for v in V);assert all(sum(Z[v] for v in views(p))==h[p] for p in P);return Z
  a=order[i]
  for z in domain[a]:
   A[a]=z
   if possible():
    x=dfs(i+1)
    if x is not None:return x
   else:stats['pruned']+=1
  del A[a];return None
 z=dfs(0)
 if z is None:stats['certified leaves']=fail
 return z,stats

def test():
 rng=random.Random(301211);count=0
 for n,U in ((5,1),(5,2),(6,1),(6,3),(7,1)):
  P,V,*_=model(n)
  for _ in range(10):
   x={v:rng.randrange(U+1) for v in V};h={p:sum(x[v] for v in views(p)) for p in P};y,s=lift_scalar(n,h,U);assert y is not None;count+=1
 for n in (5,6,7,8):
  W=construct(n);P,V,*_=model(n);h={p:sum(W[v] for v in views(p))//2 for p in P};x,s=lift_scalar(n,h,1);assert x is None;print('bounded gap',n,{k:v for k,v in s.items() if k!='certified leaves'},flush=True)
 print('valid randomized scalar lifts',count,flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--test',action='store_true');p.add_argument('--input');p.add_argument('--upper',type=int);a=p.parse_args()
 if a.test:test()
 else:
  z=json.load(open(a.input));n=z['n'];P,V,*_=model(n);h=dict(zip(P,z['histograms']));x,s=lift_scalar(n,h,a.upper);print(json.dumps({'lift':None if x is None else [x[v] for v in V],'stats':s},indent=2))
