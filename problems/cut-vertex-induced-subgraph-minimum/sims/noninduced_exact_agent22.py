"""Exact diagnostics for connected (not necessarily induced) subgraphs."""
import itertools,random,math
import networkx as nx
from chain_cactus_agent22 import random_cactus

def T(n):return n*(n+1)//2
def u(a):return 2**a-1 if a<=4 else T(a)+a+1
def D(a):return a if a<=4 else T(a)
def theta(a):return 2**(a-1)-1 if a<=4 else a
def F(c,r,a):
 b=r-a; A=1+u(a);B=1+u(b)
 return T(c-2)+(c-1)*(A+B)+A*B+D(a)+D(b)
def rooted(k,r):return T(k)+k*u(r)+D(r), k+u(r)
def decorate(G,v,j,b):
 z=list(range(j,j+b));G.add_nodes_from(z)
 if b<=4:G.add_edges_from((v,i) for i in z)
 else:G.add_edges_from(zip([v]+z,z+[v]))
def canonical(n,c,a):
 G=nx.path_graph(c);decorate(G,0,c,a);decorate(G,c-1,c+a,n-c-a);return G
def rootedcanonical(k,r):
 G=nx.path_graph(k);decorate(G,k-1,k,r);return G
def counts(G):
 n=len(G);N=1<<n;A=[sum(1<<j for j in G[i]) for i in range(n)];e=[0]*N;f=[0]*N;roots=[0]*n
 for s in range(1,N):
  v=s&-s;t=s^v;e[s]=e[t]+(A[v.bit_length()-1]&t).bit_count();z=2**e[s];r=t
  while r:
   z-=f[s^r]*2**e[r];r=(r-1)&t
  f[s]=z
  for i in range(n):
   if s>>i&1:roots[i]+=z
 return sum(f),roots
def atlas():
 ng=nr=ne=0
 for G in nx.graph_atlas_g():
  n=len(G)
  if n<2 or not nx.is_connected(G):continue
  ng+=1; C=set(nx.articulation_points(G));c=len(C);r=n-c; N,R=counts(G)
  if c:
   vals=[(F(c,r,a),a) for a in range(1,r//2+1)];opt=min(x[0] for x in vals);assert N>=opt,(G.edges,c,r,N,opt)
   if N==opt:
    ne+=1;assert any(nx.is_isomorphic(G,canonical(n,c,a)) for z,a in vals if z==opt)
  else:assert N>=n*n+1 if n>=3 else N==3
  for v in G:
   k=1+len(C-{v});q=n-k;ns,rs=rooted(k,q);lam=theta(q)
   assert R[v]>=rs and N+lam*R[v]>=ns+lam*rs,(G.edges,v,k,q,N,R[v],ns,rs,lam)
   if N+(lam+1)*R[v]==ns+(lam+1)*rs:
    H=rootedcanonical(k,q);nx.set_node_attributes(G,{i:i==v for i in G},'r');nx.set_node_attributes(H,{i:i==0 for i in H},'r');assert nx.is_isomorphic(G,H,node_match=lambda a,b:a['r']==b['r'])
   nr+=1
 print('atlas graphs',ng,'roots',nr,'global equality',ne,flush=True)
def count_root(blocks,n,v):
 inc=[[] for _ in range(n)]
 for i,B in enumerate(blocks):
  for w in B:inc[w].append(i)
 def vert(w,parent):
  R=1;O=0
  for i in inc[w]:
   if i!=parent:a,b=block(i,w);R*=a;O+=b
  return R,O
 def block(i,w):
  B=blocks[i];k=len(B);pos=B.index(w);B=B[pos:]+B[:pos];W=[1];O=0
  for z in B[1:]:a,b=vert(z,i);W.append(a);O+=b
  if k==2:return 1+W[1],O+W[1]
  R=math.prod(W)*(k+1);N=R
  for j in range(k):
   z=1
   for l in range(1,k):
    z*=W[(j+l-1)%k];N+=z
    if j==0 or j+l>k:R+=z
  return R,O+N-R
 R,O=vert(v,-1);C={w for w in range(n) if len(inc[w])>1};return R+O,R,1+len(C-{v}),len(C)
def randomroots(num=100000):
 rng=random.Random(2220261202);cnt=0
 for _ in range(num):
  n=rng.randrange(3,101);B=random_cactus(n,rng);v=rng.randrange(n);N,R,k,c=count_root(B,n,v);r=n-k;ns,rs=rooted(k,r);lam=theta(r)
  assert R>=rs and N+lam*R>=ns+lam*rs,(n,B,v,k,r,N,R,ns,rs)
  if c:assert N>=min(F(c,n-c,a) for a in range(1,(n-c)//2+1));cnt+=1
 print('rooted cacti',num,'global comparisons',cnt,flush=True)
def lower(s,a,x):
 t=len(a);m=s+t;r=s+sum(a);c=t+sum(x);d=[u(ai)+xi for ai,xi in zip(a,x)];es=[1]+[0]*t
 for z in d:
  for j in range(t,0,-1):es[j]+=es[j-1]*z
 L=1+2*T(m-1)+m
 for j in range(1,t+1):
  q,e=divmod(m-j,j);L+=(1+(j-e)*T(q)+e*T(q+1)+m)*es[j]
 L+=sum(T(xi)+xi*u(ai)+D(ai) for ai,xi in zip(a,x));return L,F(c,r,1)
def central():
 rng=random.Random(222);cnt=0;mn=None
 for _ in range(200000):
  t=rng.randrange(3,10);s=rng.randrange(0,100);a=[rng.randrange(1,20) for _ in range(t)];r=s+sum(a)
  if any(u(ai)>=theta(r-ai) for ai in a):continue
  x=[rng.randrange(theta(r-ai)-u(ai)) for ai in a];L,H=lower(s,a,x);assert L>H,(s,a,x,L,H);cnt+=1;mn=L-H if mn is None else min(mn,L-H)
 print('random central',cnt,'min gap',mn,flush=True);cnt=0;mn=None
 for t in range(3,6):
  for s in range(12):
   for a0 in itertools.combinations(range(1,10+t),t):
    a=[a0[j]-j for j in range(t)];r=s+sum(a)
    if any(u(ai)>=theta(r-ai) for ai in a):continue
    for x in itertools.product(*[(0,max(0,theta(r-ai)-u(ai)-1)) for ai in a]):
     L,H=lower(s,a,x);assert L>H,(s,a,x,L,H);cnt+=1;mn=L-H if mn is None else min(mn,L-H)
 print('small central box vertices',cnt,'min gap',mn,flush=True)
def first_double_cycle():
 for n in range(3,1000):
  for c in range(1,n-1):
   r=n-c;vals=[(F(c,r,a),a) for a in range(1,r//2+1)];M=min(z for z,a in vals);best=[a for z,a in vals if z==M]
   if min(best)>=5:print('first all-two-cycle minima',n,c,r,M,best,flush=True);return
if __name__=='__main__':
 atlas();randomroots();central();first_double_cycle()
