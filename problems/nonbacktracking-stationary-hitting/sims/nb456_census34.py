"""Isomorphism-complete one-vertex augmentation, with exact block-credit tests."""
from nb456_small34 import *
from math import prod
from pathlib import Path

def aug(parents,q,pmax=6):
 buckets=defaultdict(list)
 for parent in parents:
  old=[parent.degree(i) for i in range(q-1)]
  if max(old)>pmax:continue
  for mask in range(1<<(q-1)):
   m=mask.bit_count()
   if not 2<=m<=pmax:continue
   deg=[old[i]+((mask>>i)&1) for i in range(q-1)]
   if min(deg)<m or max(deg)>pmax:continue
   g=parent.copy();g.add_node(q-1);g.add_edges_from((i,q-1) for i in range(q-1) if mask>>i&1)
   if not nx.is_biconnected(g):continue
   h=weisfeiler_lehman_graph_hash(g,iterations=q,digest_size=16)
   if not any(nx.is_isomorphic(g,old) for old in buckets[h]):buckets[h].append(g)
 return [g for group in buckets.values() for g in group]

def generate8():
 parents=[g for g in nx.graph_atlas_g() if len(g)==7];assert len(parents)==1044
 gs=aug(parents,8)
 path=Path('/tmp/nb456_g8.g6');path.write_bytes(b''.join(nx.to_graph6_bytes(g,header=False) for g in gs))
 print('PASS topology augmentation q8',len(gs),flush=True)

def caps_fast(A):
 q=len(A);n=q-1
 M=[[F(int(A[i].sum()) if i==j else -int(A[i,j])) for j in range(n)]+[F(i==j) for j in range(n)] for i in range(n)]
 for j in range(n):
  p=next(i for i in range(j,n) if M[i][j]);M[j],M[p]=M[p],M[j];v=M[j][j];M[j]=[x/v for x in M[j]]
  for i in range(n):
   if i!=j:
    v=M[i][j]
    if v:M[i]=[x-v*y for x,y in zip(M[i],M[j])]
 G=[r[n:]+[F(0)] for r in M]+[[F(0)]*q]
 V=[]
 for v in range(q):
  port=[]
  for u in range(q):
   if A[u,v]:
    r=G[u][u]+G[v][v]-2*G[u][v];assert 0<r<1
    port.append((4*r/(3+r),10*r/(9+r)))
  rem=F(1);val=F(0)
  for x,y in sorted(port,key=lambda z:z[1],reverse=True):
   w=min(rem,x);val+=w*y;rem-=w
  assert rem==0
  V.append(val)
 return np.array([int((sum(V)-v)*S)+1 for v in V],dtype=np.int64)

def census(path,start=0,end=None):
 gs=nx.read_graph6(path);gs=[gs] if isinstance(gs,nx.Graph) else gs
 end=len(gs) if end is None else min(end,len(gs));assert 0<=start<=end
 total=eq=fallback=filtered=0;mins=None;t=time.time();topologies_filtered=0
 for ix in range(start,end):
  g=gs[ix];q=len(g);A=nx.to_numpy_array(g,nodelist=list(range(q)),dtype=np.int64);p=A.sum(1)
  tc=caps_fast(A)
  ds=[range(max(4,int(x)),7) for x in p]
  mc=np.array([min(CREDIT[x,d] for d in dd) for x,dd in zip(p,ds)],dtype=np.int64)
  md=np.array([max(DEBIT[x,d] for d in dd) for x,dd in zip(p,ds)],dtype=np.int64)
  sl=S*(RHO*(q-1)+mc.sum()-mc-md)-DEN*tc
  count=prod(map(len,ds));total+=count
  if np.all(sl>0):
   filtered+=count;topologies_filtered+=1;v=F(int(sl.min()),DEN*S);mins=v if mins is None else min(mins,v);continue
  it=product(*ds)
  while True:
   dd=np.array(list(islice(it,1024)),dtype=np.int64)
   if not len(dd):break
   a,b,c,f=verify_batch(A,dd,tc);eq+=a;fallback+=b;filtered+=f
   if c is not None:mins=c if mins is None else min(mins,c)
 print('PASS',path,'range',start,end,'graphs',len(gs),'allocations',total,'root_checks',q*total,'topology_filtered',topologies_filtered,'allocations_filtered',filtered,'exact_fallback',fallback,'equalities',eq,'strict_min',mins,'seconds',round(time.time()-t,1),flush=True)
if __name__=='__main__':
 import sys
 if sys.argv[1]=='gen':generate8()
 else:census(sys.argv[1],int(sys.argv[2]),int(sys.argv[3]))
