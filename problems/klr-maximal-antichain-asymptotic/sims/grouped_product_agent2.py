#!/usr/bin/env python3
"""Finite instances of grouped transversal products; prime-field implementation.
The proof in the manuscript covers arbitrary rings with unit slope differences.
"""
from itertools import product,combinations
from math import comb
from fractions import Fraction

def groups(r,p):
 assert p%r==1
 g=next(x for x in range(1,p) if pow(x,r,p)==1 and len({pow(x,k,p) for k in range(r)})==r)
 S=[pow(g,k,p) for k in range(r)]
 seen=set();orbits=[]
 for b in range(1,p):
  if b in seen:continue
  orbit=[b*x%p for x in S];assert len(set(orbit))==r;seen.update(orbit);orbits.append(orbit)
 G=[]
 for a in range(p):
  for orbit in orbits:
   for j in range(0,r,2):
    G.append(tuple(tuple((a+i*b)%p for i in S) for b in orbit[j:j+2]))
 assert len(G)==(r+1)//2*p*(p-1)//r
 # Independently enumerate induced coordinate transversals, and all pair coverage.
 cover={}
 for h,group in enumerate(G):
  lists=[sorted({x[i] for x in group}) for i in range(r)]
  actual={x for x in product(*lists) if len(set(x))==r}
  assert actual==set(group)
  for x in actual:
   for i,j in combinations(range(r),2):
    key=(i,j,x[i],x[j]);assert key not in cover;cover[key]=(h,x)
 assert len(cover)==comb(r,2)*p*(p-1)
 assert all((i,j,a,b) in cover for i,j in combinations(range(r),2) for a in range(p) for b in range(p) if a!=b)
 return G

def graph_check(r,p,d=2):
 G=groups(r,p);h=d//2
 assert d%2==0 and d>=2
 B=list(product(range(p),repeat=d));A=list(product(range(len(G)),repeat=h))
 parts=[B]*r+[A]*2
 masks=[];nodes=[]
 for i,P in enumerate(parts):
  for x in P:nodes.append((i,x))
 N=len(nodes);adj=[set() for _ in nodes];edges=set()
 def adjacent(a,b):
  i,x=a;j,y=b
  if i==j:return False
  if i>j:return adjacent(b,a)
  if j<r:return all(u!=v for u,v in zip(x,y))
  if i>=r:return True
  start=(j-r)*h
  return all(x[start+k] in {v[i] for v in G[z]} for k,z in enumerate(y))
 for i,j in combinations(range(N),2):
  if adjacent(nodes[i],nodes[j]):adj[i].add(j);adj[j].add(i);edges.add((i,j))
 found=0;covered=set();bulk_mult={}
 # Each maximum-size clique has one vertex per independent part. Search
 # auxiliary parts first, then all bulk parts, with adjacency intersections.
 offsets=[0]
 for P in parts:offsets.append(offsets[-1]+len(P))
 partids=[set(range(offsets[i],offsets[i+1])) for i in [r,r+1]+list(range(r))]
 def dfs(Q,C):
  nonlocal found
  if len(Q)==r+2:
   found+=1
   for i,j in combinations(sorted(Q),2):
    covered.add((i,j))
    if nodes[j][0]<r:bulk_mult[(i,j)]=bulk_mult.get((i,j),0)+1
   return
  for v in C&partids[len(Q)]:dfs(Q+[v],C&adj[v])
 dfs([],set(range(N)))
 T=(p*(p-1))**d;L=len(G)
 exp_e=comb(r,2)*T+L**d+2*r*p**h*(p*(p-1))**h
 assert N==r*p**d+2*L**h and found==T and len(edges)==exp_e
 assert covered==edges and len(bulk_mult)==comb(r,2)*T and set(bulk_mult.values())=={1}
 print('explicit',r,p,d,'n',N,'edges',len(edges),'cliques',found,'all edges covered',flush=True)

def formula(r,m,d):
 assert d%2==0 and (m-1)%r==0
 L=(r+1)//2*m*(m-1)//r
 n=r*m**d+2*L**(d//2);t=(m*(m-1))**d
 e=comb(r,2)*t+L**d+2*r*m**(d//2)*(m*(m-1))**(d//2)
 return n,e,t

if __name__=='__main__':
 for r,p in [(3,7),(4,5),(5,11),(6,7),(7,29),(8,17)]:
  G=groups(r,p);print('base',r,p,'labels',len(G),'tuples',sum(map(len,G)),flush=True)
 for r,p in [(3,7),(4,5),(6,7)]:graph_check(r,p)
 for r,m,d in [(3,1009,20),(4,101,8),(5,101,8)]:
  n,e,t=formula(r,m,d);l=r+2;s=(l//2)*((l+1)//2)
  assert Fraction(e-t,n*n)>Fraction(s-1,4*s)
  print('finite coefficient violation',l,m,d,'n digits',len(str(n)),'(e-t)/n^2',float(Fraction(e-t,n*n)),'threshold',float(Fraction(s-1,4*s)),flush=True)
