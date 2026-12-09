import networkx as nx
from itertools import product,combinations

def env(s,b):
 m,r=divmod(s,6); return 8*m+(-1,0,1 if b else 2,3,3,4)[r]

def tds(G):
 N=[set(G[v]) for v in G]
 for k in range(2,len(G)+1):
  for D in combinations(G,k):
   if all(set(D)&n for n in N): return k

def arm_actual(k,p,x):
 # Exhaustive Boolean domination along an arm, conditioned on center and first vertex.
 ans=0
 for L in range(1,2*k+p+1):
  for chosen in combinations(range(1,L+1),k):
   S=set(chosen)
   if (1 in S)!=bool(x): continue
   if all((j==1 and p) or j-1 in S or j+1 in S for j in range(1,L+1)):
    ans=L;break
 return ans

def cap(k,p,x):
 return 2*k-(k%2)-x if not p else 2*k+1-k%2-2*x*(1-k%2)
for k in range(0,9):
 for p,x in product((0,1),repeat=2):
  assert arm_actual(k,p,x)<=max(0,cap(k,p,x))

# Independent DP: given first and center bit, minimum arm cost.
def costs(L,p,x):
 states={(p,x):x}
 for j in range(1,L+1):
  nxt={}
  for (prev,cur),val in states.items():
   for bit in ((0,) if j==L else (0,1)):
    if not(prev or bit): continue
    key=cur,bit
    nxt[key]=min(nxt.get(key,10**9),val+bit)
  states=nxt
 return min(states.values(),default=10**9)

def tdtripod(lengths):
 ls=[L for L in lengths if L]
 return min(p+sum(costs(L,p,x) for L,x in zip(ls,xs)) for p in (0,1) for xs in product((0,1),repeat=len(ls)) if any(xs))

def tds_cycle_tails(lengths):
 # Three triangle vertices with one tail from each, enumerate triangle bits
 return min(sum(bits)+sum(costs(L,b,x) if L else 0 for L,b,x in zip(lengths,bits,xs))
 for bits in product((0,1),repeat=3) for xs in product((0,1),repeat=3)
 if all((L>0 or not x) and (x or any(bits[j] for j in range(3) if j!=i)) for i,(L,x) in enumerate(zip(lengths,xs))))

def diamh(G):
 ds=dict(nx.all_pairs_shortest_path_length(G)); e={v:max(d.values()) for v,d in ds.items()}; B=[v for v in G if e[v]==max(e.values())]
 return max(min(ds[v][u] for u in B) for v in G)

def tripod(ls):
 G=nx.Graph();G.add_node((0,0))
 for i,L in enumerate(ls,1):
  prev=(0,0)
  for j in range(1,L+1):
   v=(i,j);G.add_edge(prev,v);prev=v
 return G

A=0
for G in nx.graph_atlas_g():
 if len(G)<2 or not nx.is_connected(G):continue
 s=tds(G); h=diamh(G); assert h<=env(s,nx.is_bipartite(G)),(G,s,h); A+=1

# Direct relaxed capacity maximization, independent formula for bipartite parity at top.
for s in range(2,181):
 best=0
 for p in (0,1):
  for a in range(1,s-p+1):
   for b in range(s-p-a+1):
    c=s-p-a-b
    lengths=sorted((cap(a,p,1),cap(b,p,0),cap(c,p,0)))
    if min(lengths)<1: continue
    best=max(best,min(lengths[0]+lengths[1],lengths[1]+lengths[2]-1))
 assert best==env(s,False),(s,best)

for s in range(2,121):
 m,r=divmod(s,6)
 ls=[(4*m,4*m,4*m-1),(4*m+1,4*m+1,4*m-1),(4*m+1,4*m+1,4*m),(4*m+2,4*m+2,4*m+1),(4*m+3,4*m+2,4*m+1),(4*m+3,4*m+3,4*m+1)][r]
 assert tdtripod(ls)==s,(s,ls,tdtripod(ls))
 G=tripod(ls);assert diamh(G)==env(s,True)
 if r==2:
  G=tripod((4*m+2,4*m+1,4*m+1));G.add_edge((1,1),(3,1))
  assert tds_cycle_tails((4*m+1,4*m+1,4*m))==s,(s,tds_cycle_tails((4*m+1,4*m+1,4*m)))
 else:
  u=(1,ls[0]);w=next(iter(G[u]));G.add_edges_from([(u,'twin'),(w,'twin')])
 assert not nx.is_bipartite(G) and diamh(G)==env(s,False)
print(f'PASS: {A} connected atlas graphs, arm capacities k<=8, 179 capacity maximizations, 238 extremizers, independent exact tripod and triangle-tail DP')
