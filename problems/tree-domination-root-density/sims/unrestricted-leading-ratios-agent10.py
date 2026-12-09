#!/usr/bin/env python3
"""Exact replay of leading-ratio inequalities for rooted unlabeled trees."""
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
def le_rho(q,n,fac=F(1)):
 return (q/fac)**3<=2**n
@lru_cache(None)
def calc(children):
 n=1;A=Z;B=ZERO;C=ONE;h=0;data=[]
 for child in children:
  m,a,b,c=calc(child);n+=m;d=add(a,b);t=add(d,c)
  h+=d[0]-t[0]
  A=mul(A,t);B=add(mul(B,d),mul(C,a));C=mul(C,b)
  data.append((m,a,b,c,d,t))
 D=add(A,B);T=add(D,C);delta=D[0]-T[0]
 assert delta in (0,1)
 a0=F(A[1],D[1]) if A[0]==D[0] else F(0)
 if delta==0:
  s=F(T[1],D[1]);assert 1<=s and le_rho(s,n),(children,n,s)
  if a0==0:
   assert h==0 and A[0]==D[0]+1 and n>=3
   beta=F(A[1],D[1]);assert le_rho(beta,n,F(1) if n<=5 else F(5,4))
   assert le_rho(s+beta,n,F(2))
  else:
   assert h>=1 and le_rho(1/a0,n,F(2))
   if h>=2:assert s==a0==1 and B[0]-D[0]==h-1
   if h==1:assert A[0]==B[0]==D[0]
 else:
  assert h==0 and a0>0
  lam=F(D[1],T[1]);assert le_rho(lam,n-1,F(2)),(children,n,lam)
  assert le_rho(1/a0,n,F(2))
  for m,a,b,c,d,t in data:assert d[0]==t[0] and b[0]==d[0] and a[0]>d[0]
 return n,A,B,C
def canon(G,v,p=None):return tuple(sorted(canon(G,w,v) for w in G[v] if w!=p))
def check_local(n):
 for G in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
  for v in G:calc(canon(G,v))
def main():
 N=int(sys.argv[1]) if len(sys.argv)>1 else 15
 for n in range(1,N+1):
  prev=calc.cache_info().currsize;check_local(n)
  print('n',n,'distinct rooted types',calc.cache_info().currsize-prev,'cumulative',calc.cache_info().currsize,flush=True)
 print('All exact cubic comparisons and structural leading identities: PASS')
if __name__=='__main__':main()
