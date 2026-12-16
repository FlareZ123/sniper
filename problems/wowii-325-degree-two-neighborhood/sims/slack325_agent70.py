"""Independent exact checks of union-neighborhood WOWII 325 and slack extensions.
Requires NetworkX. Analytic theorems do not depend on these checks.
"""
import itertools
import random
import networkx as nx

def params(G):
 S={v for v in G if G.degree(v)==2}
 A=S|{w for v in S for w in G[v]}
 comps=list(nx.connected_components(G.subgraph(A)))
 k=len(comps);n=len(G)
 non=list(nx.non_edges(G))
 if not non:return None
 c=max(len(set(G[u])&set(G[v])) for u,v in non)
 return n-c,k,S,comps,[(u,v) for u,v in non if len(set(G[u])&set(G[v]))==c]

def sizes(G):
 V=list(G); ix={v:i for i,v in enumerate(V)}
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

def check(G,literal=False,tmax=5):
 n=len(G);assert n>=2 and nx.is_connected(G)
 data=params(G)
 if data is None:
  if literal:assert sizes(G)=={2}
  return (0,0,0)
 p,k,S,comps,pairs=data;m=p-2
 if n>=5:
  rhs=p==2 and k==1
  assert (p<=k+1)==rhs
  if rhs:
   for u,v in pairs:
    C=set(G[u])&set(G[v]);assert C&S
 if p<=k+1 and literal:assert sizes(G)=={2}
 for t in range(1,tmax+1):
  if p>k+t:continue
  for u,v in pairs:
   C=set(G[u])&set(G[v]);R=set(G)-C-{u,v}
   if len(C)<3:continue
   if C&S:
    B=next(X for X in comps if u in X)
    assert v in B and C&S<=B
    assert all(X<=R for X in comps if X!=B)
    assert k<=1+m//3 and m<=3*(t-1)//2
   else:
    assert all(X&R for X in comps) and k<=m
    good=[X for X in comps if len(X&R)==1]
    assert len(good)>=m-2*(t-2)
    for X in good:
     x=next(iter(X&R));assert x in S and X=={x}|set(G[x])
    if len(good)>=2:
     assert all(not ({u,v}&X) for X in good)
 if n<7 or p>k+2:return (1,p<=k+1,0)
 for u,v in pairs:
  C=set(G[u])&set(G[v]);R=set(G)-C-{u,v}
  if m==0:
   assert p==2 and k in (0,1)
   if literal:
    assert sizes(G)==({2}|sizes(G.subgraph(C)))
  elif m==1:
   assert p==3 and k==1 and S
   if literal:
    expected={2} if C&S else {2}|sizes(G.subgraph(C|R))
    assert sizes(G)==expected,(list(G.edges),expected,sizes(G))
  else:
   assert k==m and S==R and len(C)>=2*m and n>=3*m+2
   A=[set(G[x]) for x in R]
   assert all(len(a)==2 and a<=C for a in A)
   assert len(set.union(*A))==2*m
   assert all(not any(G.has_edge(x,y) for x in a for y in b) for a,b in itertools.combinations(A,2))
   U=C-set.union(*A);assert all(set(G[x])&C for x in U)
   if literal:
    ss=sizes(G.subgraph(C|R));assert ss and min(ss)>=m+1
    assert sizes(G)==({m+1}|ss)
 return (1,p<=k+1,1)

def family(m,h,rng,with_pair_edges=True):
 # u,v=0,1; residual degree-two vertices r_i=2..m+1;
 # pairs a_i,b_i are the next 2m; uncovered C last h.
 G=nx.Graph();G.add_nodes_from(range(2+3*m+h));C=list(range(2+m,len(G)))
 G.add_edges_from((u,c) for u in (0,1) for c in C)
 A=[]
 for i in range(m):
  a,b=C[2*i:2*i+2];A.append((a,b));G.add_edges_from([(2+i,a),(2+i,b)])
  if with_pair_edges and rng.random()<.5:G.add_edge(a,b)
 U=C[2*m:]
 for u in U:
  for v in C:
   if u!=v and rng.random()<.25:G.add_edge(u,v)
  if G.degree(u)==2:G.add_edge(u,rng.choice(C[:2*m]))
 assert params(G)[:2]==(m+2,m)
 return G

def main():
 rng=random.Random(70);counts=[0,0,0];n_atlas=0
 for G in nx.graph_atlas_g():
  if len(G)>1 and nx.is_connected(G):
   n_atlas+=1;a=check(G,True);counts=[x+y for x,y in zip(counts,a)]
 n_random=0;good=0
 for i in range(5000):
  n=rng.randrange(7,25);G=nx.gnp_random_graph(n,rng.random(),seed=rng.randrange(2**32))
  if nx.is_connected(G):
   n_random+=1;a=check(G,False);good+=a[2]
 n_construct=0;n_lit=0
 for m in range(2,11):
  for h in range(0,8):
   for j in range(12):
    G=family(m,h,rng);lit=len(G)<=14;check(G,lit);n_construct+=1;n_lit+=lit
 for m in range(2,25):
  G=family(m,0,rng)
  if len(G)<=14:assert sizes(G)=={m+1,2*m}
 # P5: counterexample for the other overbar reading.
 G=nx.path_graph(5);non=list(nx.non_edges(G));common=[len(set(G[u])&set(G[v])) for u,v in non]
 assert max(common)==1 and min(common)==0 and params(G)[1]==1 and sizes(G)=={3,4}
 print('atlas',n_atlas,'noncomplete/original/slack2',counts,'random',n_random,'slack2',good,'constructed',n_construct,'literal constructed',n_lit,'PASS')
if __name__=='__main__':main()
