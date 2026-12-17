"""Generate every typed connector and marked base for non-rank charge Q=4 or 5.
NetworkX 3.6.1 graph atlas (all unlabeled graphs through seven vertices),
nonisomorphic trees, and exact isomorphism tests; WL hashes only bucket graphs.
"""
import sys
import networkx as nx
from itertools import combinations
from collections import defaultdict, Counter

def graphs(n,r):
 if n==1:
  if r==0:yield nx.empty_graph(1)
  return
 if r==0:yield from nx.nonisomorphic_trees(n);return
 bins=defaultdict(list)
 for t in nx.nonisomorphic_trees(n):
  for u,v in nx.non_edges(t):
   g=t.copy();g.add_edge(u,v)
   h=nx.weisfeiler_lehman_graph_hash(g)
   if any(nx.is_isomorphic(g,x) for x in bins[h]):continue
   bins[h].append(g);yield g

def shapes(Q):
 shapes=[];cnt=Counter()
 for b in range(1,Q+1):
  for r in range(2):
   for z in range(2*b-2+2*r+1):
    n=b+z
    if n==1 and r:continue
    if n>1 and b==1 and r==0:continue
    if not any(0<=b-2+2*e+2*r<=Q and 2*(b-2)+2*e+4*r<=2*Q-3 for e in range(max(0,2-b),Q+1)):continue
    for G in graphs(n,r):
     for B in combinations(G.nodes,b):
      B=set(B);Z=set(G)-B
      if any(G.degree(v)<2 or not (set(G[v])&B) for v in Z):continue
      order=sorted(B)+sorted(Z);m={v:i for i,v in enumerate(order)}
      g=nx.relabel_nodes(G,m);nx.set_node_attributes(g,{i:int(i<b) for i in g},'B')
      def six(u,v,depth,seen):
       if depth==5:return u in g[v]
       return any(six(u,w,depth+1,seen|{w}) for w in g[v] if w not in seen and w>u)
      if any(six(u,u,0,{u}) for u in g):continue
      if any(nx.is_isomorphic(g,h,node_match=lambda a,c:a['B']==c['B']) for h in shapes if h.number_of_nodes()==n and h.number_of_edges()==g.number_of_edges() and sum(nx.get_node_attributes(h,'B').values())==b):continue
      shapes.append(g);cnt[b,z,r]+=1
 assert len(shapes)=={4:74,5:451}[Q]
 print(len(shapes))
 for g in shapes:
  b=sum(nx.get_node_attributes(g,'B').values());n=len(g);r=g.number_of_edges()-n+1
  print(b,n-b,r,*(sum(1<<j for j in g[i]) for i in range(n)))
 print('shape counts',dict(sorted(cnt.items())),file=sys.stderr)

def marks(Q):
 states=[];cnt=Counter();atlas=nx.graph_atlas_g()
 # For Q=5, order 8 has <=6 edges, hence disconnected. Every connected
 # component has <=7 vertices; enumerate their multisets exactly.
 cs=[g for g in atlas if 1<=len(g)<=7 and nx.is_connected(g) and g.number_of_edges()<=6]
 def bigger(pos,n,e,parts):
  if n==0:
   yield nx.disjoint_union_all(parts);return
  for i in range(pos,len(cs)):
   g=cs[i]
   if len(g)<=n and g.number_of_edges()<=e:yield from bigger(i,n-len(g),e-g.number_of_edges(),parts+[g])
 for G in list(atlas)+(list(bigger(0,8,6,[])) if Q==5 else []):
  a=len(G);e=G.number_of_edges()
  if not 3<=a<=2*Q-2 or 2*e-a>Q:continue
  adj=[sum(1<<j for j in G[i]) for i in range(a)]
  act=0
  for i in range(a):
   if any(G.degree(j)>1 for j in G[i]):act|=1<<i
  autos=[tuple(m[i] for i in range(a)) for m in nx.algorithms.isomorphism.GraphMatcher(G,G).isomorphisms_iter()]
  def move(bits,p):return sum(1<<p[i] for i in range(a) if bits>>i&1)
  for L in range(1<<a):
   q=2*e-L.bit_count()
   if not 0<=q<=Q or any(L>>i&1 and not adj[i] for i in range(a)):continue
   if a-act.bit_count()>2*(Q-q):continue
   for H in range(2,1<<a,2):
    # Hub swap: canonical hue mask has bit 0 equal to 0.
    equiv=[]
    for p in autos:
     h=move(H,p)
     if h&1:h^=(1<<a)-1
     equiv.append((move(L,p),h))
    if (L,H)!=min(equiv):continue
    ok=True
    for i in range(a):
     own=H if H>>i&1 else ((1<<a)-1)^H
     if own.bit_count()==1 and ((L>>i&1) or not(adj[i]&~own)):ok=False
    if not ok:continue
    states.append((a,L,H,q,act,*adj));cnt[a,q]+=1
 assert len(states)=={4:706,5:7284}[Q]
 print(len(states));print('\n'.join(' '.join(map(str,s)) for s in states))
 print('base counts',dict(sorted(cnt.items())),file=sys.stderr)
if __name__=='__main__':
 Q=int(sys.argv[1]);assert Q in (4,5)
 {'shapes':shapes,'marks':marks}[sys.argv[2]](Q)
