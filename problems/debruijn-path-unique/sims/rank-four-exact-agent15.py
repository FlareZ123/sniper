#!/usr/bin/env python3
# Exact 0-1 certificate. All constraints derived directly from cyclic contexts.
from itertools import permutations
from collections import Counter, deque

def rank(t): return tuple(sorted(t).index(x) for x in t)
E=list(permutations(range(5))); G=list(dict.fromkeys((rank(e[:-1]),rank(e[1:])) for e in E));gi={g:i for i,g in enumerate(G)}
weights=Counter(gi[rank(e[:-1]),rank(e[1:])] for e in E)
rows=[]
for p in permutations(range(1,6)):
 w=(0,)+p;C=[rank(tuple(w[(i+j)%6] for j in range(4))) for i in range(6)]
 a=Counter(gi[C[i],C[(i+1)%6]] for i in range(6))
 rows.append((a,3 if p in (tuple(range(1,6)),tuple(range(5,0,-1))) else 4))
for u,v in G:
 if u<v and (v,u) in gi: rows.append((Counter({gi[u,v]:1,gi[v,u]:1}),1))
# Nonnegative integer dual weights (divided by 18). A checker derives the identity.
dual={0:9,5:2,7:10,10:13,13:4,14:2,15:4,17:5,19:4,20:13,22:1,25:2,26:2,27:14,28:4,30:11,31:6,32:12,35:16,38:2,40:13,42:3,43:2,45:14,46:4,49:2,50:13,53:1,56:1,57:2,59:1,60:1,63:1,65:2,68:1,70:2,73:4,75:12,79:1,80:3,82:4,83:1,84:17,85:13,87:2,88:1,89:11,90:1,91:12,92:4,93:4,97:4,100:13,101:1,102:5,104:1,105:14,106:1,110:12,118:11,119:9}
assert all(isinstance(v,int) and v>0 for v in dual.values())
assert sum(dual[i]*rows[i][1] for i in dual)==18*79
for j in range(len(G)):
 assert sum(v*rows[i][0][j] for i,v in dual.items())==18*weights[j]
# Any objective >=79 forces exact equality in every positive dual row.
cons=[(list(a.items()),b if i in dual else 0,b) for i,(a,b) in enumerate(rows)]
# Add loop assignments via constraints.
for j,(u,v) in enumerate(G):
 if u==v:cons.append(([(j,1)],0,0))
# redundant but helpful global objective
cons.append((list(weights.items()),79,79))
N=len(G);inc=[[] for _ in G]
for i,(a,l,h) in enumerate(cons):
 for j,w in a:inc[j].append(i)
# DPLL with exact interval propagation of nonnegative weighted cardinality rows.
nodes=0

def prop(x,queue):
 queue=deque(queue);inq=set(queue)
 while queue:
  i=queue.popleft();inq.remove(i);a,l,h=cons[i];lo=sum(w for j,w in a if x[j]==1);free=[(j,w) for j,w in a if x[j]<0];hi=lo+sum(w for j,w in free)
  if lo>h or hi<l:return False
  for j,w in free:
   v=0 if lo+w>h else 1 if hi-w<l else -1
   if v<0:continue
   if x[j]>=0 and x[j]!=v:return False
   x[j]=v
   for k in inc[j]:
    if k not in inq:inq.add(k);queue.append(k)
 return True

def dfs(x,queue):
 global nodes
 nodes+=1
 if not prop(x,queue):return False
 if all(v>=0 for v in x):return True
 # choose variable in smallest residual equality; count additional tight rows
 score=[0]*N
 for a,l,h in cons[:-1]:
  free=[j for j,w in a if x[j]<0]
  if not free:continue
  val=1000//(len(free)**2) if l==h else 100//(len(free)**2)
  for j in free:score[j]+=val
 j=max((j for j in range(N) if x[j]<0),key=lambda j:score[j])
 for v in (0,1):
  y=x.copy();y[j]=v
  if dfs(y,inc[j]):return True
 return False
assert not dfs([-1]*N,range(len(cons)))
print('PASS: no 79-edge rank-only assignment, exact DPLL nodes',nodes)
L=[3,3,4,4,4,4,2,2,1,4,1,4,2,3,1,0,1,0,2,3,1,0,1,0]
V=list(permutations(range(4))); levels=dict(zip(V,L)); count=sum(levels[rank(e[:-1])]<levels[rank(e[1:])] for e in E)
assert count==78
print('PASS: exact optimum',count,'/120')
