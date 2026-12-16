import networkx as nx
from itertools import combinations
from collections import Counter
shapes=[]; counts=Counter()
for r in range(3):
 for b in range(1,7-2*r):
  for c in range(max(0,2*b-2+2*r)+1):
   n=b+c
   if n==1:
    if r or c:continue
    graphs=[nx.empty_graph(1)]
   else: graphs=nx.nonisomorphic_trees(n)
   buckets={}
   for T in graphs:
    for added in combinations(list(nx.non_edges(T)),r):
     G=T.copy();G.add_edges_from(added)
     if sum(max(0,d-2) for _,d in G.degree())>4:continue
     if r and any(len(p)==6 for u,v in G.edges for p in nx.all_simple_paths(G,u,v,cutoff=5)):continue
     leaves={u for u in G if G.degree(u)<=1}
     if len(leaves)>b:continue
     for extra in combinations(sorted(set(G)-leaves),b-len(leaves)):
      B=leaves|set(extra)
      if any(not (set(G[v])&B) for v in set(G)-B):continue
      nx.set_node_attributes(G,{v:int(v in B) for v in G},'B')
      h=nx.weisfeiler_lehman_graph_hash(G,node_attr='B')
      bucket=buckets.setdefault(h,[])
      if any(nx.is_isomorphic(G,H,node_match=lambda a,b:a['B']==b['B']) for H in bucket):continue
      bucket.append(G.copy())
      order=sorted(B)+sorted(set(G)-B); idx={u:i for i,u in enumerate(order)}
      shapes.append((b,c,r,[(idx[u],idx[v]) for u,v in G.edges]))
      counts[b,c,r]+=1
   print('shape',b,c,r,counts[b,c,r],flush=True)
with open('shapes.txt','w') as f:
 print(len(shapes),file=f)
 for b,c,r,edges in shapes: print(b,c,r,len(edges),*[x for e in edges for x in e],file=f)
print('TOTAL',len(shapes),flush=True)
