import networkx as nx
from collections import Counter,defaultdict
shapes=[];autos=[]
with open('shapes.txt') as f:
 next(f)
 for ln in f:
  b,c,r,ne,*ed=map(int,ln.split());edges=list(zip(ed[::2],ed[1::2]));G=nx.Graph();G.add_nodes_from(range(b+c));G.add_edges_from(edges);nx.set_node_attributes(G,{v:v<b for v in G},'B');shapes.append((b,c,r,edges));autos.append([tuple(m[i] for i in range(b+c)) for m in nx.algorithms.isomorphism.GraphMatcher(G,G,node_match=lambda a,b:a['B']==b['B']).isomorphisms_iter()])
seen=set();types=[];count=Counter()
for ln in open('local.txt'):
 a=list(map(int,ln.split()));sid,e,b,c,r,k,m,h,l,cm,hue=a[:11];ports=list(zip(a[11::2],a[12::2]));ports_by_m=[[] for _ in range(m)]
 for v,x in ports:ports_by_m[x].append(v)
 key=min((sid,e,h,sum(1<<p[u] for u in range(b) if l>>u&1),tuple(sorted((tuple(sorted(p[v] for v in vs)),(hue>>x&1)^flip,cm>>x&1) for x,vs in enumerate(ports_by_m)))) for p in autos[sid] for flip in [0,1])
 if key in seen:continue
 seen.add(key);types.append(a);count[e]+=1
with open('types.txt','w') as f:
 print(len(types),file=f)
 for a in types: print(*a,file=f)
print(count)
