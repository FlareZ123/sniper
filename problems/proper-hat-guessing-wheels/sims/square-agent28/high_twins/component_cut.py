#!/usr/bin/env python3
"""Exact necessary first-factor obstruction from transversal-vector components.
The input is any upper bound on the disjointness graph of V-row types.
Only 5-cliques occurring in a multicover of the type multiplicities are used.
All computations are exact integers/rationals; see the mathematical proof.
"""
from itertools import combinations
from fractions import Fraction
from functools import lru_cache
from collections import Counter,defaultdict


def bits(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x^=b


def cliques5(adj):
 n=len(adj);out=[]
 def rec(mask,avail,k):
  if k==0:out.append(mask);return
  while avail.bit_count()>=k:
   b=avail&-avail;avail^=b
   i=b.bit_length()-1
   rec(mask|b,avail&adj[i],k-1)
 rec(0,(1<<n)-1,5)
 return out


def classes(adj,t):
 n=len(adj);allm=(1<<n)-1;twice=(1<<t)-1
 C=cliques5(adj);by=[[]for _ in range(n)]
 for m in C:
  for i in bits(m):by[i].append(m)
 @lru_cache(None)
 def resolve(a,b):
  if not a:return () if not b else None
  opts=None
  for i in bits(a):
   x=[m for m in by[i] if m&a==m]
   if not x:return None
   if opts is None or len(x)<len(opts):opts=x
  for m in opts:
   rest=resolve((a&~m)|(b&m),b&~m)
   if rest is not None:return (m,)+rest
  return None
 P=resolve(allm,twice)
 if P is None:return [],None
 good=[m for m in C if resolve((allm&~m)|(twice&m),twice&~m) is not None]
 return good,P


def components(C,n):
 """Linear matroid components by fundamental circuits against a basis.
 Every exact row is a 0/1 incidence vector of a 5-set.
 """
 parent=list(range(len(C)));basis=[];piv={}
 def root(x):
  while x!=parent[x]:x=parent[x]
  return x
 def merge(a,b):
  a,b=root(a),root(b)
  if a!=b:parent[max(a,b)]=min(a,b)
 for i,m in enumerate(C):
  v=[Fraction(int(bool(m>>j&1)))for j in range(n)]
  rep={i:Fraction(1)}
  for p,(row,coef) in sorted(piv.items()):
   q=v[p]
   if q:
    for j in range(p,n):v[j]-=q*row[j]
    for j,x in coef.items():
     rep[j]=rep.get(j,0)-q*x
     if not rep[j]:del rep[j]
  if any(v):
   p=next(j for j,x in enumerate(v)if x);q=v[p]
   piv[p]=([x/q for x in v],{j:x/q for j,x in rep.items()})
   basis.append(i)
  else:
   # Fundamental circuit consists of this vector and the nonzero basis terms.
   assert rep.get(i)==1
   for j in rep:merge(i,j)
 groups=defaultdict(list)
 for i,m in enumerate(C):groups[root(i)].append(m)
 return list(groups.values())


def obstruction(adj,t,details=False):
 C,P=classes(adj,t);n=len(adj)
 if P is None:return ('no-resolution',) if details else True
 groups=components(C,n);group={m:i for i,g in enumerate(groups)for m in g};k=len(groups)
 m=[0]*k;w=[[0]*n for _ in range(k)]
 for x in P:
  a=group[x];m[a]+=1
  for j in bits(x):w[a][j]+=1
 # Every component contains a vector occurring in some resolution, hence m>0.
 assert all(m) and sum(m)==5
 for a,g in enumerate(groups):
  union=0
  for x in g:union|=x
  assert union==sum(1<<j for j,z in enumerate(w[a])if z)
 d=[[sum(bool(w[a][j]) and bool(w[b][j]) for j in range(n))for b in range(k)]for a in range(k)]
 def result(reason,*data):return (reason,m,d,*data) if details else True
 for a in range(k):
  deficits=[max(0,m[a]*m[b]-d[a][b]) if a!=b else 0 for b in range(k)]
  if sum(deficits)>m[a]:return result('transport-deficit',a,deficits)
  for b in range(k):
   if a==b:continue
   if d[a][b]==0 and (m[a]!=1 or m[b]!=1):return result('nonadjacent-multiclass',a,b)
   if d[a][b]==0 and m[a]==m[b]==1:
    singles=sum(w[a][j]==1 for j in range(t,n))
    if singles>=2:return result('missing-edge-singletons',a,b,singles)
 return None if details else False


def graph(rs):
 n=len(rs);return [sum(1<<j for j,s in enumerate(rs)if i!=j and not r&s)for i,r in enumerate(rs)]


def maximize(adj,t):
 """Greedily enlarge the upper graph while its obstruction survives.
 A larger blocked graph gives a shorter, stronger valid cut.
 """
 A=adj[:];n=len(A)
 absent=[(i,j)for i,j in combinations(range(n),2)if not A[i]>>j&1]
 # Try edges with few common neighbors first, they least often create new cliques.
 absent.sort(key=lambda ij:(A[ij[0]]&A[ij[1]]).bit_count())
 for i,j in absent:
  A[i]|=1<<j;A[j]|=1<<i
  if not obstruction(A,t):A[i]^=1<<j;A[j]^=1<<i
 return A

if __name__=='__main__':
 import analyze_models as am,sys,time
 t,i,path=int(sys.argv[1]),int(sys.argv[2]),sys.argv[3]
 rs,tys,_=am.data(t,i,path,'exact' in sys.argv)
 A=graph(rs);t=sum(len(g)==2 for g in tys)
 print('initial edges',sum(x.bit_count()for x in A)//2,'obstruction',obstruction(A,t,True))
 if obstruction(A,t):
  st=time.monotonic();B=maximize(A,t)
  print('maximized edges',sum(x.bit_count()for x in B)//2,'obstruction',obstruction(B,t,True),'time',time.monotonic()-st,'masks',B)
