#!/usr/bin/env python3
"""Exact symbolic Newton-polytope certificate for K_a + P3 + K_b, all a,b>=1.
Requires sympy 1.14.0; polynomial/rank arithmetic only, no numerical hull oracle.
"""
import sympy as s
from itertools import combinations
a,b,x,y=s.symbols('a b x y',integer=True,nonnegative=True)
CORE=((0,0),(1,0),(2,0),(2,1),(3,1))
def coord(a,b,r,t,m,e):
 S=a+b;P=a*b
 c1=r+t+m;c2=r*t+m*(r+t)+e;c3=m*r*t+e*(r+t);c4=e*r*t
 V=s.cancel(c4/P);U=s.cancel((c3-S*V)/P)
 X1=s.cancel((c2-S*U-V)/P);X0=s.cancel((c1-S*X1-U)/b)
 return X0,X1,U,V
def positive(z,repl,gens):
 n,d=s.fraction(s.cancel(z.subs(repl,simultaneous=True)))
 assert all(c>=0 for c in s.Poly(n,*gens).coeffs()), ('num',z,n)
 assert all(c>=0 for c in s.Poly(d,*gens).coeffs()), ('den',z,d)
 assert d.subs(dict.fromkeys(gens,0))>0
def generic():
 k=0
 for r,t in ((0,0),(a,0),(0,b),(a,b)):
  for m,e in CORE:
   X0,X1,U,V=coord(a,b,r,t,m,e)
   for g in (X0,1-X0-X1,V,X1-V,U-2*V,2*X1+V-U):
    positive(g,{a:x+3,b:x+y+3},(x,y));k+=1
 assert k==120
 print('PASS generic a>=3, b>=a: 120 exact symbolic inequalities')
def small(a):
 b=s.symbols('b',integer=True,positive=True)
 extra={1:((3,2,-1,1),(2,1,0,-1)),
        2:((2,0,1,-2),(8,2,-1,1),(5,1,0,-1))}[a]
 k=0
 for r,t in ((0,0),(a,0),(0,b),(a,b)):
  for m,e in CORE:
   X0,X1,U,V=coord(a,b,r,t,m,e)
   gaps=(V,U-2*V,2*X1-U+V,X1-V,
        *(sum(c*z for c,z in zip(row,(X0,X1,U,V))) for row in extra),
        1-X0-X1)
   for g in gaps:positive(g,{b:x+3},(x,));k+=1
 assert k==(140 if a==1 else 160)
 W=tuple(s.Rational(z,a*a) for z in (a*a-3*a+1,3*a-1))+(s.Rational(1,a),s.Integer(0))
 R=(-1,2,0,0) if a==1 else (0,1,0,0)
 V=[s.Matrix(z) for z in ((0,0,0,0),(1,0,0,0),R,W,(0,1,2,0),(0,1,2,1),(0,1,3,1))]
 F=facets(V)
 assert len(F)==(7 if a==1 else 8)
 E,T=faces(V,F)
 assert len(T)==(14 if a==1 else 17)
 assert len(E)==(16 if a==1 else 17)
 connected(E,T)
 print('PASS boundary a=',a,'b>=3; symbolic inequalities',k,'facets',len(F),'edges',len(E),'triangles',len(T))
def facets(V):
 F={}
 for ids in combinations(range(len(V)),4):
  M=s.Matrix.hstack(*[V[k]-V[ids[0]] for k in ids[1:]])
  ns=M.T.nullspace()
  if len(ns)!=1:continue
  n=ns[0];g=[n.dot(v-V[ids[0]]) for v in V]
  if all(z>=0 for z in g) or all(z<=0 for z in g):
   if all(z<=0 for z in g):n=-n
   ids0=tuple(j for j,v in enumerate(V) if n.dot(v-V[ids[0]])==0)
   if s.Matrix.hstack(*[V[k]-V[ids0[0]] for k in ids0[1:]]).rank()==3:
    F[ids0]=(n,V[ids[0]])
 return F
def faces(V,F):
 f=list(F);E=set();T=set()
 for d in range(2,len(f)+1):
  for block in combinations(f,d):
   I=tuple(sorted(set.intersection(*map(set,block))))
   if len(I)<2:continue
   rank=s.Matrix.hstack(*[V[j]-V[I[0]] for j in I[1:]]).rank()
   if rank==1:
    assert len(I)==2;E.add(I)
   elif rank==2 and len(I)==3:T.add(I)
 return E,T
def connected(E,T):
 assert all(e in {tuple(sorted(z)) for t in T for z in combinations(t,2)} for e in E)
 adj={e:set() for e in E}
 for t in T:
  et={tuple(sorted(z)) for z in combinations(t,2)}
  assert et<=E
  for e in et:adj[e].update(et-{e})
 seen=set();todo=[next(iter(E))]
 while todo:
  v=todo.pop()
  if v in seen:continue
  seen.add(v);todo.extend(adj[v]-seen)
 assert seen==E
def finite():
 cases={(1,1):[(0,0,0,0),(2,0,0,0),(3,1,0,0),(3,2,0,0),(4,4,1,0),(4,5,2,0),(4,6,4,1),(5,8,5,1)],
 (1,2):[(0,0,0,0),(2,0,0,0),(3,1,0,0),(4,4,0,0),(5,7,2,0),(5,8,4,0),(5,9,7,2),(6,12,9,2)],
 (2,2):[(0,0,0,0),(2,0,0,0),(3,1,0,0),(4,4,0,0),(5,7,2,0),(6,12,8,0),(6,13,12,4),(7,17,16,4)]}
 for (a,b),vertices in cases.items():
  V=[s.Matrix(z) for z in vertices]
  support={(r+t+m,r*t+m*(r+t)+e,m*r*t+e*(r+t),e*r*t)
           for r in range(a+1) for t in range(b+1) for m,e in CORE}
  assert set(vertices)<=support
  F=facets(V)
  for n,o in F.values():
   assert all(n.dot(s.Matrix(p)-o)>=0 for p in support)
  E,T=faces(V,F);connected(E,T)
  assert any(v[1]==1 for v in V)
  assert (len(support),len(F),len(E),len(T))=={
   (1,1):(11,10,21,21),(1,2):(16,10,21,21),(2,2):(19,12,22,25)}[(a,b)]
  print('PASS finite',a,b,'support',len(support),'facets',len(F),'edges',len(E),'triangles',len(T))
if __name__=='__main__':
 assert s.__version__=='1.14.0'
 generic();small(1);small(2);finite()
 print('ALL exact rational certificates PASS: full absolute family all positive a,b')
