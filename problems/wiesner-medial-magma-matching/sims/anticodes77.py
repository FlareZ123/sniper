#!/usr/bin/env python3
"""Generate residual-type anticodes. Only pairwise valid types are emitted.
An anticode is a collection of star-fixed sorted nonstar residual histograms
of mass 19-s; its members have cross-layer overlap at least 10-s.
Maximality is used for discovery only, not for validity of the certificates.
"""
import argparse
from itertools import combinations

def parts(n,k,lo=0):
 if k==1:
  if n>=lo:yield (n,)
  return
 for a in range(lo,n//k+1):
  for b in parts(n-a,k-1,a):yield(a,*b)

def lower(p,q):
 # First coordinate is fixed; all others can be independently permuted.
 return min(p[0],q[0])+sum(max(0,sum(a>=l for a in p[1:])+sum(b>=l for b in q[1:])-(len(p)-1)) for l in range(1,1+max(max(p[1:]),max(q[1:]))))

def fastlower(p,q):
 return min(p[0],q[0])+sum(min(a,b) for a,b in zip(p[1:],q[:0:-1]))

def maximal_cliques(adj):
 def rec(R,P,X):
  if not (P|X):yield tuple(R);return
  u=max(bits(P|X),key=lambda v:(P&adj[v]).bit_count())
  for v in bits(P&~adj[u]):
   bv=1<<v
   yield from rec(R+[v],P&adj[v],X&adj[v])
   P^=bv;X|=bv
 yield from rec([], (1<<len(adj))-1,0)

def bits(x):
 while x:
  a=x&-x;yield a.bit_length()-1;x^=a

def generate(m,s):
 t=10-s
 vs=[(r,*p) for r in range(20-s) for p in parts(19-s-r,m-1) if fastlower((r,*p),(r,*p))>=t]
 adj=[0]*len(vs)
 for i,j in combinations(range(len(vs)),2):
  if fastlower(vs[i],vs[j])>=t:adj[i]|=1<<j;adj[j]|=1<<i
 cls=sorted({tuple(sorted(c)) for c in maximal_cliques(adj)})
 # Independent validity check uses layer intersection formula, not reverse pairing.
 checked=set()
 for c in cls:
  for i in c:
   for j in c:
    if i<=j and (i,j) not in checked:
     assert lower(vs[i],vs[j])>=t
     checked.add((i,j))
 return vs,cls

if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('m',type=int,choices=(6,7,8));ap.add_argument('--maxs',type=int,default=10);a=ap.parse_args()
 assert 0<=a.maxs<=10
 for s in range(a.maxs+1):
  vs,cls=generate(a.m,s)
  name=f'types_{a.m}_{s}.txt'
  with open(name,'w') as f:
   print(len(vs),len(cls),file=f)
   mem=[[] for _ in vs]
   for j,c in enumerate(cls):
    for i in c:mem[i].append(j)
   for p,li in zip(vs,mem):print(*p,len(li),*li,file=f)
  print('s',s,'types',len(vs),'cliques',len(cls),flush=True)
