#!/usr/bin/env python3
"""Enumerate all simple sphere triangulations via inverse contractible-edge moves.
No reliance on WL hash uniqueness: exact isomorphism in every hash bucket.
"""
import networkx as nx
from itertools import combinations
from collections import defaultdict, Counter
from time import monotonic

def mask_adjacency(G):
 return [sum(1<<j for j in G[i]) for i in range(len(G))]

def reach(a,live,start):
 seen=front=start
 while front:
  new=0
  while front:
   bit=front&-front;front^=bit;new|=a[bit.bit_length()-1]
  front=new&live&~seen;seen|=front
 return seen

def bad_split(a,k):
 n=len(a);allmask=(1<<n)-1;half=(n-k+1)//2
 for s in combinations(range(n),k):
  live=allmask^sum(1<<i for i in s)
  while live:
   c=reach(a,live,live&-live)
   if c.bit_count()>half:break
   live^=c
  else:return False,s
 return True,None

def radius(a):
 n=len(a);allmask=(1<<n)-1
 r=n
 for i in range(n):
  seen=front=1<<i;d=0
  while seen!=allmask and d<r:
   new=0
   while front:
    bit=front&-front;front^=bit;new|=a[bit.bit_length()-1]
   front=new&~seen;seen|=front;d+=1
   if not front and seen!=allmask:raise ValueError('disconnected')
  if seen==allmask:r=min(r,d)
 return r

def split_graphs(G):
 n=len(G);planar,emb=nx.check_planarity(G)
 assert planar and G.number_of_edges()==3*n-6
 for v in range(n):
  nei=list(emb.neighbors_cw_order(v));d=len(nei)
  for i,j in combinations(range(d),2):
   # Two shared endpoints, transfer strictly interior neighbors from v to new w.
   H=G.copy();H.add_node(n);H.add_edge(v,n)
   for p in (nei[i],nei[j]):H.add_edge(p,n)
   for p in nei[i+1:j]:H.remove_edge(v,p);H.add_edge(n,p)
   assert H.number_of_edges()==3*(n+1)-6
   yield H

def next_order(gs):
 buckets=defaultdict(list);count=0
 for G in gs:
  for H in split_graphs(G):
   h=nx.weisfeiler_lehman_graph_hash(H,iterations=3)
   if not any(nx.is_isomorphic(H,J) for J in buckets[h]):
    buckets[h].append(H);count+=1
 return [H for b in buckets.values() for H in b]

WITNESS_MASKS=[2334,2085,107,213,393,3654,684,1880,3217,1248,2976,1315]
EXPECTED={4:1,5:1,6:2,7:5,8:14,9:50,10:233,11:1249,12:7595}

def witness_graph():
 G=nx.Graph();G.add_nodes_from(range(12))
 G.add_edges_from((i,j) for i in range(12) for j in range(i+1,12) if WITNESS_MASKS[i]>>j&1)
 assert mask_adjacency(G)==WITNESS_MASKS
 assert nx.check_planarity(G)[0] and G.number_of_edges()==30
 assert radius(WITNESS_MASKS)==2
 assert all(bad_split(WITNESS_MASKS,k)[0] for k in range(6))
 assert not bad_split(WITNESS_MASKS,6)[0]
 for u,v in G.edges():
  H=G.copy();H.remove_edge(u,v)
  assert nx.is_connected(H)
  assert not bad_split(mask_adjacency(H),5)[0]
 print('literal witness: n=12, m=30, radius=2, s=6; all 30 one-edge deletions admit size-5 cuts',flush=True)
 return G

def main(max_order):
 W=witness_graph()
 gs=[nx.complete_graph(4)]
 for n in range(4,max_order+1):
  start=monotonic();bad=[];hist=Counter()
  for G in gs:
   a=mask_adjacency(G);r=radius(a);k=min(n,r+3)
   reject,sep=bad_split(a,k)
   hist[r,reject]+=1
   if reject:bad.append(G)
  assert len(gs)==EXPECTED[n]
  print('order',n,'triangulations',len(gs),'radius, counterexample histogram',dict(sorted(hist.items())), 'time',round(monotonic()-start,2),flush=True)
  if n<12:assert not bad
  else:
   assert len(bad)==1 and nx.is_isomorphic(bad[0],W)
   print('UNIQUE order-12 triangulation counterexample; isomorphic to literal Lean witness',flush=True)
   return
  if n<max_order:gs=next_order(gs)
if __name__=='__main__':
 import sys
 k=int(sys.argv[1]) if len(sys.argv)>1 else 12
 assert 4<=k<=12
 main(k)
