#!/usr/bin/env python3
"""Exact residue-envelope replay and witness construction."""
from fractions import Fraction as F
from functools import lru_cache
import networkx as nx
import sys
INF=10**9
ZERO=(INF,0);ONE=(0,1);Z=(1,1)
def add(a,b):
 return a if a[0]<b[0] else b if b[0]<a[0] else (a[0],a[1]+b[1])
def mul(a,b):
 return ZERO if not a[1] or not b[1] else (a[0]+b[0],a[1]*b[1])
def f(n):
 q,r=divmod(n,3)
 return (F(5,8) if r==1 else F(1))*2**q
def g(n):return {3:F(2),4:F(1),5:F(2)}.get(n,F(5,4)*f(n))
@lru_cache(None)
def calc(children):
 n=1;A=Z;B=ZERO;C=ONE
 for child in children:
  m,a,b,c=calc(child);n+=m;d=add(a,b);t=add(d,c)
  A=mul(A,t);B=add(mul(B,d),mul(C,a));C=mul(C,b)
 D=add(A,B);T=add(D,C);delta=D[0]-T[0]
 a0=F(A[1],D[1]) if A[0]==D[0] else F(0)
 if delta==0:
  s=F(T[1],D[1]);assert s<=f(n),(children,n,s,f(n))
  if a0==0:
   assert n>=3 and A[0]==D[0]+1
   beta=F(A[1],D[1]);assert beta<=g(n),(children,n,beta,g(n))
 elif delta==1:
  lam=F(D[1],T[1]);assert lam<=F(9,4)*f(n-1),(children,n,lam,f(n-1))
  if n in (1,4,5,6,8):assert lam<={1:1,4:4,5:2,6:4,8:5}[n]
 else:raise AssertionError((children,delta))
 return n,A,B,C
def canon(G,v,p=None):return tuple(sorted(canon(G,w,v) for w in G[v] if w!=p))
def root(*xs):return tuple(sorted(xs))
leaf=();edge=root(leaf);p3=root(edge);p4=root(p3);p5=root(p4);E3=root(leaf,leaf,leaf)
res1=root(root(p4,E3));res2=root(p4,edge)
def check_witnesses():
 n,a,b,c=calc(res1);d=add(a,b);t=add(d,c)
 assert n==10 and a[0]==d[0]+1 and F(t[1],d[1])==5
 for k in range(50):
  for r,tree in enumerate((root(p5,*([p3]*k)),root(p5,res1,*([p3]*k)),root(res2,*([p3]*k)))):
   n,a,b,c=calc(tree);d=add(a,b);t=add(d,c)
   assert n%3==r and a[0]==d[0]+1
   assert F(a[1],d[1])==F(5,4)*f(n),(n,a,b,c)
 print('150 exact residue-extremal witness leading ratios PASS')
def main():
 N=int(sys.argv[1]) if len(sys.argv)>1 else 16
 for a in range(61):
  for b in range(61):
   assert f(a)*f(b)<=f(a+b)
   if a>=3 and b>=3:assert g(a)+g(b)<=g(a+b)
 for n in range(2,61):assert f(n-2)<=f(n)
 print('Envelope arithmetic PASS')
 for n in range(1,N+1):
  prev=calc.cache_info().currsize
  for G in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
   for v in G:calc(canon(G,v))
  print('n',n,'distinct rooted types',calc.cache_info().currsize-prev,'cumulative',calc.cache_info().currsize,flush=True)
 check_witnesses()
 print('All exact residue-envelope comparisons PASS')
if __name__=='__main__':main()
