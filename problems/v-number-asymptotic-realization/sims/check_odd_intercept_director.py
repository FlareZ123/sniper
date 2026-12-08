import itertools as it
from collections import Counter
from functools import lru_cache
V=tuple(v for v in range(9) if v!=7)
E=tuple(sorted(map(lambda e:tuple(sorted(e)),[(0,4),(0,1),(0,5),(1,6),(2,3),(2,5),(3,4),(4,8),(5,8),(6,8)])))
# relabel vertices 0..7
E=tuple((V.index(u),V.index(v)) for u,v in E); n=len(V); N=[[] for _ in range(n)]
for i,(u,v) in enumerate(E):N[u].append((v,i));N[v].append((u,i))
# Static certificate: independence complex is a connected pure 2-complex
# with every edge in exactly two triangles, connected triangle dual graph,
# and Euler characteristic 2. Thus H2 is nonzero over every field,
# but every proper induced subcomplex/edge-deletion subcomplex has H2=0.
def connected(nodes, adjacent):
 if not nodes:return True
 seen={nodes[0]}; todo=[nodes[0]]
 while todo:
  x=todo.pop()
  for y in nodes:
   if y not in seen and adjacent(x,y):seen.add(y);todo.append(y)
 return len(seen)==len(nodes)
F=lambda r:[s for s in it.combinations(range(n),r) if not any(e in E for e in it.combinations(s,2))]
assert not any(all(e in E for e in it.combinations(s,2)) for s in it.combinations(range(n),3))
assert [len(F(r)) for r in range(1,5)]==[8,18,12,0]
T=F(3); counts=Counter(e for t in T for e in it.combinations(t,2))
assert set(counts)==set(F(2)) and set(counts.values())=={2}
assert connected(list(range(n)),lambda u,v:tuple(sorted((u,v))) in counts)
assert connected(T,lambda a,b:len(set(a)&set(b))==2)
# Exact v(E)=3: an independent set's open neighborhood covers all edges.
def good(S):
 C={w for v in S for w,_ in N[v]}
 return all(u in C or v in C for u,v in E)
assert not any(good(S) for r in (1,2) for S in F(r))
assert good((V.index(0),V.index(2),V.index(6)))
# Induced matching witnesses the lower bound on every power.
assert set(e for e in E if set(e)<={0,1,2,3})=={(0,1),(2,3)}
P=tuple(3**i for i in range(len(E))); K=3**len(E)
# bit positions for all original pairs, including loops
pairs=list(it.combinations_with_replacement(range(n),2)); B={e:1<<i for i,e in enumerate(pairs)}
base=sum(B[e] for e in E); flags=[0]*K; paths=0
for s in range(n):
 def dfs(v,par,seen,m):
  global paths
  paths+=1
  if par==1:flags[m]|=B[tuple(sorted((s,v)))]
  for w,e in N[v]:
   t=1<<(2*w+1-par)
   if not seen&t:dfs(w,1-par,seen|t,m+(P[e] if par else 0))
 dfs(s,0,1<<(2*s),0)
for p in P:
 for block in range(0,K,3*p):
  for i in range(block+p,block+3*p):flags[i]|=flags[i-p]
assert flags[0]==base
assert paths==2320 and len(set(flags[1:]))==432
assert all(m!=base for m in flags[1:])
patterns=set(flags[1:]);print('paths',paths,'patterns',len(patterns),'configs',K-1,flush=True)
# prove reg quotient <= 2 by base sphere certificate and recursive loop vertex deletion
# graph represented by ordinary adjacency bitmasks, leaves n+i at looped i
@lru_cache(None)
def chordal_complement(adj,mask):
 # existence of simplicial elimination ordering; chordal iff perfect elimination
 while mask:
  found=False
  for v in range(len(adj)):
   if not (mask>>v&1):continue
   neigh=mask&~adj[v]&~(1<<v)
   if all(not (adj[w]&neigh) for w in range(len(adj)) if neigh>>w&1):
    mask^=1<<v;found=True;break
  if not found:return False
 return True

def cert(m):
 adj=[0]*(2*n);orig=(1<<n)-1;loops=0;ordinary=0
 for (u,v),b in B.items():
  if m&b:
   if u==v:loops|=1<<u;v+=n
   else:ordinary|=b
   adj[u]|=1<<v;adj[v]|=1<<u
 adj=tuple(adj)
 @lru_cache(None)
 def recurse(mask):
  alive=mask&loops&(mask>>n)
  if not alive:
   # Remaining graph consists of original vertices and isolated leaves;
   # strict deletion from the independence sphere (or proper induced set).
   return (mask&orig)!=orig or ordinary!=base
  for v in range(n):
   if alive>>v&1 and chordal_complement(adj,mask&~adj[v]&~(1<<v)) and recurse(mask&~(1<<v)):
    return True
  return False
 return recurse(orig|(loops<<n))
bad=[]
for m in patterns:
 if not cert(m):bad.append(m)
print('certified',len(patterns)-len(bad),'bad',len(bad),flush=True)
assert not bad
