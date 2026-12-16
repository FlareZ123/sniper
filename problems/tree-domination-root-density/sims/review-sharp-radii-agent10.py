#!/usr/bin/env python3
"""Exact replay of extremal polynomials and small-tree equality profiles."""
import networkx as nx
import sympy as sp
z=sp.Symbol('z')
def add(a,b):
 return [(a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b)))]
def neg(a):return [-v for v in a]
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]+=x*y
 return c
def prod(xs):
 a=[1]
 for b in xs:a=mul(a,b)
 return a
def state(G,v,parent=None):
 cs=[state(G,w,v) for w in G[v] if w!=parent]
 A=[0]+prod(add(add(a,b),c) for a,b,c in cs)
 C=prod(b for a,b,c in cs)
 B=add(prod(add(a,b) for a,b,c in cs),neg(C))
 return A,B,C
def poly(G):
 A,B,C=state(G,next(iter(G)))
 return sp.Poly(sum(c*z**i for i,c in enumerate(add(A,B))),z)
def brute(G):
 ns=list(G);n=len(ns);neigh=[]
 for v in ns:neigh.append(sum(1<<ns.index(w) for w in [v,*G[v]]))
 a=[0]*(n+1);coverage=[0]*(1<<n)
 for s in range(1,1<<n):
  b=s&-s;coverage[s]=coverage[s-b]|neigh[b.bit_length()-1]
  if coverage[s]==(1<<n)-1:a[s.bit_count()]+=1
 return sp.Poly(sum(c*z**i for i,c in enumerate(a)),z)
def main():
 p2=sp.Poly(z*z+3*z+1,z)
 p4=sp.Poly((1+z)*(z*z+3*z+1)**2-z*z,z)
 p5=sp.Poly(z**4+6*z**3+13*z*z+10*z+1,z)
 t4=nx.Graph([(0,1),(0,2),(1,3),(1,4),(2,5),(2,6)])
 assert poly(nx.path_graph(3))==sp.Poly(z,z)*p2
 assert poly(t4)==sp.Poly(z*z,z)*p4
 assert poly(nx.path_graph(6))==sp.Poly(z*z,z)*p5
 assert all(p.is_irreducible for p in (p2,p4,p5))
 t=sp.Symbol('t')
 F4=(1-t)*(1-3*t+t*t)**2-t*t
 F5=(1-t)**2-t*(2-t)**3
 assert F4.subs(t,sp.Rational(1,4))>0>F4.subs(t,sp.Rational(13,50))
 assert F5.subs(t,sp.Rational(1,10))>0>F5.subs(t,sp.Rational(1,8))
 checked=0;direct=0;counts=[0,0,0]
 for n in range(2,13):
  for G in nx.nonisomorphic_trees(n):
   d=nx.diameter(G);P=poly(G)
   if n<=9:assert P==brute(G);direct+=1
   if d<=3:
    eq=(n==3 and d==2) or (d==3 and any(G.degree(v)==3 and G.degree(w)>=2 for v,w in G.edges())) or (d==3 and any(G.degree(w)==3 and G.degree(v)>=2 for v,w in G.edges()))
    assert P.rem(p2).is_zero==eq,(n,d,P,eq)
    counts[0]+=eq
   if d<=4:
    eq=nx.is_isomorphic(G,t4)
    assert P.rem(p4).is_zero==eq,(n,d,P,eq)
    counts[1]+=eq
   if d<=5:
    eq=(n==6 and d==5)
    assert P.rem(p5).is_zero==eq,(n,d,P,eq)
    counts[2]+=eq
   checked+=1
 print('exact extremal polynomials:',p2.as_expr(),p4.as_expr(),p5.as_expr())
 print(f'{checked} unlabeled trees checked through n=12, {direct} brute-force domination polynomials through n=9, equality counts {counts}: PASS')
if __name__=='__main__':main()
