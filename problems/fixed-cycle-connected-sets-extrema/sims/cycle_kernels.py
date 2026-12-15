import networkx as nx, itertools, collections, sys

def edges(M):
 return [(u,v) for u in range(len(M)) for v in range(u+1,len(M)) if M[u][v]]

def cyc(M,cap=30):
 n=len(M); total=sum(x*(x-1)//2 for row in M for x in row)//2
 if total>cap:return total
 adj=[[v for v in range(n) if M[u][v]] for u in range(n)]
 for s in range(n):
  def dfs(u,vis,first,w):
   nonlocal total
   for v in adj[u]:
    if v==s:
     if vis.bit_count()>=3 and first<u: total+=w*M[u][s]
    elif v>s and not(vis>>v&1):
     dfs(v,vis|1<<v,first,w*M[u][v])
    if total>cap:return
  for v in adj[s]:
   if v>s: dfs(v,(1<<s)|(1<<v),v,M[s][v])
   if total>cap:return total
 return total

def operations(M):
 n=len(M); E=edges(M)
 def build(subs,a,b):
  n2=n+sum(z for e,z in subs)
  A=[list(row)+[0]*(n2-n) for row in M]+[[0]*n2 for i in range(n2-n)]
  x=n
  for (u,v),z in subs:
   A[u][v]-=1;A[v][u]-=1
   for y in range(x,x+z):
    A[u][y]+=1;A[y][u]+=1;u=y
   A[u][v]+=1;A[v][u]+=1;x+=z
  A[a][b]+=1;A[b][a]+=1
  return tuple(map(tuple,A))
 for u,v in itertools.combinations(range(n),2): yield build([],u,v)
 for e in E:
  for v in range(n): yield build([(e,1)],n,v)
 for e,f in itertools.combinations_with_replacement(E,2):
  if e==f:
   yield build([(e,2)],n,n+1)
   if M[e[0]][e[1]]>=2:yield build([(e,1),(e,1)],n,n+1)
  else:yield build([(e,1),(f,1)],n,n+1)

def graph(M):
 G=nx.Graph();G.add_nodes_from(range(len(M)))
 for u,v in edges(M):G.add_edge(u,v,w=str(M[u][v]))
 return G

def main():
 cap=30;ks=[(((0,3),(3,0)),3)];allk={2:ks}
 for b in range(3,8):
  buckets=collections.defaultdict(list);new=[];seen=set();raw=0;ok=0
  for M,c in ks:
   for A in operations(M):
    raw+=1
    if A in seen:continue
    seen.add(A);c=cyc(A,cap)
    if c>cap:continue
    ok+=1;G=graph(A);h=nx.weisfeiler_lehman_graph_hash(G,edge_attr='w')
    if any(nx.is_isomorphic(G,H,edge_match=lambda a,b:a['w']==b['w']) for H in buckets[h]):continue
    buckets[h].append(G);new.append((A,c))
  ks=new;allk[b]=ks
  print(b,'raw',raw,'ok',ok,'isotypes',len(ks),'hist',dict(sorted(collections.Counter(c for M,c in ks).items())),flush=True)
 assert [len(allk[r]) for r in range(2,8)] == [1,4,17,118,645,644]
 kept=0
 with open(sys.argv[1] if len(sys.argv)>1 else 'kernels.txt','w') as f:
  for r,ks in allk.items():
   for M,c in ks:
    b=len(M);E=[(u,v) for u,v in edges(M) for _ in range(M[u][v])];e=len(E)
    assert e==b+r-1 and c>=r*(r+1)//2
    if c+2>=12 and c+2-b>e+2:continue
    print(r,c,b,e,file=f);print(*(x for uv in E for x in uv),file=f);kept+=1
 assert kept==89
 print('retained',kept)
if __name__=='__main__':main()
