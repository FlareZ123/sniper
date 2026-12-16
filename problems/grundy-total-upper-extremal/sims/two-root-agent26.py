"""Independent exact regression for two-root unique-matching characterization.
NetworkX graph atlas; maximum open-neighborhood sequence DP; capped permanents.
"""
from functools import lru_cache
from itertools import combinations
from collections import Counter
import networkx as nx

def elems(M):
 while M:
  x=M&-M;M-=x;yield x.bit_length()-1

def actual(rows):
 n=len(rows)
 @lru_cache(None)
 def f(W):
  if not W:return 0,1
  best,count=-1,0
  for R in rows:
   if R&W:
    x,c=f(W&~R);x+=1
    if x>best:best,count=x,c
    elif x==best:count+=c
  return best,count
 return f((1<<n)-1)

def unique_pm(rows,R):
 """Independent permanent capped at two, with matching witness if unique."""
 if len(rows)!=R.bit_count():return None
 @lru_cache(None)
 def p(i,S):
  if not S:return 1,()
  c=0;w=()
  for j in elems(rows[i]&S):
   x,t=p(i+1,S^(1<<j))
   if x:c+=x;w=(j,)+t
   if c>=2:return 2,()
  return c,w
 c,w=p(0,R)
 return w if c==1 else None

def orders(rows,matching):
 """Number of legal matched-row orders: directed edge i->j if R_i meets mate j."""
 masks=[sum(1<<j for j,b in enumerate(matching)if i!=j and row>>b&1)for i,row in enumerate(rows)]
 @lru_cache(None)
 def f(M):
  if not M:return 1
  return sum(f(M^(1<<i))for i in elems(M)if not masks[i]&M)
 return f((1<<len(rows))-1)

def root_pairs(rows):
 n=len(rows);allV=(1<<n)-1;d=min(R.bit_count()for R in rows);k=n-d
 P=[a for a in range(n)if rows[a].bit_count()==d]
 good={};count=0
 for a in P:
  U=allV^rows[a]
  for b in P:
   if not U>>b&1:continue
   W=allV^rows[b];L=[rows[i]for i in elems(W^(1<<a))];R=U^(1<<b)
   w=unique_pm(L,R)
   if w is not None:
    good[a,b]=orders(L,w)
    assert good[a,b]>0
    count+=d*good[a,b]
 assert all((b,a)in good for a,b in good)
 return good,count,k

def root_formula(rows):
 """All-graph formula: brute-force unique-perfect-matching submatrices."""
 n=len(rows);allV=(1<<n)-1;best=0
 for a in range(n):
  U=allV^rows[a]
  for b in elems(U):
   W=allV^rows[b];L=[rows[i]for i in elems(W^(1<<a))];R=list(elems(U^(1<<b)))
   cap=min(len(L),len(R))
   for s in range(cap,best,-1):
    found=False
    for cols in combinations(R,s):
     C=sum(1<<j for j in cols)
     for sub in combinations(L,s):
      if unique_pm(sub,C)is not None:
       best=s;found=True;break
     if found:break
    if found:break
 return best+2

def sharp(k):
 # H is bipartite with vertices a,b,A_1..A_t,B_1..B_t and edges
 # ab, aA_i, bB_i, A_jB_i iff j>=i. Delta(H)=k-1, all triangle-free.
 t=k-2;n=2*k-2;H=nx.Graph();H.add_nodes_from(range(n));H.add_edge(0,1)
 for i in range(t):
  H.add_edge(0,2+i);H.add_edge(1,2+t+i)
  for j in range(i,t):H.add_edge(2+j,2+t+i)
 return nx.complement(H)

def rows_of(G):return [sum(1<<y for y in G[x])for x in range(len(G))]
if __name__=='__main__':
 cnt=Counter();hist=Counter();root_hist=Counter()
 for G in nx.graph_atlas_g():
  if not len(G)or min(dict(G.degree()).values())==0:continue
  rows=rows_of(G);g,m=actual(rows);P,count,k=root_pairs(rows);cnt['graphs']+=1
  assert g==root_formula(rows),(G.edges(),g,root_formula(rows));cnt['general_formula']+=1
  assert bool(P)==(g==k+1),(G.edges(),g,k,P)
  if P:
   cnt['equality']+=1;hist[k]+=1;assert m==count,(G.edges(),g,m,count,P)
   cnt['count_formula']+=1
   if any(a==b for a,b in P):cnt['diagonal']+=1;assert k%2
   if k%2==0:assert all(a!=b for a,b in P)
   for a,b in P:root_hist[k]+=1
 print('ATLAS',dict(cnt),'equality by k',dict(sorted(hist.items())),'ordered root pairs by k',dict(sorted(root_hist.items())),flush=True)
 for k in range(4,20):
  G=sharp(k);rows=rows_of(G);P,count,kk=root_pairs(rows);assert k==kk and P and all(a!=b for a,b in P)
  allV=(1<<len(G))-1
  assert all(((allV^rows[a])|(allV^rows[b])).bit_count()==2*k-2 for a,b in P)
 print('SHARP k=4..19 PASS',flush=True)
