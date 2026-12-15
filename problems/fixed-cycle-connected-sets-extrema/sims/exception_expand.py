import networkx as nx, itertools, collections, sys

def realize(b,es):
 G=nx.Graph();G.add_nodes_from(range(b));z=b
 for u,v,l in es:
  for i in range(l):G.add_edge(u,z);u=z;z+=1
  G.add_edge(u,v)
 return G

def N(G):
 n=len(G);adj=[sum(1<<j for j in G[i]) for i in range(n)];num=0;roots=[0]*n
 for s in range(1,1<<n):
  seen=s&-s;todo=seen
  while todo:
   i=(todo&-todo).bit_length()-1;todo^=1<<i
   new=adj[i]&s&~seen;todo|=new;seen|=new
  if seen==s:
   num+=1
   for i in range(n):roots[i]+=s>>i&1
 return num,roots

def dedup(gs):
 out=[];b=collections.defaultdict(list)
 for G in gs:
  h=nx.weisfeiler_lehman_graph_hash(G)
  if any(nx.is_isomorphic(G,H) for H in b[h]):continue
  b[h].append(G);out.append(G)
 return out

def expand(G):
 for u,v in G.edges():
  H=G.copy();H.remove_edge(u,v);H.add_edge(u,len(G));H.add_edge(v,len(G));yield H

def main():
 start={1:[nx.cycle_graph(3)]}
 for row in open(sys.argv[1]):
  c,b,e,*data=map(int,row.split());assert len(data)==3*e
  G=realize(b,list(zip(data[::3],data[1::3],data[2::3])))
  assert len(G)==c+2;start.setdefault(c,[]).append(G)
 observed=collections.defaultdict(list)
 for c,gs in start.items():
  while gs:
   new=[]
   for G in dedup(gs):
    n=len(G);v,roots=N(G)
    if v>1<<(n-1):
     observed[c,n].append(v)
     print(c,n,v,max(roots),sorted(set(roots)),nx.to_graph6_bytes(G,header=False).decode().strip(),flush=True)
     new+=list(expand(G))
   gs=new
 assert {k:sorted(v) for k,v in observed.items()}=={(1,3):[7],(1,4):[13],(1,5):[21],(3,5):[24,26],(3,6):[37,40,42],(3,7):[66],(6,8):[131,135]}
if __name__=='__main__':main()
