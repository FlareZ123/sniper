"""Independent exact forbidden-profile tests for n=2k-2 and 2k-3."""
from interiorroot_check import *
from ladder_shell4_agent11 import graph

def run(n,t,k,u):
 # choose path coordinates -b..a, with a+b=n-1, a>=b
 a=n//2;b=n-1-a;j=b
 gp=pathgraph(n);g=[v.copy() for v in gp]
 for r in (0,1):
  g[r].add(2*(n-1)+(r^t));g[2*(n-1)+(r^t)].add(r)
 root=2*j;mate=not u;W=set(range(2*n))-{root}-({root+1} if u else set());T={root};d=k-1
 E=set()
 if u and k%2==0:
  h=k//2
  for sign in (-1,1):
   S={root,2*(j-sign)+1}|{2*(j+sign*i)+r for i in range(1,h) for r in (0,1)}
   E.add(mask(S-{root}))
 P=set();extra=set()
 for S in combinations(W,d):
  m=mask(S)
  if m in E or connected(g,T|set(S)):P.add(m)
  if connected(g,T|set(S)) and not connected(gp,T|set(S)):extra.add(m)
 expected=set()
 if a+2==k:expected.add(mask([2*(j+i) for i in range(1,a+1)]+[t]))
 if b+2==k:expected.add(mask([2*(j-i) for i in range(1,b+1)]+[2*(n-1)+t]))
 assert extra==expected,(n,k,t,u,extra,expected)
 assert all((p^q).bit_count()>=4 for p,q in combinations(E|extra,2))
 calls=0;bases=0
 def rec(T,W,d,P):
  nonlocal calls,bases
  if d<=1 or not P or d>len(W) or len(P)==comb(len(W),d):return
  if max(W)//2>=j+2:x=max(W);q=x+2
  elif min(W)//2<=j-2:x=min(W);q=x-2
  else:
   # Directly enumerate remaining small family and find shelling by exact search.
   from functools import lru_cache
   F=[mask(S) for S in combinations(W,d) if mask(S) not in P]
   @lru_cache(None)
   def sh(seen):
    if len(seen)==len(F):return True
    for B in F:
     if B in seen:continue
     good=mask(x for x in W if not B>>x&1 and any((B^(1<<y))|1<<x in seen for y in members(B)))
     if all(A&good for A in seen) and sh(seen|{B}):return True
    return False
   assert sh(frozenset()),(n,t,k,u,T,W,d,P)
   bases+=1;return
  qp=q^1;r=x^1;omit=q in T and (qp not in T or r not in W|T)
  p1,p0=cross(W,d,P,x,omit);calls+=1
  rec(T|{x},W-{x},d-1,p1);rec(T,W-{x},d,p0)
 rec(T,W,d,P)
 return len(extra),calls,bases

if __name__=='__main__':
 import sys
 M=int(sys.argv[1]) if len(sys.argv)>1 else 6
 tot=[0,0,0];nc=0
 for k in range(5,M+1):
  for n in (2*k-3,2*k-2):
   for t in (0,1):
    for u in (0,1):
     z=run(n,t,k,u);tot=[x+y for x,y in zip(tot,z)];nc+=1;print(n,t,k,u,z,flush=True)
 print('PASS',nc,tot)
