"""Check the nonplanar hard cases from the independent cubic census.
NetworkX supplies only a candidate Kuratowski subgraph; its validity is then
checked explicitly by suppressing degree-two vertices and testing K3,3.
The generation/size-five-separator checks are in census.cpp.
"""
from pathlib import Path
from itertools import combinations
import hashlib, json
import networkx as nx
from covers import gp,bits,component_sizes,mask,power

def graph(key):
 n=len(key)//3;g=nx.Graph();g.add_nodes_from(range(n));g.add_edges_from((i,j) for i in range(n) for j in key[3*i:3*i+3]);assert all(d==3 for _,d in g.degree());assert nx.is_connected(g);return g

def kuratowski(g):
 planar,H=nx.check_planarity(g,counterexample=True);assert not planar
 assert all(g.has_edge(u,v) for u,v in H.edges());assert nx.is_connected(H)
 assert all(d in [2,3] for _,d in H.degree())
 branch={v for v,d in H.degree() if d==3};assert len(branch)==6
 used_edges=set();used_inner=set();K=nx.Graph();K.add_nodes_from(branch)
 paths=[]
 for u in sorted(branch):
  for v in sorted(H[u]):
   if tuple(sorted((u,v))) in used_edges:continue
   path=[u,v];used_edges.add(tuple(sorted((u,v))));prev=u;cur=v
   while cur not in branch:
    assert cur not in used_inner;used_inner.add(cur)
    nxt,=set(H[cur])-{prev};e=tuple(sorted((cur,nxt)));assert e not in used_edges;used_edges.add(e);path.append(nxt);prev,cur=cur,nxt
   assert cur!=u and not K.has_edge(u,cur);K.add_edge(u,cur);paths.append(path)
 assert used_inner==set(H)-branch
 assert used_edges=={tuple(sorted(e)) for e in H.edges()}
 assert len(K)==6 and K.number_of_edges()==9 and nx.is_bipartite(K) and all(d==3 for _,d in K.degree())
 return paths

def keylist(path,n):
 s=path.read_bytes();assert len(s)%(3*n)==0;return [s[i:i+3*n] for i in range(0,len(s),3*n)]

def gp_graph(p,t):
 a=gp(p,t);g=nx.Graph();g.add_nodes_from(range(len(a)));g.add_edges_from((u,v) for u,s in enumerate(a) for v in bits(s));return g

def has5(a):
 n=len(a)
 for d in combinations(range(n),5):
  if component_sizes(a,mask(d))[0] <= (n-4)//2:return list(d)
 return None

def main():
 paths=list(sorted(Path('.').glob('hard_18_*.bin')));keys=sorted(set(k for p in paths for k in keylist(p,18)));assert len(keys)==224
 certs=[]
 for key in keys:
  g=graph(key);certs.append({'key':key.hex(),'paths':kuratowski(g)})
 print('n=18 unique hard cases',len(certs),'explicit K3,3 subdivisions verified',len(certs),'sha256 of concatenated canonical keys',hashlib.sha256(b''.join(keys)).hexdigest())
 # Read the unique hard graph of order 16 from the C++ log and identify it.
 lines=[x for x in Path('census_checks.txt').read_text().splitlines() if x.startswith('HARD n=16 type=0 edges=')];assert len(lines)==1
 e=[tuple(map(int,x.split(','))) for x in lines[0].split('edges=')[1].strip(';').split(';')];g=nx.Graph(e);mk=gp_graph(8,3);assert nx.is_isomorphic(g,mk)
 print('n=16 unique hard cubic graph is GP(8,3), K3,3 subdivision:',kuratowski(mk))
 # If all single-edge deletions admit a 5-set separator, monotonicity rules
 # out every proper subgraph of the unique minimum-order maximal graph.
 a=gp(8,3);edge_certs=[]
 for u,v in sorted(mk.edges()):
  b=a[:];b[u]^=1<<v;b[v]^=1<<u;s=has5(b);assert s is not None
  edge_certs.append({'edge':[u,v],'separator':s})
 print('GP(8,3) all',len(edge_certs),'single-edge deletions have explicit 5-separators')
 # Planarity upper witness, checked constructively by standard embedding too.
 dodec=gp_graph(10,2);assert nx.check_planarity(dodec)[0];assert nx.is_isomorphic(dodec,nx.dodecahedral_graph());print('GP(10,2) matches the dodecahedral graph')
 Path('kuratowski.json').write_text(json.dumps({'order18':certs,'order16':kuratowski(mk),'edge_deletions16':edge_certs},separators=(',',':'))+'\n')
if __name__=='__main__':main()
