#!/usr/bin/env python3
"""Exact all-b and finite Newton facet/triangle certificates for K_a+C4+K_b.
Uses SymPy 1.14.0 rational operations only; no numerical convex hull.
The a,b>=4 simplex case has a separate checker C4Simplex64.py.
"""
import sympy as sp
from itertools import combinations
from math import comb
t=sp.symbols('t',integer=True,nonnegative=True)
CORE=((0,0),(1,0),(2,0),(2,1),(3,1),(4,2))
def profile(a,b,r,s,m,e):
 return (r+s+m,r*s+m*(r+s)+e,m*r*s+e*(r+s),e*r*s)
def inverse(a,b,c):
 S=a+b;P=a*b
 c1,c2,c3,c4=c
 V=sp.cancel(c4/(2*P))
 U=sp.cancel((c3-(2*P+2*S)*V)/P)
 X1=sp.cancel((c2-S*U-(2*S+2)*V)/P)
 X0=sp.cancel((c1-S*X1-U-2*V)/b)
 return (X0,X1,U,V)
ROWS={
1:((0,0,0,1,0),(0,0,1,-2,0),(0,2,-1,0,0),(2,1,0,-1,0),(2,2,-1,0,0),(-1,-1,0,0,1)),
2:((0,0,0,1,0),(0,0,1,-2,0),(0,2,-1,0,0),(2,0,1,-2,0),(4,2,-1,0,0),(-1,-1,0,0,1)),
3:((0,0,0,1,0),(0,0,1,-2,0),(0,2,-1,0,0),(6,0,1,-2,0),(14,2,-1,0,0),(-1,-1,0,0,1))}
def boundary():
 b=sp.symbols('b',integer=True,positive=True)
 for a in (1,2,3):
  n=0
  for r,s in ((0,0),(a,0),(0,b),(a,b)):
   for m,e in CORE:
    vals=(*inverse(a,b,profile(a,b,r,s,m,e)),sp.Integer(1))
    for row in ROWS[a]:
     gap=sp.cancel(sum(x*y for x,y in zip(row,vals)))
     num,den=sp.fraction(sp.cancel(gap.subs(b,t+4)))
     assert all(k>=0 for k in sp.Poly(num,t).coeffs()),(a,r,s,m,e,row)
     assert all(k>=0 for k in sp.Poly(den,t).coeffs()),(a,r,s,m,e,row)
     assert den.subs(t,0)>0
     n+=1
  assert n==144
  R=(-1,2,0,0) if a==1 else (0,1,0,0)
  Q={1:(-1,2,2,0),2:(sp.Rational(-1,2),sp.Rational(3,2),1,0),
     3:(sp.Rational(-1,9),sp.Rational(10,9),sp.Rational(2,3),0)}[a]
  V=[sp.Matrix(x) for x in ((0,0,0,0),(1,0,0,0),R,Q,(0,1,2,0),(0,1,2,1))]
  F=facets(V)
  assert len(F)==6
  assert set(F)=={(0,1,2,3,4),(0,1,2,5),(0,1,4,5),
                  (0,2,3,5),(0,3,4,5),(1,2,3,4,5)}
  E,T=faces(V,F);connected(E,T)
  print('PASS a=',a,'b>=4: 144 symbolic inequalities, 6 pyramid facets, triangle-connected edges')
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
 edge_tri={tuple(sorted(e)) for u in T for e in combinations(u,2)}
 assert E<=edge_tri and E
 adj={e:set() for e in E}
 for u in T:
  ends={tuple(sorted(e)) for e in combinations(u,2)}
  assert ends<=E
  for e in ends:adj[e].update(ends-{e})
 seen=set();todo=[next(iter(E))]
 while todo:
  v=todo.pop()
  if v in seen:continue
  seen.add(v);todo.extend(adj[v]-seen)
 assert seen==E
CASES={
(1,1):[(0,0,0,0),(2,0,0,0),(3,2,0,0),(4,2,0,0),(4,5,2,0),(5,6,2,0),(6,11,8,2)],
(1,2):[(0,0,0,0),(2,0,0,0),(4,2,0,0),(4,4,0,0),(5,8,4,0),(6,10,4,0),(7,16,14,4)],
(1,3):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(5,6,0,0),(6,11,6,0),(7,14,6,0),(8,21,20,6)],
(2,2):[(0,0,0,0),(2,0,0,0),(4,2,0,0),(4,4,0,0),(6,10,4,0),(6,12,8,0),(8,22,24,8)],
(2,3):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(5,6,0,0),(7,14,6,0),(7,16,12,0),(9,28,34,12)],
(3,3):[(0,0,0,0),(3,0,0,0),(4,2,0,0),(6,9,0,0),(7,14,6,0),(8,21,18,0),(10,35,48,18)]}
COUNTS={(1,1):(14,7,16,14),(1,2):(21,8,17,17),(1,3):(31,8,17,17),
        (2,2):(25,8,17,17),(2,3):(39,8,17,17),(3,3):(45,8,17,17)}
def finite():
 for (a,b),vertices in CASES.items():
  V=[sp.Matrix(p) for p in vertices]
  support={profile(a,b,r,s,m,e)
           for r in range(a+1) for s in range(b+1) for m,e in CORE}
  assert set(vertices)<=support
  F=facets(V)
  for n,o in F.values():
   assert all(n.dot(sp.Matrix(c)-o)>=0 for c in support)
  E,T=faces(V,F);connected(E,T)
  full=(a+b+4,a*b+4*(a+b)+2,4*a*b+2*(a+b),2*a*b)
  assert tuple(sorted((vertices.index((0,0,0,0)),vertices.index(full)))) in E
  assert (len(support),len(F),len(E),len(T))==COUNTS[(a,b)]
  print('PASS finite',a,b,'support',len(support),'facets',len(F),'edges',len(E),'triangles',len(T))
if __name__=='__main__':
 assert sp.__version__=='1.14.0'
 boundary();finite()
 print('ALL C4 boundary geometry certificates PASS')
