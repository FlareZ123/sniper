from itertools import combinations
from ladder_shell4_agent11 import graph,connected,mask
from math import comb
from collections import Counter

def pathgraph(n):
 g=[set() for _ in range(2*n)]
 for i in range(n):
  g[2*i].add(2*i+1);g[2*i+1].add(2*i)
  if i:
   for s in (0,1):g[2*i+s].add(2*(i-1)+s);g[2*(i-1)+s].add(2*i+s)
 return g

def subsetm(V,d):
 return [mask(s) for s in combinations(V,d)]

def checksplit(W,d,P,x):
 b=1<<x;V=W-{x}; vm=mask(V);p1={p^b for p in P if p&b};p0={p for p in P if not(p&b)}
 from collections import Counter
 counts=Counter(p|1<<v for p in p1 for v in V if not(p>>v&1))
 ca=next((p for p,c in counts.items() if c==d and p not in p0),None)
 cy={}
 for p in p0:
  for v in V:
   if p>>v&1:
    q=p^(1<<v)
    cy[q]=cy.get(q,0)|1<<v
 cb=None
 from math import comb
 for q,y in cy.items():
  if q in p1:continue
  U=q|y;num=comb(U.bit_count(),d)
  if num>sum(p&U==p for p in p0):
   cb=(q,y);break
 return ca,cb,p1,p0


# Check uniform exceptional classification, normal cross-block repair (u,a first), tail good vertices.
def check_cycle(n,t,k):
 g=graph(n,t);N=2*n;V=set(range(N));u,a=0,1;l,r=2*(n-1)+t,2;L,R=l^1,r^1
 E=set()
 # Generate all exceptional sets by the exact substitution definition.
 for X in combinations(V-{u},k):
  B=set(X)
  if g[u]<=B and not connected(g,B) and all(connected(g,B-{y}|{u}) for y in B): E.add(mask(B))
 expected=set()
 if k%2==0:
  h=k//2
  for sign,s in [(1,l),(-1,r)]:
   T={2*((sign*i)%n)+z for i in range(h) for z in (0,1)}
   expected.add(mask(T-{u}|{s}))
 if k>=n:
  # winding T: all columns nonempty, a absent, l,r present, L,R absent;
  # connected after every single deletion (or local 2-connectedness conditions)
  for X in combinations(V-{a,L,R},k):
   T=set(X)
   if not {u,l,r}<=T or len({x//2 for x in T})!=n:continue
   if all(connected(g,T-{y}) for y in T):expected.add(mask(T-{u}|{a}))
 assert E==expected,(n,t,k,len(E),len(expected),E^expected)
 tailchecks=crosschecks=0
 for Bm in E:
  B={x for x in V if Bm>>x&1}
  for x in V-B-{u}:
   assert any(not connected(g,B-{y}|{x}) and mask(B-{y}|{x}) not in E for y in B),(n,t,k,'tail',B,x)
   tailchecks+=1
  # Cross repair when anchor a; B later than both u and a.
  for x in V-B-{u}:
   T=B-{a}|{x}
   if connected(g,T):continue
   assert any(not connected(g,T-{y}|{a}) and mask(T-{y}|{a}) not in E for y in T),(n,t,k,'cross',B,T,x)
   crosschecks+=1
 return len(E),tailchecks,crosschecks

# Check prescribed recursive pivot rule on path ladder with optional missing mate at root.
def check_path(n,k,missing_mate):
 g=pathgraph(n);T={0};W=set(range(1,2*n))-{1} if missing_mate else set(range(1,2*n));d=k-1
 P={mask(S) for S in combinations(W,d) if connected(g,T|set(S))}
 checks=0
 def rec(T,W,d,P):
  nonlocal checks
  if len(W)<=3 or d<=1 or not P or d>len(W) or len(P)==comb(len(W),d):return
  x=max(W);ca,cb,p1,p0=checksplit(W,d,P,x);q=x+2;qp=q^1
  omit=(q in T and qp not in T) or (q in T and (x^1) not in W|T)
  if omit:
   assert not p0 and cb is None,(n,k,missing_mate,T,W,d,x,ca,cb)
  else:
   assert ca is None,(n,k,missing_mate,T,W,d,x,ca,cb)
  checks+=1
  rec(T|{x},W-{x},d-1,p1);rec(T,W-{x},d,p0)
 rec(T,W,d,P)
 return checks

if __name__=='__main__':
 import sys
 mx=int(sys.argv[1]) if len(sys.argv)>1 else 9
 total=[0,0,0];states=0
 for n in range(5,mx+1):
  for t in (0,1):
   for k in range(5,2*n-4):
    z=check_cycle(n,t,k)
    total=[a+b for a,b in zip(total,z)]
   print('cycle',n,t,total,flush=True)
 for n in range(2,mx+1):
  for m in (False,True):
   for k in range(2,2*n+1-m):states+=check_path(n,k,m)
  print('path',n,states,flush=True)
 print('PASS',total,states,flush=True)
