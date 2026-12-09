#!/usr/bin/env python3
"""All-order minimum certificates for d=11..14, with path-support and pair bounds."""
import itertools as it
import networkx as nx
from fixed_cycle_nine_agent46 import count,edge_slopes,blocks,mark_reps,enumerate_templates
from fixed_cycle_ten_agent46 import reduced_kernels,marked_kernels,expand,subdiv
from collections import defaultdict

def comps(n,k):
 if k==1:
  yield (n,);return
 for a in range(n+1):
  for x in comps(n-a,k-1):yield (a,)+x

def all_expansions(gs,n):
 seen=defaultdict(list)
 for K in gs:
  g,es=expand(K)
  if len(g)>n:continue
  for lens in comps(n-len(g),len(es)):
   h=g.copy()
   for e,L in zip(es,lens):
    a,b=e
    for _ in range(L):
     w=len(h);h.add_edges_from(((a,w),(w,b)));h.remove_edge(a,b);a=w
   key=nx.weisfeiler_lehman_graph_hash(h)
   if any(nx.is_isomorphic(h,z) for z in seen[key]):continue
   seen[key].append(h);yield h

P={1:(2,1,2),3:(3,3,3),6:(4,7,3),7:(3,4,2),10:(5,14,4),11:(5,15,4),12:(4,8,4),13:(4,10,4),14:(5,21,6)}
def parts(d,lo=1):
 if not d:yield ()
 for x in P:
  if lo<=x<=d:
   for xs in parts(d-x,x):yield (x,)+xs

def multiset_permutations(xs):
 from collections import Counter
 counts=Counter(xs);seq=[];N=len(xs)
 def visit():
  if len(seq)==N:yield tuple(seq);return
  for x in sorted(counts):
   if counts[x]:
    counts[x]-=1;seq.append(x);yield from visit();seq.pop();counts[x]+=1
 yield from visit()

def bounds(g,vals):
 t,b=zip(*vals);w=[x+y for x,y in vals];q=len(t)
 paths=dict(nx.all_pairs_shortest_path(g))
 def prod(path):
  z=1
  for j in path:z*=t[j]
  return z
 E=sum(b)+sum(w[i]*w[j]*prod(paths[i][j][1:-1])-t[i]*t[j] for i,j in it.combinations(range(q),2))
 slopes=[]
 for u in g:
  slopes.append((('v',u),sum(w[i]*prod(paths[u][i][:-1])-t[i] for i in g)))
 for u,v in g.edges:
  slopes.append((('e',u,v),sum(w[i]*prod((paths[u][i] if len(paths[u][i])<len(paths[v][i]) else paths[v][i])[:-1])-t[i] for i in g)))
 return E,min(a for _,a in slopes),slopes

# Small exact rooted-block lower profiles; high orders follow from b>=choose(t,2).
def profiles():
 for d in range(10,14):
  t0,b0,delta=P[d];gs=reduced_kernels(d,4);n=t0+1
  assert min(len(expand(g)[0]) for g in gs)==n
  while n==t0+1 or (n-1)*(n-2)//2<b0+delta*(n-1-t0):
   Bs=[min(count(g)[1])-n for g in all_expansions(gs,n)]
   print('PROFILE',d,n,len(Bs),min(Bs),b0+delta*(n-1-t0),flush=True)
   assert min(Bs)>=b0+delta*(n-1-t0)
   n+=1
  assert n-1>=delta
  print('PROFILE quadratic onset',d,n)

def pair_data(vals):
 n=1+sum(t for t,b in vals);s=sum(b for t,b in vals)
 c=-sum(t*b for t,b in vals)+sum(b*b2 for (t,b),(t2,b2) in it.combinations(vals,2))
 return n,s,c

def check_pair(vals,s,c):
 n,a,b=pair_data(vals);assert a>=s and a*n+b>s*n+c

def partitions_certificate():
 for d,s,c,survivors in [(12,8,-27,{(12,)}),(13,9,-21,{(1,12),(13,)}),(14,8,-6,{(1,13),(7,7),(14,)})]:
  gaps=[]
  for p in parts(d):
   if p in survivors:continue
   vals=[P[x][:2] for x in p];n,a,b=pair_data(vals)
   assert a>=s and a*n+b>s*n+c,(d,p,n,a,b)
   gaps.append(a*n+b-s*n-c)
  print('PAIR exclusions',d,len(gaps),'min gap',min(gaps))
 for vals,s,c in [([(5,12),(2,1)],9,-21), ([(4,8),(3,3)],9,-21), ([(5,14),(2,1)],8,-6), ([(4,10),(3,3)],8,-6), ([(4,6),(3,4)],8,-6)]:
  check_pair(vals,s,c)
 print('PASS enlarged-block pair exclusions')
 for p in parts(11):
  if len(p)<2:continue
  q=len(p);min_gap=10**100;min_slope=10**100;cnt=0
  for g in nx.nonisomorphic_trees(q):
   for labels in multiset_permutations(p):
    vals=[P[x][:2] for x in labels]
    E,L,_=bounds(g,vals);n=1+sum(t for t,b in vals)
    s=15 if p==(1,10) else 14;c=-64 if p==(1,10) else -14
    deltas=[P[x][2] for x in labels]
    growth=[delta*(1+sum(t+b for j,(t,b) in enumerate(vals) if j!=i))+sum(b for j,(t,b) in enumerate(vals) if j!=i)-s for i,delta in enumerate(deltas)]
    assert min(growth)>=0
    gap=E-s*n-c;cnt+=1;min_gap=min(min_gap,gap);min_slope=min(min_slope,L)
    assert L>=s,(p,L)
    if p==(1,3,7):assert gap+min(growth)>0,(p,gap,growth)
    else:assert gap>0,(p,gap)
  print('PATH exclusions',p,cnt,'min gap',min_gap,'min slope',min_slope)

def pair_templates(A,B):
 for u,v,join in it.product(A,B,(0,1)):
  m=len(A);n=len(A)+len(B)
  for leaf in [None]+[w for w in range(n) if w not in (u,m+v)]:
   g=nx.disjoint_union(A,B)
   if leaf is not None:g.add_edge(leaf,n)
   if join:g.add_edge(u,m+v)
   else:g=nx.contracted_nodes(g,u,m+v,self_loops=False)
   yield nx.convert_node_labels_to_integers(g,ordering='sorted')

def row(g,edges=None):
 n=len(g);N,_=count(g);p=N-n*(n+1)//2
 if edges is None:
  Ls=edge_slopes(g)
 else:
  Ls=[(e,count(subdiv(g,e))[0]-N-(n+1)) for e in edges]
 return (n,p,g,Ls)

def g6(g):return nx.to_graph6_bytes(g,header=False).decode().strip()

def line_envelope(rows,s,c,label):
 unique=[];marked=[];raw=0;min_gap=10**100;min_slope=10**100
 for n,p,g,slopes in rows:
  gap=p-s*n-c;assert gap>=0,(label,n,p,g6(g))
  min_gap=min(min_gap,gap)
  assert all(a>=s for _,a in slopes),(label,n,p,slopes,g6(g))
  min_slope=min(min_slope,min((a for _,a in slopes),default=10**100))
  if gap==0:
   raw+=1
   if not any(nx.is_isomorphic(g,h) for h in unique):unique.append(g)
   for e,a in slopes:
    if a!=s:continue
    h=g.copy();nx.set_edge_attributes(h,False,'mark');h.edges[e]['mark']=True
    if not any(nx.is_isomorphic(h,z,edge_match=lambda a,b:a['mark']==b['mark']) for z,_ in marked):marked.append((h,e))
 print('ENVELOPE',label,len(rows),'min gap',min_gap,'min slope',min_slope,'raw equalities',raw)
 for g in sorted(unique,key=lambda g:(len(g),g6(g))):print('BASE',len(g),g6(g))
 for g,e in sorted(marked,key=lambda z:(len(z[0]),g6(z[0]))):print('EXTEND',len(g),g6(g),e)
 return unique,marked

def main():
 profiles();partitions_certificate()
 K=nx.complete_graph(4);T=nx.complete_graph(3);D=K.copy();D.remove_edge(0,1)
 H12=nx.from_graph6_bytes(b'D~K');H13=nx.from_graph6_bytes(b'D]{')
 blocks['D']=D;mark_reps.cache_clear()
 rows=[row(g) for *_,g in enumerate_templates('KDT')]
 line_envelope(rows,14,-14,'d11 KDT')
 line_envelope([row(g) for g in pair_templates(H12,T)],9,-21,'d13 H12-T')
 line_envelope([row(g) for g in pair_templates(K,K)],8,-6,'d14 K-K')
 rows=[row(g) for g in pair_templates(H13,T)]
 wins=[]
 for n,p,g,Ls in rows:
  if n==7:
   assert p>=49
   if p==49 and not any(nx.is_isomorphic(g,h) for h in wins):wins.append(g)
  else:assert p>8*n-6
  for e,a in Ls:
   assert a>8
   m=max(8,n);assert p+a*(m-n)>8*m-6
 print('d14 H13-T',len(rows),'n=7 unique types',[(len(g),g6(g)) for g in wins]);assert len(wins)==1
 for d,s,c in [(11,15,-64),(12,8,-27),(13,10,-36)]:
  gs=reduced_kernels(d,4);rows=[]
  for k in marked_kernels(gs):
   g,es=expand(k);rows.append(row(g,es))
  line_envelope(rows,s,c,'d%d single'%d)
 gs=reduced_kernels(14,4);rows=[];wins=[]
 for k in marked_kernels(gs):
  g,es=expand(k);n,p,g,Ls=row(g,es);rows.append((n,p,g,Ls))
  L=min(a for _,a in Ls);assert L>8
  if n==6:
   assert p>=30
   if p==30:wins.append(g)
  if n<=7:assert p+L*(7-n)>49
  m=max(8,n);assert p+L*(m-n)>8*m-6
 print('d14 single kernels',len(rows),'unique n=6',[(len(g),g6(g)) for g in wins]);assert len(wins)==1
 print('PASS d11..14 all-order certificates')
if __name__=='__main__':main()
