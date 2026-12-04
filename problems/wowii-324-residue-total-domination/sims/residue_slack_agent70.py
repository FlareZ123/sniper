"""Independent exact diagnostics for complement-union residue bounds.
Uses NetworkX for graph generation only; all graph invariants literal.
The manuscript proves the bounds without computations.
"""
import itertools
import random
import networkx as nx

def complement_res(G):
 d=sorted(dict(nx.complement(G).degree()).values())
 while not (len(set(d))==1 and d[0]==len(d)-1):
  x=d.pop(0)
  for i in range(len(d)-x,len(d)):d[i]-=1
  assert min(d,default=0)>=0
  d.sort()
 return len(d)

def direct_res(G):
 d=sorted(dict(G.degree()).values(),reverse=True)
 while d[0]:
  x=d.pop(0)
  for i in range(x):d[i]-=1
  d.sort(reverse=True)
 return len(d)

def sizes(G):
 V=list(G);ix={v:i for i,v in enumerate(V)}
 N=[sum(1<<ix[w] for w in G[v]) for v in V];out=set()
 for D in range(1,1<<len(V)):
  seen=0
  for a in N:
   m=a&D
   if not m:break
   if m&(m-1)==0:seen|=m
  else:
   if seen==D:out.add(D.bit_count())
 return out

def classification(H):
 C=[H.subgraph(V) for V in nx.connected_components(H) if len(V)>1]
 def complete(G):return G.number_of_edges()==len(G)*(len(G)-1)//2
 if all(len(G)<=3 for G in C):return True
 if len(C)==1:
  G=C[0]
  if complete(G):return True
  if len(G)>=4:
   return any(0<G.degree(v)<len(G)-1 and complete(G.subgraph(set(G)-{v})) for v in G)
 if len(C)==2:
  a,b=sorted(C,key=len)
  return len(a)==2 and len(b)>=4 and complete(b)
 return False

def check(G,literal=False):
 r=direct_res(G);assert r==complement_res(G);H=nx.complement(G)
 q=max((len(set(H[u])|set(H[v])) for u,v in H.edges),default=0)
 assert (q<=r+1)==classification(H)
 if H.number_of_edges():
  t=q-r;assert t>=0
  A={v for v in H if H.degree(v)>=r-1};L=set(H)-A;k=len(A)-r
  assert k>=0
  M=len(A)*(len(A)-1)//2-H.subgraph(A).number_of_edges()
  EL=H.subgraph(L).number_of_edges()
  assert EL+M<=k*(k+3)//2
  assert k*(r-t-3)<=r*t
  if r>=4 and t<=2:
   assert k<=(3 if r<=5 else 2),(r,t,k)
  if literal and q<=r+2:assert max(sizes(G))<=4
  if literal and q<=r+1:assert sizes(G)=={2}
  if literal and t>=2 and r>(t+1)*(t+3):assert max(sizes(G))<=2*t
 return q<=r+1,q<=r+2

def main():
 rng=random.Random(70);N=Q1=Q2=0
 for G in nx.graph_atlas_g():
  if len(G)>1 and nx.is_connected(G):
   a,b=check(G,True);N+=1;Q1+=a;Q2+=b
 print('atlas',N,'q<=r+1',Q1,'q<=r+2',Q2,flush=True)
 N=Q1=Q2=literal=0
 # Generate complement components including long cliques, near-cliques and
 # arbitrary small components. The final universal G vertex ensures connected.
 for _ in range(6000):
  n=rng.randrange(2,22);H=nx.complete_graph(n)
  for u,v in list(H.edges):
   if rng.random()<rng.random()*.25:H.remove_edge(u,v)
  for j in range(rng.randrange(4)):
   m=rng.randrange(1,8);J=nx.gnp_random_graph(m,rng.random(),seed=rng.randrange(2**32));H=nx.disjoint_union(H,J)
  H.add_node(len(H));G=nx.complement(H);a,b=check(G,len(G)<=12);N+=1;Q1+=a;Q2+=b;literal+=len(G)<=12
 print('seeded complement-components',N,'q<=r+1',Q1,'q<=r+2',Q2,'literal subset',literal,flush=True)
 for t in range(1,21):
  G=nx.disjoint_union_all([nx.path_graph(2) for _ in range(t)]);G.add_node(2*t);G.add_edges_from((2*t,u) for u in range(2*t))
  H=nx.complement(G);q=max((len(set(H[u])|set(H[v])) for u,v in H.edges),default=0)
  r=direct_res(G)
  if t==1:assert r==1 and q==0
  else:assert r==t and q==2*t
  if t<=6:assert sizes(G)=={2,2*t}
  check(G,t<=6)
 # Other overbar reading: complement of the union gives common G neighbors.
 G=nx.path_graph(5);H=nx.complement(G);vals=[len(set(G[u])&set(G[v])) for u,v in H.edges]
 assert max(vals)==1 and direct_res(G)==2 and sizes(G)=={3,4}
 print('20 sharp families; alternate P5; PASS')
if __name__=='__main__':main()
