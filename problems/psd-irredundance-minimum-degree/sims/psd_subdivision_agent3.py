"""Exact subdivision criterion, all small complete-subdivision tests, and closure replay."""
from itertools import combinations
from collections import Counter
import random
import sys
import networkx as nx
from psd_clique_cover_agent3 import fort_masks,matroid

def subdiv(G,lengths):
 H=G.copy();classes={};n=len(G)
 for e,k in sorted(lengths.items()):
  if k==0:continue
  u,v=e;H.remove_edge(u,v);xs=list(range(n,n+k));n+=k;classes[e]=xs
  path=[u,*xs,v];H.add_edges_from(zip(path,path[1:]))
 return H,classes

def bridge_in_mask(G,A,u,v):
 S=[x for x in G if A>>x&1];H=G.subgraph(S).copy();H.remove_edge(u,v)
 return not nx.has_path(H,u,v)

def edge_test(G,fort,F,u,v):
 for A in range(1,len(fort)):
  if fort[A] and A>>u&1 and A>>v&1:
   parallel=not (F[A^(1<<u)]>>v&1)
   assert parallel== (not (F[A^(1<<v)]>>u&1))
   if bridge_in_mask(G,A,u,v)!=parallel:return False
 return True

def starforest(m,lengths):
 F=nx.Graph();F.add_nodes_from(range(m));F.add_edges_from(e for e,k in lengths.items() if k)
 return all(len(C)==1 or max(dict(F.subgraph(C).degree()).values())==len(C)-1 and F.subgraph(C).number_of_edges()==len(C)-1 for C in nx.connected_components(F))

def expected_residual(m,classes,blue):
 if m<=3:
  n=m+sum(map(len,classes.values()));r=m-1
  return 0 if blue.bit_count()>=r else ((1<<n)-1)^blue
 J=nx.Graph();J.add_nodes_from(range(m));counts={e:sum(blue>>x&1 for x in xs) for e,xs in classes.items()}
 J.add_edges_from(e for e,k in counts.items() if k)
 uns=[]
 for C in nx.connected_components(J):
  if not any(blue>>v&1 for v in C) and not any(k>=2 and e[0] in C for e,k in counts.items()):uns.append(C)
 if len(uns)<=1:return 0
 A=set().union(*uns);out=sum(1<<v for v in A)
 for e,xs in classes.items():
  if A.intersection(e):out|=sum(1<<x for x in xs if not blue>>x&1)
 return out

def atlas():
 stats=Counter();bridge_cases=0
 for G in nx.graph_atlas_g():
  if len(G)<2 or not nx.is_connected(G):continue
  fort,F=fort_masks(G);base=matroid(fort,F)[0]
  for u,v in G.edges():
   H,_=subdiv(G,{tuple(sorted((u,v))):1});hf,hF=fort_masks(H);got=matroid(hf,hF)[0]
   pred=base and edge_test(G,fort,F,u,v)
   assert pred==got,(G.edges(),u,v,pred,got)
   stats[(base,got)]+=1
   # Directly check old closure restriction and new-element forcing for all old seeds.
   w=len(G);N=1<<w
   for W in range(N):
    rr=hF[W|N];assert rr&(N-1)==F[W]
    assert bool(rr&N)==bool(F[W]&((1<<u)|(1<<v)))
   bridge_cases+=N
 print('single edge atlas:',dict(stats),'unseeded closure checks',bridge_cases)

def complete():
 cases=Counter();closure_masks=0;seen=set()
 def check(m,L):
  nonlocal closure_masks
  key=(m,tuple(sorted((e,k) for e,k in L.items() if k)))
  if key in seen:return
  seen.add(key)
  H,classes=subdiv(nx.complete_graph(m),L)
  if len(H)>13:return
  f,F=fort_masks(H);got=matroid(f,F)[0];pred=m<=3 or starforest(m,L)
  assert pred==got,(m,L,pred,got)
  cases[(m,got)]+=1
  if got:
   full=(1<<len(H))-1
   for blue in range(full+1):
    assert F[full^blue]==expected_residual(m,classes,blue),(m,L,blue)
   closure_masks+=full+1
 for m in range(2,7):
  E=list(nx.complete_graph(m).edges())
  # Full multiplicity-support cube through K5; all <=3-edge patterns for K6.
  for t in range(len(E)+1 if m<=5 else 4):
   for es in combinations(E,t):check(m,dict.fromkeys(es,1))
 rng=random.Random(31055)
 for _ in range(100):
  m=rng.randint(2,8);E=list(nx.complete_graph(m).edges());es=rng.sample(E,rng.randint(0,min(5,len(E))))
  check(m,{e:rng.randint(1,3) for e in es})
 print('complete subdivision tests',dict(cases),'distinct checked',sum(cases.values()),'positive closure masks',closure_masks)
 print('PASS: exact bridge/parallel criterion, projection formula, star-forest classification and all positive closures.')

if __name__=='__main__':
 if 'complete' not in sys.argv:atlas()
 if 'atlas' not in sys.argv:complete()
