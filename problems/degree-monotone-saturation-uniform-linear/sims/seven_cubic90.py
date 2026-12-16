"""Enumerate all cubic-only high graphs using A130's connected no-P7 census.
No external graph dataset. High-high insertions exact before low matching.
"""
from collections import defaultdict, Counter
from itertools import combinations, product
import networkx as nx
from six_finite_core_agent90 import lowmatch

COUNTS=(1,1,2,6,10,29,14,12,7,8,4,3,1,1)
def longest(g,forbid=-1):
 h=len(g); A=[tuple(g[i]) for i in range(h)]; T=[[0]*h for _ in range(h)]
 def dfs(s,v,mask,k):
  T[s][v]=max(T[s][v],k)
  for w in A[v]:
   if w!=forbid and not(mask>>w&1):dfs(s,w,mask|1<<w,k+1)
 for i in range(h):
  if i!=forbid:dfs(i,i,1<<i,1)
 return T

def gen():
 gs=[nx.empty_graph(1)]
 for h in range(1,15):
  assert len(gs)==COUNTS[h-1]; yield gs
  if h==14:break
  bs=defaultdict(list)
  for g in gs:
   v=[i for i in range(h) if g.degree(i)<3]
   for k in range(1,min(3,len(v))+1):
    for N in combinations(v,k):
     q=g.copy();q.add_node(h);q.add_edges_from((h,i) for i in N)
     if max(map(max,longest(q)))>=7:continue
     z=nx.weisfeiler_lehman_graph_hash(q,iterations=4)
     if not any(nx.is_isomorphic(q,p) for p in bs[z]):bs[z].append(q)
  gs=[g for b in bs.values() for g in b]

def paired_match(ports):
 if not ports:yield ();return
 x,*R=ports
 for j,y in enumerate(R):
  for p in paired_match(R[:j]+R[j+1:]):yield ((x,y),)+p

def has7(n,E):
 A=[[] for _ in range(n)]
 for u,v in E:A[u].append(v);A[v].append(u)
 d=list(map(len,A))
 def dfs(v,seen,k):
  if k==7:return True
  return any(d[w]>=d[v] and not seen>>w&1 and dfs(w,seen|1<<w,k+1) for w in A[v])
 return any(dfs(v,1<<v,1) for v in range(n))

def sat(n,E):
 if has7(n,E):return False
 return all(has7(n,E|{(u,v)}) for u,v in combinations(range(n),2) if (u,v) not in E)

def main():
 total=Counter()
 for h,gs in enumerate(gen(),1):
  count=Counter()
  for g in gs:
   T=longest(g);Z=[longest(g,i) for i in range(h)];c=[3-g.degree(i) for i in range(h)]
   E={tuple(sorted(e)) for e in g.edges()}
   for b in product(*(range(k+1) for k in c)):
    s=[c[i]-b[i] for i in range(h)]; B=sum(b);S=sum(s);n=h+B+S//2
    if B%2 or S%2 or n<7:continue
    w=[2 if x else int(y>0) for x,y in zip(b,s)]
    if max(w[i]+max(T[i]) for i in range(h))>=7:continue
    count['oldfree']+=1
    if any(max(w[i]+Z[v][i][u] for i in range(h) if i!=v)<6 and max(w[i]+Z[u][i][v] for i in range(h) if i!=u)<6 for u,v in combinations(range(h),2) if (u,v) not in E):continue
    count['HHpass']+=1
    for pp in lowmatch(s):
     F=set(E);q=h
     for u,v in pp:F.update(((u,q),(v,q)));q+=1
     ports=[]
     for i,bi in enumerate(b):
      for _ in range(bi):F.add((i,q));ports.append(q);q+=1
     assert q==n
     for mm in paired_match(ports):
      J=F|set(mm); count['full']+=1
      if sat(n,J):count['sat']+=1;print('SAT',n,len(J),sorted(J),flush=True)
  print(h,len(gs),dict(count),flush=True);total.update(count)
 print('TOTAL',dict(total),flush=True)
if __name__=='__main__':main()
