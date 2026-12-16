#!/usr/bin/env python3
"""Exact leaf-distance extremal tests and concrete girth-six witness."""
from fractions import Fraction
from functools import lru_cache
import networkx as nx

def gamma(T):
 @lru_cache(None)
 def f(v,p,b,a):
  ch=[w for w in T[v] if w!=p]
  if b:return a+sum(min(f(w,v,a,0),f(w,v,a,1)) for w in ch)
  if not ch:return 10**9
  costs=[(f(w,v,a,0),f(w,v,a,1)) for w in ch]
  return a+sum(min(x,y) for x,y in costs)+min(y-min(x,y) for x,y in costs)
 return min(f(0,-1,0,0),f(0,-1,0,1))

def leaf_mean(T):
 A=[v for v in T if T.degree(v)==1]
 return Fraction(sum(sum(nx.single_source_shortest_path_length(T,v).values()) for v in A),len(A)*(len(T)-1))

def upper(n,h):
 l=n-h
 return Fraction(h+3,2)-Fraction(h+1,2*(n-1))-Fraction((h-1)*(l%2),2*l*(n-1))

def double_broom(h,l):
 T=nx.path_graph(h)
 for i in range(l):T.add_edge(0 if i<l//2 else h-1,len(T))
 return T

if __name__=='__main__':
 cnt=eq=bad=0;worst={}
 for n in range(3,15):
  for T in nx.nonisomorphic_trees(n):
   h=sum(T.degree(v)>1 for v in T);k=gamma(T);mu=leaf_mean(T);M=upper(n,h)
   assert mu<=M and mu<Fraction(h+3,2) and h<=k+2*(k//2)-2
   assert mu<k+Fraction(1-(k%2),2)
   cnt+=1;eq+=mu==M;bad+=mu>k
   worst[k]=max(worst.get(k,Fraction(0)),mu)
 print('tree census',cnt,'extremal equalities',eq,'mean>gamma',bad,'maxima',worst)
 for h in range(1,21):
  for l in range(2,31):
   T=double_broom(h,l);assert leaf_mean(T)==upper(h+l,h)
 for k in range(2,21):
  h=2*k-2-(k%2)
  for l in (2,3,7,30):
   T=double_broom(h,l);assert gamma(T)==k
 print('580 double-broom formula checks and 76 fixed-gamma sharp cases PASS')
 G=nx.path_graph(11)
 for i in range(3):
  a=len(G);G.add_edges_from([(6,a),(a,a+1),(a+1,10)])
 S={1,2,5,6,9,10};A=[v for v in G if G.degree(v)==min(dict(G.degree()).values())]
 assert A==[0] and all(any(w in S for w in G[v]) for v in G)
 assert leaf_mean(G)==Fraction(99,16)>len(S)
 print('explicit girth-six graph',len(G),'vertices, mean',leaf_mean(G),'TDS',sorted(S))
