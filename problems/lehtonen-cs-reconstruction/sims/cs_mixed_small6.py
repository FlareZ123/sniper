"""Exact small-alphabet repair-or-exception calculation for mixed (3,2) decks.
Uses equality partitions, not Boolean enumeration or heuristic search.
Requires only Python 3 and symmetric_mixed_strong6.py from this directory.
"""
from itertools import product, permutations, combinations
from functools import lru_cache
from collections import defaultdict
from symmetric_mixed_strong6 import contains,minimize,union,comps,components,TYPES
import sys

def allpacks(n):
 for T in combinations(range(n),3):
  free=[i for i in range(n) if i not in T]
  for R in combinations(free,2):
   yield (T,R)+tuple((i,) for i in free if i not in R)

def canonical(n):return ((0,1,2),(3,4))+tuple((i,) for i in range(5,n))

def weights(n,m):return tuple(1+2*(i==m[0])+(i==m[1]) for i in range(n-3))

def orders(n,m):
 # Fix the order of genuinely free, unmarked slots using coordinate symmetry.
 u=tuple(i for i in range(n-3) if i not in m)
 return tuple(o for o in permutations(u) if list(x for x in o if x>=2)==sorted(x for x in o if x>=2))

def normprofile(a,b,lo):
 # a=1 parts already in specified left order, others lexicographically sorted.
 return tuple((a[i],b[i]) for i in lo)+tuple(sorted((x,y) for x,y in zip(a,b) if x>1))

def profiles(n,m,o):
 P=canonical(n);w=weights(n,m);ret=set()
 for Q in allpacks(n):
  p=list(range(n))
  def root(i):
   while p[i]!=i:p[i]=p[p[i]];i=p[i]
   return i
  for B in P+Q:
   for i in B[1:]:p[root(i)]=root(B[0])
  G={root(i):[0,0] for i in range(n)}
  for i,B in enumerate(P):G[root(B[0])][0]+=w[i]
  for B in Q:G[root(B[0])][1]+=1
  lo=[root(P[i][0]) for i in o if G[root(P[i][0])][0]==1]
  ret.add(tuple(tuple(G[i]) for i in lo)+tuple(sorted(tuple(x) for x in G.values() if x[0]>1)))
 return tuple(sorted(ret))

def rel_from_edges(N,edges):
 p=list(range(N))
 def root(i):
  while p[i]!=i:p[i]=p[p[i]];i=p[i]
  return i
 for a,b in edges:
  a,b=root(a),root(b)
  if a!=b:p[max(a,b)]=min(a,b)
 return tuple((i,root(i)) for i in range(N) if root(i)!=i)

@lru_cache(None)
def states(n,k):
 return tuple((c,s) for c in comps(n,k,0) if sum(x>0 for x in c)>=3 for s in permutations(i for i,x in enumerate(c) if x==1))
@lru_cache(None)
def index(n,k):return {s:i for i,s in enumerate(states(n,k))}
@lru_cache(None)
def words(h,k):return tuple(x for x in product(range(k),repeat=h) if len(set(x))>=3)

@lru_cache(None)
def orderrels(n,k,pairs):
 # The a=1 parts are listed in the specified left order; b=1 parts in any right order.
 I=index(n,k);N=len(I);h=len(pairs);U=[i for i,(a,b) in enumerate(pairs) if b==1]
 common=set();sides=defaultdict(set)
 for x in words(h,k):
  a=[0]*k;b=[0]*k
  for l,(v,w) in zip(x,pairs):a[l]+=v;b[l]+=w
  la=tuple(x[i] for i,(v,w) in enumerate(pairs) if v==1 and a[x[i]]==1)
  ai=I[(tuple(a),la)]
  s=tuple(i for i in U if b[x[i]]==1)
  if len(s)<2:
   bi=I[(tuple(b),tuple(x[i] for i in s))]
   if ai!=bi:common.add(tuple(sorted((ai,bi))))
  else:
   for v in permutations(s):
    bi=I[(tuple(b),tuple(x[i] for i in v))]
    if ai!=bi:sides[v].add(tuple(sorted((ai,bi))))
 out=set();subsets={tuple(sorted(v)) for v in sides};subsets=tuple((s,set(s)) for s in subsets)
 for o in permutations(U):
  edges=common.copy()
  for s,S in subsets:edges.update(sides.get(tuple(i for i in o if i in S),()))
  out.add(rel_from_edges(N,edges))
 return tuple(sorted(out))

@lru_cache(None)
def options(n,k,base):
 V=set()
 for i in range(len(base)):
  for j in range(len(base)):
   if i==j and base[i][1]<2:continue
   x=tuple((a,b+2*(l==i)+(l==j)) for l,(a,b) in enumerate(base))
   x=tuple(z for z in x if z[0]==1)+tuple(sorted(z for z in x if z[0]>1))
   V.add(x)
 return minimize({r for v in V for r in orderrels(n,k,v)},len(states(n,k)))

def repair(n,k,m,o):
 a=weights(n,m);b=weights(n,(0,1));v=normprofile(a,b,o)
 return minimize(orderrels(n,k,v),len(states(n,k)))

def survivors(n,k,m,o):
 N=len(states(n,k));target=repair(n,k,m,o)
 if () in target:return (),target
 current=((),);oset=set()
 for q in profiles(n,m,o):
  opts=options(n,k,q)
  if opts!=((),):oset.add(opts)
 for opts in sorted(oset,key=lambda v:(len(v),-min(map(len,v)),v)):
  current=minimize({u for a in current for b in opts if not any(contains(u:=union(a,b,N),t,N) for t in target)},N)
  if not current:break
 return current,target

def symrel(n,k):
 I=index(n,k)
 return tuple((I[(c,s)],I[(c,tuple(sorted(s)))]) for c,s in states(n,k) if s!=tuple(sorted(s)))

def check_exception(n,k,m,o,r,target):
 N=len(states(n,k));I=index(n,k);S=states(n,k);a=components(r,N)
 def val(c,s=()):return a[I[(tuple(c),tuple(s))]]
 def shape(c):return tuple(sorted(c))
 def equal_shape(sh):return len({a[j] for j,(c,s) in enumerate(S) if shape(c)==sh})==1
 assert (n,k)==(9,4)
 # No proper-support state can witness order sensitivity in these residuals.
 assert all(val(c,s)==val(c,sorted(s)) for c,s in S if 0 in c)
 if m==(1,0):
  # On a fixed singleton pair, transfer the count-2/5 value to 3/4;
  # reversing which repeated label is heavy reverses the singleton list.
  for x,y,z,t in permutations(range(4)):
   cs=[]
   for i in range(2,6):
    c=[1]*4;c[x]=i;c[y]=7-i;cs.append(c)
   assert val(cs[0],(z,t))==val(cs[1],(z,t))==val(cs[2],(t,z))==val(cs[3],(t,z))
  extra=tuple((I[(c,s)],I[(c,tuple(sorted(s)))]) for c,s in S if shape(c)==(1,1,2,5))
  rr=union(r,extra,N)
  assert any(contains(rr,t,N) for t in target)
 elif m==(2,1):
  # One common constant on every shape used by the geometric obstruction.
  C={a[j] for j,(c,s) in enumerate(S) if shape(c) in ((1,1,1,6),(1,1,3,4),(1,2,3,3))}
  assert len(C)==1
  # V(label) on (1,2,2,4), and V(first or last singleton) on (1,1,2,5).
  V={}
  for c,s in S:
   if shape(c)==(1,2,2,4):
    v=val(c,s);assert V.setdefault(s[0],v)==v
  assert len(V)==4
  assert any(all(val(c,s)==V[s[j]] for c,s in S if shape(c)==(1,1,2,5)) for j in (0,1))
  assert all(val(c,s)==val(c,sorted(s)) for c,s in S if shape(c)!=(1,1,2,5))
 elif m==(2,0):
  C={a[j] for j,(c,s) in enumerate(S) if 0 not in c and shape(c) not in ((1,1,1,6),(2,2,2,3))}
  assert len(C)==1
  V={j:val([3 if i==j else 2 for i in range(4)]) for j in range(4)}
  assert any(all(val(c,s)==V[s[j]] for c,s in S if shape(c)==(1,1,1,6)) for j in range(3))
  assert all(val(c,s)==val(c,sorted(s)) for c,s in S if shape(c)!=(1,1,1,6))
 else:raise AssertionError((m,o,r))

def run(n,k):
 N=len(states(n,k));sym=symrel(n,k);cases=0;ssum=0;rem=0
 for m in TYPES:
  for o in orders(n,m):
   ss,t=survivors(n,k,m,o);cases+=1;ssum+=len(ss)
   bad=[r for r in ss if not contains(r,sym,N)]
   for r in bad:check_exception(n,k,m,o,r,t)
   rem+=len(bad)
   print('star',n,k,m,o,'partitions',len(ss),'non-symmetric',len(bad),flush=True)
 expected={(8,3):(19,40,0),(9,3):(29,4,0),(10,3):(41,0,0),
           (9,4):(29,45,9),(10,4):(41,0,0),(11,4):(55,0,0)}
 assert (cases,ssum,rem)==expected[n,k],(n,k,cases,ssum,rem)
 print('PASS',n,k,'order types',cases,'surviving relations',ssum,'nonsym relations',rem,flush=True)

if __name__=='__main__':
 if len(sys.argv)==3:run(*map(int,sys.argv[1:]))
 else:
  for n,k in [(8,3),(9,3),(10,3),(9,4),(10,4),(11,4)]:run(n,k)
