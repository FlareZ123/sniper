import networkx as nx
from itertools import combinations
from collections import defaultdict

def theta(k):
 G=nx.Graph(); G.add_edges_from([(0,2),(2,1),(0,3),(3,1)])
 path=[0]+list(range(4,4+2*k-1))+[1]
 G.add_edges_from(zip(path,path[1:]));return G

def add_unique(lst,G):
 if not any(nx.is_isomorphic(G,H) for H in lst):lst.append(G)

def comps():
 by=defaultdict(list)
 for k in range(1,6):add_unique(by[2*k+3],theta(k))
 for n in range(5,10):
  for G in by[n]:
   for v,d in G.degree():
    if d<3:
     H=G.copy();H.add_edge(v,n);add_unique(by[n+1],H)
 return [(n,G) for n,gs in sorted(by.items()) for G in gs if n in [5,6,7,8,10] or len(nx.k_core(G,k=2))==n]

def encode(G):
 n=len(G);return (n,sum(1<<j for j,(u,v) in enumerate(combinations(range(n),2)) if G.has_edge(u,v)))

def instances():
 seen=defaultdict(list)
 for h,H in comps():
  if h>=15:continue
  # H upper floor(1.5h)+2 with attachment, +3 for core, except K2,3<=9.
  upper=9 if h==5 else 3*h//2+(3 if len(nx.k_core(H,k=2))==h else 2)
  if upper<=5*h//3:continue
  yield ('H',h,0,5*h//3+1,H)
  parts=nx.bipartite.sets(H)
  for part in parts:
   elig=[v for v in part if H.degree(v)<=2]
   for k in (1,2,3):
    for N in combinations(elig,k):
     J=H.copy();J.add_edges_from((h,v) for v in N)
     # Only isomorphism as graphs and target matters.
     key=(h,k,nx.weisfeiler_lehman_graph_hash(J));
     if any(nx.is_isomorphic(J,F) for F in seen[key]):continue
     seen[key].append(J)
     yield ('J',h,k,5*h//3+1+k,J)
if __name__=='__main__':
 cs=list(instances());print('count',len(cs),'by size',[(n,sum(len(G)==n for _,_,_,_,G in cs))for n in range(5,15)])
 with open('subcubic_instances.txt','w') as f:
  for typ,h,k,target,G in cs:
   n,bits=encode(G);f.write(f'{typ} {h} {k} {target} {n} {bits}\n')
