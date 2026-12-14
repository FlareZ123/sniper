#!/usr/bin/env python3
"""Exact all-b (b>=4) Newton hull and triangle geometry for small a=1,2,3.
Full diamond/paw core, rational symbolic proof with SymPy 1.14.0.
"""
import sympy as sp
from itertools import combinations
B,T=sp.symbols('b t',integer=True,positive=True)
CORES={'diamond':((0,0),(1,0),(2,0),(2,1),(3,0),(3,1),(4,1)),
       'paw':((0,0),(1,0),(2,0),(2,1),(3,0),(3,1),(3,2),(4,2))}
V={
('diamond',1):[(0,0,0,0),(1,0,0,0),(-2,3,0,0),(0,1,2,1),(-2,3,1,0),(0,1,3,0),(0,1,4,1)],
('diamond',2):[(0,0,0,0),(1,0,0,0),(-sp.Rational(1,2),sp.Rational(3,2),0,0),(-sp.Rational(3,4),sp.Rational(7,4),sp.Rational(1,2),0),(0,1,2,1),(0,1,3,0),(0,1,4,1)],
('diamond',3):[(0,0,0,0),(1,0,0,0),(0,1,0,0),(-sp.Rational(2,9),sp.Rational(11,9),sp.Rational(1,3),0),(0,1,2,1),(0,1,3,0),(0,1,4,1)],
('paw',1):[(0,0,0,0),(1,0,0,0),(-2,3,0,0),(-1,2,2,0),(0,1,3,0),(0,1,3,2),(0,1,4,2)],
('paw',2):[(0,0,0,0),(1,0,0,0),(-sp.Rational(1,2),sp.Rational(3,2),0,0),(-sp.Rational(1,2),sp.Rational(3,2),1,0),(0,1,3,0),(0,1,3,2),(0,1,4,2)],
('paw',3):[(0,0,0,0),(1,0,0,0),(0,1,0,0),(-sp.Rational(1,9),sp.Rational(10,9),sp.Rational(2,3),0),(0,1,3,0),(0,1,3,2),(0,1,4,2)]}
EXPECTED={('diamond',1):(7,16,14,196),('diamond',2):(8,17,17,224),('diamond',3):(8,17,17,224),
          ('paw',1):(8,17,17,256),('paw',2):(7,16,14,224),('paw',3):(8,17,17,256)}
def facets(V):
 F={}
 for ids in combinations(range(len(V)),4):
  M=sp.Matrix.hstack(*[V[k]-V[ids[0]] for k in ids[1:]])
  ns=M.T.nullspace()
  if len(ns)!=1:continue
  n=ns[0];g=[n.dot(v-V[ids[0]]) for v in V]
  if all(z>=0 for z in g) or all(z<=0 for z in g):
   if all(z<=0 for z in g):n=-n
   ids0=tuple(j for j,v in enumerate(V) if n.dot(v-V[ids[0]])==0)
   if sp.Matrix.hstack(*[V[j]-V[ids0[0]] for j in ids0[1:]]).rank()==3:
    F[ids0]=(n,V[ids[0]])
 return F
def incidence(V,F):
 f=list(F);edges=set();tri=set()
 for d in range(2,len(f)+1):
  for block in combinations(f,d):
   I=tuple(sorted(set.intersection(*map(set,block))))
   if len(I)<2:continue
   rank=sp.Matrix.hstack(*[V[j]-V[I[0]] for j in I[1:]]).rank()
   if rank==1:
    assert len(I)==2;edges.add(I)
   elif rank==2 and len(I)==3:tri.add(I)
 adj={e:set() for e in edges}
 for t in tri:
  et={tuple(sorted(q)) for q in combinations(t,2)}
  assert et<=edges
  for e in et:adj[e].update(et-{e})
 seen=set();todo=[next(iter(edges))]
 while todo:
  u=todo.pop()
  if u in seen:continue
  seen.add(u);todo.extend(adj[u]-seen)
 assert seen==edges
 return len(edges),len(tri)
def coord(a,r,s,m,e):
 S=a+B;P=a*B
 c1=r+s+m;c2=r*s+m*(r+s)+e;c3=m*r*s+e*(r+s);c4=e*r*s
 v=sp.cancel(c4/P);u=sp.cancel((c3-S*v)/P)
 x1=sp.cancel((c2-S*u-v)/P);x0=sp.cancel((c1-S*x1-u)/B)
 return sp.Matrix((x0,x1,u,v))
def main():
 assert sp.__version__=='1.14.0'
 for (name,a),verts in V.items():
  vs=[sp.Matrix(z) for z in verts];F=facets(vs)
  edges,tri=incidence(vs,F)
  literal_support_corners=[coord(a,r,s,m,e) for r,s in ((0,0),(a,0),(0,B),(a,B)) for m,e in CORES[name]]
  assert all(any(all(sp.cancel(p[k]-q[k])==0 for k in range(4)) for q in literal_support_corners) for p in vs)
  count=0
  for r,s in ((0,0),(a,0),(0,B),(a,B)):
   for m,e in CORES[name]:
    pos=coord(a,r,s,m,e)
    for n,o in F.values():
     gap=sp.cancel(n.dot(pos-o))
     num,den=sp.fraction(sp.cancel(gap.subs(B,T+4)))
     assert all(k>=0 for k in sp.Poly(num,T).coeffs()),(name,a,r,s,m,e,gap)
     assert all(k>=0 for k in sp.Poly(den,T).coeffs()),(name,a,r,s,m,e,gap)
     assert den.subs(T,0)>0
     count+=1
  assert (len(F),edges,tri,count)==EXPECTED[(name,a)]
  print('PASS',name,'a=',a,'all b>=4, facets',len(F),'edges',edges,'triangle faces',tri,'inequalities',count)
 print('ALL 6 PARAMETER REGIMES PASS exactly')
if __name__=='__main__':main()
