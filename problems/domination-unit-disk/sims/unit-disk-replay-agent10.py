#!/usr/bin/env python3
"""Exact atlas and forest replay for shifted unit-disk partial classification."""
import networkx as nx
import sympy as sp
from collections import Counter
from math import comb
from itertools import combinations
from functools import reduce
Y=sp.Symbol('Y')

def small_graph(G):
 n=len(G);N=[(1<<v)|sum(1<<w for w in G[v]) for v in G];A=sorted(set(N),key=int.bit_count);M=[]
 for a in A:
  if not any(a&b==b for b in M):M.append(a)
 h={0:1}
 for a in M:
  hh=h.copy()
  for b,c in h.items():hh[a|b]=hh.get(a|b,0)-c
  h={a:b for a,b in hh.items() if b}
 d=[0]*(n+1)
 for a,b in h.items():d[a.bit_count()]+=b
 p=sp.Poly.from_list(d,Y)
 q=[0]*(n+1)
 for j,c in enumerate(d):
  for k in range(n-j+1):q[k]+=c*comb(n-j,k)
 g=next(k for k in range(n+1) if q[k])
 rho=0
 for k in range(1,len(M)+1):
  if any(sum(a.bit_count() for a in B)==reduce(int.__or__,B).bit_count() for B in combinations(M,k)):rho=k
  else:break
 partition=all(not a&b for a,b in combinations(M,2))
 assert reduce(int.__or__,M)==(1<<n)-1
 assert p.eval(0)%2==1 and rho<=g
 eq=(g==n or 2*q[g+1]==(n-g)*q[g])
 unit=(d==[d[-1]*a for a in d[::-1]] and d[-1] in [-1,1] and all(f.is_cyclotomic for f,k in sp.factor_list(p)[1]))
 if rho==g:assert unit==partition==eq
 if len(set(a.bit_count() for a in M))==1:assert unit==partition
 if min(dict(G.degree()).values())+1>n/2:assert unit==(G.number_of_edges()==comb(n,2))
 if unit:assert eq
 return unit,partition,rho==g,eq,p,g

def add(a,b):
 return [ (a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0) for i in range(max(len(a),len(b))) ]
def sub(a,b):
 return add(a,[-x for x in b])
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):
    if y:c[i+j]+=x*y
 return c
def tree_poly(G):
 def dfs(v,p):
  P=[1];Q=[1];R=[1]
  for w in G[v]:
   if w==p:continue
   A,B,C=dfs(w,v);D=add(A,B)
   P=mul(P,add(D,C));Q=mul(Q,D);R=mul(R,B)
  return [0]+P,sub(Q,R),R
 A,B,C=dfs(next(iter(G)),None)
 return add(A,B)

def main():
 c=Counter();examples=[]
 for G in nx.graph_atlas_g():
  if not len(G):continue
  unit,partition,tight,eq,p,g=small_graph(G)
  c['graphs']+=1;c['disk']+=unit;c['packing-tight']+=tight;c['disk-nonpartition']+=(unit and not partition)
  if unit and not partition and len(G)==6:examples.append((nx.to_graph6_bytes(G,header=False).strip().decode(),str(p.as_expr()),list(G.edges())))
 print(c);print('nonpartition 6-vertex witnesses',examples)
 ct=Counter()
 for n in range(2,17):
  for G in nx.nonisomorphic_trees(n):
   p=tree_poly(G);g=next(i for i,v in enumerate(p) if v)
   l=sum(G.degree(v)==1 for v in G);s=len({next(iter(G[v])) for v in G if G.degree(v)==1})
   cor=(n==2 or 2*l==n and l==s)
   assert 2*p[g+1]>=(n-g)*p[g]
   assert (2*p[g+1]==(n-g)*p[g])==cor
   ct['trees']+=1;ct['coronas']+=cor
 print(ct)
 assert c==Counter({'graphs':1252,'packing-tight':944,'disk':111,'disk-nonpartition':6})
 assert ct==Counter({'trees':32507,'coronas':48})
if __name__=='__main__':main()
