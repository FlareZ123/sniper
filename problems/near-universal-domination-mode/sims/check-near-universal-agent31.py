from math import comb
import networkx as nx

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def counts(g):
 n=len(g); neigh=[sum(1<<u for u in g[v]) | 1<<v for v in range(n)]
 d=[0]*(n+1)
 for mask in range(1<<n):
  if all(mask&b for b in neigh):d[mask.bit_count()]+=1
 return d
def central(d):
 n=len(d)-1;r=(n+1)//2
 return all(d[i]<=d[i+1] for i in range(r)) and all(d[i]>=d[i+1] for i in range(r,n))
def threshold(n,k):
 if n%2==0:return n//2 if k==2 else n-1
 return n//2 if k in (2,3) else n-2
def regular(N,d):
 assert N%2==0 and 0<=d<N
 H=nx.empty_graph(N)
 for i in range(N):
  for x in range(1,d//2+1):H.add_edge(i,(i+x)%N)
  if d%2:H.add_edge(i,(i+N//2)%N)
 assert all(H.degree(i)==d for i in H)
 return H
def bad_example(n,k):
 r=n//2
 if k==2 and n%2==0 or k==3 and n%2==1:
  a=k-1;m=r-1
  assert n==a+m+r
  G=nx.complete_graph(range(a,a+m));G.add_nodes_from(range(n));G.add_edges_from((i,j) for i in range(a,a+m) for j in range(a+m,n));return G
 if n%2==0 and k>=3:
  N=n-2;H=regular(N,k-3)
  u,v=next((i,j) for i in range(N) for j in range(i+1,N) if not H.has_edge(i,j))
  H.add_edge(u,v);G=nx.complement(H);G.add_nodes_from([N,N+1]);G.add_edges_from([(u,N),(v,N+1)]);return G
 if n%2 and k>=4:
  G=nx.complement(regular(n-3,k-4));G.add_nodes_from(range(n-3,n));return G
def exact_bad_coeff(n,k,j):
 r=n//2
 if k==2 and n%2==0 or k==3 and n%2==1:
  a=k-1;return C(n-a,j-a)-C(r,j-a)+(j-a==r)
 if n%2==0 and k>=3:return 4*C(n-4,j-2)+4*C(n-4,j-3)+C(n-4,j-4)
 if n%2 and k>=4:return C(n-3,j-3)
def check():
 c=0
 for G in nx.graph_atlas_g():
  n=len(G)
  if n<4:continue
  d=counts(G)
  for k in range(2,n//2+1):
   m=sum(G.degree(v)==n-k for v in G)
   if m>=threshold(n,k):assert central(d),(n,k,m,d)
   c+=1
 print('atlas (graph,k) tests',c)
 c=0
 for n in range(4,17):
  for k in range(2,n//2+1):
   G=bad_example(n,k)
   if G is None:continue
   d=counts(G);j=(n+1)//2
   assert sum(G.degree(v)==n-k for v in G)==threshold(n,k)-1
   assert d[j]==exact_bad_coeff(n,k,j) and d[j+1]==exact_bad_coeff(n,k,j+1)
   assert d[j+1]>d[j];c+=1
 print('small extremal examples',c)
 c=0
 for G in nx.graph_atlas_g():
  n=len(G)
  if n<4:continue
  N=[sum(1<<u for u in G[v])|1<<v for v in range(n)]
  for k in range(2,n//2+1):
   A=sum(1<<v for v in range(n) if G.degree(v)==n-k);s=n-A.bit_count()
   for T in range(1<<n):
    if T.bit_count()<=k or not (T&A) or not all(T&b for b in N):continue
    e=len({(T&b).bit_length()-1 for b in N if (T&b).bit_count()==1})
    assert e<=s and e<=k
    if T.bit_count()>s or (T&A).bit_count()>k:assert e<=k-1
    c+=1
 print('essential count checks',c)
 t=9;q=255;m=1;s=q*t;N=s+m;r=N//2
 assert N%2==0
 assert t*(q*C(s-t,r)-q*(q-1)*C(s-2*t,r))>C(N,r)
 print('exact odd-order lower witness',(N+1,m,q,t))
if __name__=='__main__':check()
