#!/usr/bin/env python3
"""Binary constraints on the covered union of one zero-type packing."""
from high_binary30 import CNF, SV, VS, E
from itertools import combinations
import sys

def cases(path):
 for i,l in enumerate(open(path)):
  P=tuple(map(int,l.split()))
  for a in (1,2):yield i,a,P

def cnf(case,path):
 i,a,P=case;k=len(P);PS=set(P);C=set().union(*(SV[s] for s in P));assert len(C)==5*k
 Z={s for s in range(120) if SV[s]<=C};assert PS<=Z
 f=CNF();X={v:f.var() for v in sorted(C)};S={s:sorted(X[v] for v in SV[s]) for s in sorted(Z)};Y={s:[f.var() for _ in range(6)] for s in sorted(Z)}
 for s in sorted(Z):
  f.one(Y[s]);
  for j,y in enumerate(Y[s]):f.count(S[s],j,y)
  f.add(Y[s][a] if s in PS else -Y[s][a])
 for u,v in E:
  if u not in Z or v not in Z:continue
  for x,y in zip(Y[u],Y[v]):f.add(-x,-y)
  A=sorted(set(S[u])-set(S[v]));B=sorted(set(S[v])-set(S[u]));assert len(A)==len(B)
  for j in range(len(A)+1):
   for A1 in combinations(A,j):
    for B1 in combinations(B,j):f.add(*(x if x not in A1 else -x for x in A),*(x if x not in B1 else -x for x in B))
 for v in sorted(C):
  L=[s for s in VS[v] if s in Z and s not in PS]
  for b in (0,1):
   G=[X[v] if b==0 else -X[v]];allowed=[j for j in range(b,5+b) if j!=a]
   if len(L)>len(allowed):f.add(*G);continue
   for s in L:
    for x in range(6):
     if x not in allowed:f.add(*G,-Y[s][x])
   if L:
    for w in combinations(allowed,len(allowed)-len(L)+1):f.add(*G,*(Y[s][x] for s in L for x in w))
 # The closure seats use only C, containing exactly ak of b and (5-a)k of d.
 for x in range(6):
  if x==a:continue
  cap=k
  if x:cap=min(cap,a*k//x)
  if 5-x:cap=min(cap,(5-a)*k//(5-x))
  if x in (0,5):cap=min(cap,12)
  f.atmost([Y[s][x] for s in sorted(Z-PS)],cap)
 # Both pure types together form one packing, even though their histograms differ.
 f.atmost([Y[s][x] for s in sorted(Z-PS) for x in (0,5)],k)
 f.write(path)
 return f.n,len(f.cl)
if __name__=='__main__':
 cs=list(cases(sys.argv[1]));i=int(sys.argv[2]);print(i,*cnf(cs[i],sys.argv[3]))
