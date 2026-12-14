#!/usr/bin/env python3
"""Exact finite convex-hull, facet and triangular incidence certificate.
All diamond/paw K_a+core+K_b cases 1<=a<=b<=3. Rational SymPy only.
"""
import sympy as sp
from itertools import combinations
CORES={'diamond':((0,0),(1,0),(2,0),(2,1),(3,0),(3,1),(4,1)),
       'paw':((0,0),(1,0),(2,0),(2,1),(3,0),(3,1),(3,2),(4,2))}
V={
('diamond',1,1):[(0,0,0,0),(3,0,0,0),(4,1,0,0),(4,3,0,0),(4,6,4,1),(5,5,1,0),(5,7,3,0),(6,10,6,1)],
('diamond',1,2):[(0,0,0,0),(3,0,0,0),(4,1,0,0),(5,6,0,0),(5,9,7,2),(6,9,2,0),(6,11,6,0),(7,15,11,2)],
('diamond',1,3):[(0,0,0,0),(3,0,0,0),(4,1,0,0),(6,9,0,0),(6,12,10,3),(7,13,3,0),(7,15,9,0),(8,20,16,3)],
('diamond',2,2):[(0,0,0,0),(3,0,0,0),(4,1,0,0),(5,6,0,0),(6,9,2,0),(6,13,12,4),(7,16,12,0),(8,21,20,4)],
('diamond',2,3):[(0,0,0,0),(3,0,0,0),(4,1,0,0),(6,9,0,0),(7,13,3,0),(7,17,17,6),(8,21,18,0),(9,27,29,6)],
('diamond',3,3):[(0,0,0,0),(3,0,0,0),(4,1,0,0),(6,9,0,0),(7,13,3,0),(8,22,24,9),(9,27,27,0),(10,34,42,9)],
('paw',1,1):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(4,3,0,0),(5,6,2,0),(5,7,3,0),(5,9,7,2),(6,11,8,2)],
('paw',1,2):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(5,6,0,0),(6,10,4,0),(6,11,6,0),(6,13,12,4),(7,16,14,4)],
('paw',1,3):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(6,9,0,0),(7,14,6,0),(7,15,9,0),(7,17,17,6),(8,21,20,6)],
('paw',2,2):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(5,6,0,0),(6,10,4,0),(7,16,12,0),(7,18,20,8),(8,22,24,8)],
('paw',2,3):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(6,9,0,0),(7,14,6,0),(8,21,18,0),(8,23,28,12),(9,28,34,12)],
('paw',3,3):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(6,9,0,0),(7,14,6,0),(9,27,27,0),(9,29,39,18),(10,35,48,18)]}
COUNTS={
('diamond',1,1):(17,10,21,21),('diamond',1,2):(26,10,21,21),('diamond',1,3):(33,10,21,21),
('diamond',2,2):(31,12,22,25),('diamond',2,3):(42,12,22,25),('diamond',3,3):(46,12,22,25),
('paw',1,1):(18,11,21,22),('paw',1,2):(27,12,22,25),('paw',1,3):(35,12,22,25),
('paw',2,2):(32,10,21,21),('paw',2,3):(44,10,21,21),('paw',3,3):(49,12,22,25)}
def support(a,b,core):
 return {(r+s+m,r*s+m*(r+s)+e,m*r*s+e*(r+s),e*r*s)
         for r in range(a+1) for s in range(b+1) for m,e in core}
def facets(V):
 F={}
 for ids in combinations(range(len(V)),4):
  M=sp.Matrix.hstack(*[V[k]-V[ids[0]] for k in ids[1:]])
  ns=M.T.nullspace()
  if len(ns)!=1:continue
  n=ns[0];g=[n.dot(v-V[ids[0]]) for v in V]
  if all(z>=0 for z in g) or all(z<=0 for z in g):
   if all(z<=0 for z in g):n=-n
   ind=tuple(j for j,v in enumerate(V) if n.dot(v-V[ids[0]])==0)
   if sp.Matrix.hstack(*[V[j]-V[ind[0]] for j in ind[1:]]).rank()==3:
    F[ind]=(n,V[ids[0]])
 return F
def faces(V,F):
 f=list(F);edges=set();tri=set()
 for d in range(2,len(f)+1):
  for block in combinations(f,d):
   I=tuple(sorted(set.intersection(*map(set,block))))
   if len(I)<2:continue
   rank=sp.Matrix.hstack(*[V[j]-V[I[0]] for j in I[1:]]).rank()
   if rank==1:
    assert len(I)==2;edges.add(I)
   elif rank==2 and len(I)==3:tri.add(I)
 return edges,tri
def connected(E,T):
 assert E and E<={tuple(sorted(q)) for t in T for q in combinations(t,2)}
 adj={e:set() for e in E}
 for t in T:
  et={tuple(sorted(q)) for q in combinations(t,2)}
  assert et<=E
  for e in et:adj[e].update(et-{e})
 seen=set();todo=[next(iter(E))]
 while todo:
  u=todo.pop()
  if u in seen:continue
  seen.add(u);todo.extend(adj[u]-seen)
 assert seen==E
if __name__=='__main__':
 assert sp.__version__=='1.14.0'
 for (name,a,b),verts in V.items():
  v=[sp.Matrix(z) for z in verts]
  s=support(a,b,CORES[name])
  assert set(verts)<=s
  F=facets(v)
  assert all(n.dot(sp.Matrix(c)-o)>=0 for n,o in F.values() for c in s)
  E,T=faces(v,F);connected(E,T)
  assert sp.igcd(*[z[0] for z in verts])==1
  assert (len(s),len(F),len(E),len(T))==COUNTS[(name,a,b)]
  print('PASS',name,a,b,'support',len(s),'facets',len(F),'edges',len(E),'triangles',len(T))
 print('ALL 12 exact finite geometry checks PASS')
