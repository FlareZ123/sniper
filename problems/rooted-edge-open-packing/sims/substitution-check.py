#!/usr/bin/env python3
"""Independent exact subset checks of substitution and rooted attachment formulas."""
import itertools
import random
from functools import lru_cache
import networkx as nx

def maskgraph(G):
 return tuple(sum(1<<j for j in G[i]) for i in range(len(G)))

def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b

@lru_cache(None)
def alpha(N):
 return max(s.bit_count() for s in range(1<<len(N)) if all(not(N[i]&s) for i in bits(s)))

@lru_cache(None)
def rho(N, mask=None):
 if mask is None:mask=(1<<len(N))-1
 best=0
 s=mask
 while True:
  ds=[(N[i]&s).bit_count() for i in bits(s)]
  big=sum(1<<i for i,d in zip(bits(s),ds) if d>=2)
  if not any(N[i]&big for i in bits(big)):best=max(best,sum(ds)//2)
  if not s:break
  s=(s-1)&mask
 return best

def quota(N,A,R):
 best=0
 for s in range(1<<len(N)):
  D={i:(N[i]&s).bit_count() for i in bits(s)}
  if any(D[i]>=2 and any(D[j]>=2 for j in bits(N[i]&s)) for i in D):continue
  q=0
  for i,d in D.items():
   if d==0:q+=R[i]
   elif d==1:
    j=(N[i]&s).bit_length()-1
    if D[j]>=2:q+=A[i]
    elif i<j:q+=max(A[i],A[j])
  best=max(best,q)
 return best

def join(N,graphs,roots=None):
 offsets=[0]
 for H in graphs:offsets.append(offsets[-1]+len(H))
 P=[0]*offsets[-1]
 for i,H in enumerate(graphs):
  for h,adj in enumerate(H):P[offsets[i]+h]|=adj<<offsets[i]
 for i,Nb in enumerate(N):
  for j in bits(Nb):
   if roots is None:
    for h in range(offsets[i],offsets[i+1]):P[h]|=((1<<len(graphs[j]))-1)<<offsets[j]
   else:P[offsets[i]+roots[i]]|=1<<(offsets[j]+roots[j])
 return tuple(P)

@lru_cache(None)
def local_root(H,v):
 full=(1<<len(H))-1;root=1<<v;A=rho(H,full^root);D=rho(H,full&~(root|H[v]));R=rho(H)
 C=0
 for s in range(1<<len(H)):
  if not s&root:continue
  ds={i:(H[i]&s).bit_count() for i in bits(s)}
  if any(ds[i]>=2 and any(ds[j]>=2 for j in bits(H[i]&s)) for i in ds):continue
  if any(ds[j]>=2 for j in bits(H[v]&s)):continue
  C=max(C,sum(ds.values())//2)
 return A,D,R,C

def rooted_quota(N,params):
 best=0
 for s in range(1<<len(N)):
  Dg={i:(N[i]&s).bit_count() for i in bits(s)}
  if any(Dg[i]>=2 and any(Dg[j]>=2 for j in bits(N[i]&s)) for i in Dg):continue
  q=sum(params[i][0] for i in range(len(N)) if i not in Dg)
  for i,d in Dg.items():
   A,D,R,C=params[i]
   if d==0:q+=R
   elif d>=2:q+=C+d
   else:
    j=(N[i]&s).bit_length()-1
    if Dg[j]>=2:q+=D
    elif i<j:q+=1+max(C+params[j][1],D+params[j][3])
  best=max(best,q)
 return best

atlas=[maskgraph(G) for G in nx.graph_atlas_g() if 1<=len(G)<=4]
hosts=[G for G in atlas if len(G)<=3];fibers=hosts[:]
lex_count=root_count=0
for G in hosts:
 for graphs in itertools.product(fibers,repeat=len(G)):
  P=join(G,graphs);pred=quota(G,[alpha(H) for H in graphs],[rho(H) for H in graphs]);assert pred==rho(P),(G,graphs,pred,rho(P));lex_count+=1
  for roots in itertools.product(*(range(len(H)) for H in graphs)):
   P=join(G,graphs,roots);pred=rooted_quota(G,[local_root(H,v) for H,v in zip(graphs,roots)]);assert pred==rho(P),(G,graphs,roots,pred,rho(P));root_count+=1
for G in atlas:
 for H in atlas:
  if len(G)*len(H)>12:continue
  graphs=[H]*len(G);P=join(G,graphs);assert quota(G,[alpha(H)]*len(G),[rho(H)]*len(G))==rho(P);lex_count+=1
rng=random.Random(3505)
for _ in range(1000):
 n=rng.randrange(4,6);gg=nx.Graph();gg.add_nodes_from(range(n));gg.add_edges_from((i,j) for i in range(n) for j in range(i+1,n) if rng.random()<0.45);G=maskgraph(gg)
 graphs=[rng.choice(atlas) for i in range(n)]
 if sum(map(len,graphs))>14:continue
 P=join(G,graphs);assert quota(G,[alpha(H) for H in graphs],[rho(H) for H in graphs])==rho(P);lex_count+=1
 roots=[rng.randrange(len(H)) for H in graphs];P=join(G,graphs,roots);assert rooted_quota(G,[local_root(H,v) for H,v in zip(graphs,roots)])==rho(P);root_count+=1
print('lex substitution direct checks:',lex_count)
print('heterogeneous rooted direct checks:',root_count)
