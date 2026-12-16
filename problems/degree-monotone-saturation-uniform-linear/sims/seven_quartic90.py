"""Exact necessary closed quartic anomaly component census (degree four, no P7).
WL is only an invariant bucket; actual deduplication is exact isomorphism.
"""
from collections import defaultdict, Counter
from itertools import combinations
import networkx as nx
from seven_cubic90 import longest

def p7(g):
 A=[tuple(g[i]) for i in range(len(g))]
 def dfs(v,m,k):
  if k==7:return True
  return any(not m>>w&1 and dfs(w,m|1<<w,k+1) for w in A[v])
 return any(dfs(i,1<<i,1) for i in range(len(A)))

def gen4():
 gs=[nx.empty_graph(1)]
 for h in range(1,27):
  yield gs
  if h==26:break
  bs=defaultdict(list)
  for g in gs:
   v=[i for i in range(h) if g.degree(i)<4]
   for k in range(1,min(4,len(v))+1):
    for N in combinations(v,k):
     q=g.copy();q.add_node(h);q.add_edges_from((h,i) for i in N)
     if p7(q):continue
     z=nx.weisfeiler_lehman_graph_hash(q,iterations=4)
     if not any(nx.is_isomorphic(q,p) for p in bs[z]):bs[z].append(q)
  gs=[g for b in bs.values() for g in b]

def main():
 allcount=[];hhcount=[];strongcount=[];worst=0
 for h,gs in enumerate(gen4(),1):
  count=Counter()
  for g in gs:
   T=longest(g);Z=[longest(g,i) for i in range(h)]
   # q_i overestimates possible prefix before the first anomaly i.
   q=[6-max(T[i]) if g.degree(i)<4 else 0 for i in range(h)]
   if any(max(q[i]+Z[v][i][u] for i in range(h) if i!=v)<6 and max(q[i]+Z[u][i][v] for i in range(h) if i!=u)<6 for u,v in combinations(range(h),2) if not g.has_edge(u,v)):continue
   count['hh']+=1
   active=sum(4-g.degree(i) for i in range(h) if 3<=max(T[i])<=5)
   liability=12*active-14*g.number_of_edges()
   worst=max(worst,liability)
   strong=all(max(q[i]+T[i][j] for i in range(h))>=6 for j in range(h))
   if strong:
    count['strong']+=1
    assert h<=4 and g.number_of_edges()==h*(h-1)//2
   print('HH PASS',h,g.number_of_edges(),active,liability,strong,sorted(g.edges()),flush=True)
  allcount.append(len(gs));hhcount.append(count['hh']);strongcount.append(count['strong']);print('ORDER',h,len(gs),dict(count),flush=True)
 print('ALL',allcount,'HH',hhcount,'STRONG',strongcount,'worst',worst,flush=True)
 assert worst==88
 assert sum(strongcount)==4
if __name__=='__main__':main()
