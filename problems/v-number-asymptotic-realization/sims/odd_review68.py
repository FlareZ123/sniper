"""Independent exact review of Director all-d construction, plus order-eight uniqueness.
Standard library only.  Pareto resource reachability, not the author's simple-path DFS.
"""
from collections import deque, Counter
from functools import lru_cache
from itertools import combinations, product

V=(0,1,2,3,4,5,6,8)
EDGES=((0,1),(0,4),(0,5),(1,6),(2,3),(2,5),(3,4),(4,8),(5,8),(6,8))
n=len(V); edges=[(V.index(u),V.index(v)) for u,v in EDGES]
a=[0]*n
for i,j in edges:a[i]|=1<<j;a[j]|=1<<i
U=(1<<n)-1

def independent(S,a):
 return all(not (a[u]&S) for u in range(len(a)) if S>>u&1)

def conn(a, S):
 if not S:return False
 X=S&-S
 while True:
  Y=X
  for i,b in enumerate(a):
   if X>>i&1:Y|=b&S
  if X==Y:return X==S
  X=Y

def isolator(S,a):
 if not independent(S,a):return False
 N=0
 for i,b in enumerate(a):
  if S>>i&1:N|=b
 return independent(((1<<len(a))-1)^N,a)

assert all(not isolator(1<<i,a) for i in range(n))
assert all(not isolator((1<<i)|(1<<j),a) for i,j in combinations(range(n),2))
assert isolator(sum(1<<V.index(i) for i in (0,2,6)),a)
# Independence-complex surface check, exact over every field by propagation.
faces={r:[tuple(s) for s in combinations(range(n),r) if independent(sum(1<<i for i in s),a)] for r in range(1,5)}
assert tuple(map(lambda r:len(faces[r]),range(1,5)))==(8,18,12,0)
t=faces[3]; incident=Counter(e for tri in t for e in combinations(tri,2))
assert set(incident)==set(faces[2]) and set(incident.values())=={2}
assert set().union(*(set(x) for x in t))==set(range(n))
assert conn([sum(1<<j for j in range(len(t)) if j!=i and len(set(t[i])&set(t[j]))==2) for i in range(len(t))],(1<<len(t))-1)
assert conn([U^(a[i]|(1<<i)) for i in range(n)],U)

# Resource-constrained reachability in the two-layer directed graph.
# Retain a coordinatewise minimal antichain for each state; dominated paths
# can never improve any extension.  Removing repeated states bounds each
# undirected constrained edge's demand by two (both directed orientations).
neighbors=[[] for _ in range(n)]
for j,(u,v) in enumerate(edges):neighbors[u].append((v,j));neighbors[v].append((u,j))
z=(0,)*len(edges)
def le(x,y):return all(a<=b for a,b in zip(x,y))

def pareto(u):
 L=[set() for _ in range(2*n)]; L[2*u].add(z);Q=deque([(2*u,z)])
 while Q:
  v,b=Q.popleft()
  if b not in L[v]:continue
  for w,j in neighbors[v//2]:
   if v%2:
    if b[j]==2:continue
    c=b[:j]+(b[j]+1,)+b[j+1:]
   else:c=b
   h=2*w+1-v%2
   if any(le(x,c) for x in L[h]):continue
   L[h]={x for x in L[h] if not le(c,x)};L[h].add(c);Q.append((h,c))
 return L

pairs=list(combinations(range(n),2))+[(i,i) for i in range(n)]
P=[pareto(i) for i in range(n)]
budgets=[P[i][2*j+1] for i,j in pairs]
assert all(budgets[p]==P[j][2*i+1] for p,(i,j) in enumerate(pairs))
# Direct Cartesian enumeration of all supersets of each minimal budget.
# Use integer masks and base-three config codes (least-significant trit first).
Q=[0]*(3**len(edges));pw=[3**j for j in range(len(edges))]
for p,L in enumerate(budgets):
 for b in L:
  for x in product(*(range(v,3) for v in b)):
   idx=sum(v*w for v,w in zip(x,pw));Q[idx]|=1<<p
patterns=set(Q[1:]); orig=Q[0]
assert orig==sum(1<<p for p,(u,v) in enumerate(pairs) if u!=v and a[u]>>v&1)
assert len(patterns)==432 and orig not in patterns

# MCS followed by a literal perfect-elimination certificate, not the
# author's greedy simplicial-vertex deletion routine.
def chordal_complement(g,S):
 C=[S&~(g[i]|(1<<i)) for i in range(len(g))];W=S; order=[];weights=[0]*len(g)
 while W:
  v=max((i for i in range(len(g)) if W>>i&1),key=lambda i:(weights[i],-i));W^=1<<v;order.append(v)
  for i in range(len(g)):
   if W&C[v]&(1<<i):weights[i]+=1
 # MCS ordering reversed must be a perfect elimination ordering.
 W=S
 for v in reversed(order):
  W^=1<<v; B=W&C[v]
  if any(B&~(C[i]|(1<<i)) for i in range(len(g)) if B>>i&1):return False
 return True

def polar(mask):
 g=[0]*(2*n)
 for p,(u,v) in enumerate(pairs):
  if mask>>p&1:
   if u==v:v+=n
   g[u]|=1<<v;g[v]|=1<<u
 return tuple(g)

visited=0;bad=0;all_first=True
for mask in patterns:
 g=polar(mask)
 @lru_cache(None)
 def certify(S):
  global visited,all_first
  visited+=1
  live=[v for v in range(n) if S>>v&1 and S>>(n+v)&1 and g[v]>>(n+v)&1]
  if not live:
   # Isolated leaves can be discarded. The base is a proper induced
   # subgraph or strict supergraph of the author's G on its 8 vertices.
   return (S&U)!=U or any((g[v]&U)!=a[v] for v in range(n))
  first=live[0]
  if chordal_complement(g,S&~(g[first]|(1<<first))) and certify(S&~(1<<first)):return True
  all_first=False
  return any(chordal_complement(g,S&~(g[v]|(1<<v))) and certify(S&~(1<<v)) for v in live[1:])
 if not certify((1<<(2*n))-1):bad+=1
assert bad==0
print('pareto labels',sum(len(L) for L in budgets),'configs',len(Q)-1,'patterns',len(patterns),'certificate nodes',visited,'bad',bad,'first leaf works throughout',all_first)

# Independent small anchored classification: n=8, any connected graph with
# v>=3 must have max degree 3; fix a cubic vertex 0, N={1,2,3},
# antineighborhood matching {4,5},{6,7}. Exactly 15 free edge bits.
fixed=[(0,1),(0,2),(0,3),(4,5),(6,7)]
free=list(combinations(range(1,4),2))+list(product(range(1,4),range(4,8)))
# Graph H=K4 with opposite edges subdivided twice.
ref=tuple(sorted((min(u,v),max(u,v)) for u,v in [(0,1),(1,2),(2,3),(3,0),(0,4),(4,5),(5,2),(1,6),(6,7),(7,3)]))
from itertools import permutations
orbit=set()
for p in permutations(range(8)):
 es=tuple(sorted((min(p[u],p[v]),max(p[u],p[v])) for u,v in ref));orbit.add(es)
assert len(orbit)==5040
surv=Counter()
for mask in range(1<<len(free)):
 es=fixed+[e for i,e in enumerate(free) if mask>>i&1];g=[0]*8
 for u,v in es:g[u]|=1<<v;g[v]|=1<<u
 if max(x.bit_count() for x in g)>3 or not conn(g,255):continue
 if any(isolator(1<<i,g) for i in range(8)):continue
 if any(isolator((1<<i)|(1<<j),g) for i,j in combinations(range(8),2)):continue
 key=tuple(sorted(es));assert key in orbit
 surv[len(es)]+=1
assert len(surv)==1 and set(surv)=={10}
print('anchored candidates',1<<len(free),'survivors by edges',dict(surv),'labeled orbit size',len(orbit))
