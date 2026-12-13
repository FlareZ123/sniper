#!/usr/bin/env python3
"""Exact local gates for leaf/star C5 and small-host census. Python 3."""
from itertools import combinations as choose,combinations_with_replacement as multi,permutations
from collections import defaultdict
from functools import lru_cache
P=tuple(choose(range(5),2))
BULL=frozenset(sum(1<<P.index(tuple(sorted((p[i],p[j])))) for i,j in ((0,1),(0,2),(1,2),(0,3),(1,4))) for p in permutations(range(5)))
C5={(0,1),(1,2),(2,3),(3,4),(0,4)}
T={(1,2),(1,3),(2,4),(3,4)}
D=(1,2,3,4)

def edge(F,i,j):return int(tuple(sorted((i,j))) in F)
def bmask(F,S):return sum(edge(F,S[i],S[j])<<q for q,(i,j) in enumerate(P))
def free(F,n):return all(bmask(F,S) not in BULL for S in choose(range(n),5))
def clone(F,z,i,n):return all((z>>j&1)==edge(F,i,j) for j in range(n) if j!=i)
def extend(F,n,z):return F|{(j,n) for j in range(n) if z>>j&1}
def base(j,t):return C5|{(0,5)}|{(i,6) for i in range(5) if i!=j}|({(5,6)} if t else set())

def gates(F,n=7):
 E=[z for z in range(1<<n) if free(extend(F,n,z),n+1)]
 assert len(E)==23
 assert all(any(edge(F,i,k)!=edge(F,j,k) for k in range(n) if k not in (i,j)) for i,j in choose(D,2))
 for i in D:
  for t in (0,1):
   G=extend(F,n,sum(edge(F,i,j)<<j for j in range(n) if j!=i)|(t<<i))
   cand=[z for z in E if z>>i&1 and z^(1<<i) in E]
   good=[z for z in cand if free(extend(G,n+1,z),n+2)]
   assert len(good)==1 and clone(F,good[0],i,n),(i,t,good)
   print('splitter',i,t,'survivor',good[0],'excluded',len(cand)-1)
 def patterns(k,S,flip=None):
  fixed=val=0;unk=[]
  for q,(i,j) in enumerate(P):
   u,v=S[i],S[j]
   if v<n:fixed|=1<<q;val|=(edge(F,u,v)^int((u,v)==flip))<<q
   elif u<n:unk.append((q,n*(v-n)+u))
   else:unk.append((q,n*k+tuple(choose(range(n,n+k),2)).index((u,v))))
  m=sum(1<<b for q,b in unk)
  for b in BULL:
   if b&fixed==val:yield m,sum((b>>q&1)<<j for q,j in unk)
 counts=[];w=defaultdict(set)
 for p in T:assert free(F^{p},n)
 for k in (1,2,3):
  groups=defaultdict(set);wc={p:set() for p in T}
  for S in choose(range(n+k),5):
   a=sum(i>=n for i in S)
   if a>=2:
    for m,v in patterns(k,S):groups[m].add(v)
   if a==k:
    for p in T:
     if set(p)<=set(S):wc[p].update(patterns(k,S,p))
  count=0
  for zs in multi(E,k):
   c=frozenset(i for i in D if any(clone(F,z,i,n) for z in zs))
   for e in range(1<<(k*(k-1)//2)):
    x=sum(z<<(j*n) for j,z in enumerate(zs))|(e<<(n*k))
    if any((x&m) in vs for m,vs in groups.items()):continue
    count+=1
    for p,rows in wc.items():
     if any(x&m==v for m,v in rows):
      assert set(p)&c,(p,zs,e)
      w[p].add(c)
  counts.append(count)
 for p in T:
  assert {s for s in w[p] if not any(r<s for r in w[p])}=={frozenset([p[0]]),frozenset([p[1]])}
 assert counts==[23,343,4434]
 print('extension counts',counts,'endpoint gates PASS')
 return counts

def small_hosts(maxn=8):
 B={(0,1),(0,2),(1,2),(0,3),(1,4)}
 def bit(i,j):
  if i>j:i,j=j,i
  return 1<<(j*(j-1)//2+i)
 def em(F):return sum(bit(*p) for p in F)
 @lru_cache(None)
 def five(n):
  return [tuple(bit(S[i],S[j]) for i,j in P) for S in choose(range(n),5)]
 def mask(g,p):return sum(bool(g&v)<<q for q,v in enumerate(p))
 near={m:tuple(q for q in range(10) if m^(1<<q) in BULL) for m in range(1024)}
 def extend_ok(g,n):return all(mask(g,p) not in BULL for p in five(n) if p[-1] >= 1<<((n-1)*(n-2)//2))
 def sat(g,n):
  blocked=0
  for p in five(n):
   for q in near[mask(g,p)]:blocked|=p[q]
  return blocked==(1<<(n*(n-1)//2))-1
 for uv in [(0,4),(2,3),(3,4)]:
  L=[em(B|{uv})];counts=[]
  for n in range(5,maxn+1):
   assert not any(sat(g,n) for g in L),(uv,n)
   counts.append(len(L))
   if n<maxn:
    off=n*(n-1)//2;N=n+1
    L=[g|(z<<off) for g in L for z in range(1<<n) if extend_ok(g|(z<<off),N)]
  print('seed',uv,'free extension counts',counts,'no saturated host through',maxn)

def run():
 assert len(BULL)==60
 assert {(j,t) for j in range(5) for t in (0,1) if free(base(j,t),7)}=={(0,0),(0,1)}
 for t in (0,1):
  print('leaf-star edge bit',t)
  print('profiles',[z for z in range(128) if free(extend(base(0,t),7,z),8)])
  gates(base(0,t))
 small_hosts()
 print('PASS')
if __name__=='__main__':run()
