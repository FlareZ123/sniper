"""Exact small biconnected-block census with the new block-credit debit.
The dyadic residual checker is reused from nb_min_four_components34.py.
"""
from fractions import Fraction as F
from itertools import product,islice
from collections import defaultdict
import argparse, time
import numpy as np
import networkx as nx
from networkx.algorithms.graph_hashing import weisfeiler_lehman_graph_hash
import nb_min_four_components34 as cert
DEN=73260;RHO=16651;LAM=19147;S=1<<24
cert.S=S
rho=F(RHO,DEN);lam=F(LAM,DEN)
def g(t):return t*lam if t<=3 else 1-F(1,t+1)-rho+lam
def ceildiv(x,y):return (x+y-1)//y
CREDIT=np.zeros((7,7),dtype=np.int64);DEBIT=np.zeros((7,7),dtype=np.int64)
for p in range(2,7):
 for d in range(max(4,p),7):
  x=DEN*(F(1,d)+g(d-p));y=DEN*(g(p) if p<d else 2*lam-rho)
  assert x.denominator==y.denominator==1
  CREDIT[p,d]=int(x);DEBIT[p,d]=int(y)
def solve_fraction(A,b):
 n=len(A);a=[[F(x) for x in row]+[F(b[i])] for i,row in enumerate(A)]
 for j in range(n):
  p=next(i for i in range(j,n) if a[i][j]);a[j],a[p]=a[p],a[j];v=a[j][j];a[j]=[x/v for x in a[j]]
  for i in range(n):
   if i!=j:
    v=a[i][j]
    if v:a[i]=[x-v*y for x,y in zip(a[i],a[j])]
 return [row[-1] for row in a]
def exact_score(A,d,a):
 q=len(d);p=A.sum(1);J=F(0)
 for v in range(q):
  if v==a:continue
  currents=[];ix=[i for i in range(q) if i!=v]
  for modified in (False,True):
   C=[[F(int(A[i,j]),1)/(1-F(1,int(d[i]))-F(1,int(d[j]))+(F(1,int(d[v])) if modified and v in (i,j) else 0)) if A[i,j] else F(0) for j in range(q)] for i in range(q)]
   L=[[sum(C[i]) if i==j else -C[i][j] for j in ix] for i in ix]
   sol=solve_fraction(L,[int(i==a) for i in ix]);currents.append([C[v][i]*x for i,x in zip(ix,sol)])
  J+=sum(x*y for x,y in zip(*currents))
 debit=g(int(p[a])) if p[a]<d[a] else 2*lam-rho
 return rho*(q-1)+sum(F(1,int(d[i]))+g(int(d[i]-p[i])) for i in range(q) if i!=a)-debit-J
def caps(A):
 q=len(A);L=[[int(A[i].sum()) if i==j else -int(A[i,j]) for j in range(q-1)] for i in range(q-1)]
 G=[solve_fraction(L,[int(i==j) for i in range(q-1)])+[F(0)] for j in range(q-1)]+[[F(0)]*q]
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
def verify_batch(A,ds,topocap):
 q=len(A);p=A.sum(1);d=ds;assert np.all((d>=4)&(d<=6)&(d>=p))
 credits=CREDIT[p,d];debit=DEBIT[p,d]
 rhs=RHO*(q-1)+credits.sum(1)[:,None]-credits-debit
 slack=S*rhs-DEN*topocap[None,:]
 good=(slack>0).all(1);mins=F(int(slack[good].min()),DEN*S) if good.any() else None
 filtered=int(good.sum());d=d[~good];rhs=rhs[~good]
 if not len(d):return 0,0,mins,filtered
 C=(S*d[:,:,None]*d[:,None,:])//(d[:,:,None]*d[:,None,:]-d[:,:,None]-d[:,None,:]);C=C*A
 cap=np.zeros_like(d)
 for v in range(q):
  x=cert.current_upper(C,v);Cp=C.copy();Cp[:,v,:]=(S*d)//(d-1)*A[v];Cp[:,:,v]=Cp[:,v,:]
  y=cert.current_upper(Cp,v);cap+=ceildiv((x*y).sum(1),S)
 slack=S*rhs-DEN*cap
 eq=0;fallback=0;minslack=mins
 for i,j in np.argwhere(slack<=0):
  v=exact_score(A,d[i],int(j));fallback+=1
  if v<0:raise AssertionError(('COUNTEREXAMPLE',A.tolist(),d[i].tolist(),int(j),str(v)))
  if v==0:eq+=1
  else:minslack=v if minslack is None else min(minslack,v)
 positive=slack[slack>0]
 if positive.size:
  v=F(int(positive.min()),DEN*S);minslack=v if minslack is None else min(minslack,v)
 return eq,fallback,minslack,filtered
def graphs(q):
 if q<=7:return [g for g in nx.graph_atlas_g() if len(g)==q and nx.is_biconnected(g) and max(dict(g.degree()).values())<=6]
 assert q==8
 parents=[g for g in nx.graph_atlas_g() if len(g)==7];assert len(parents)==1044
 buckets=defaultdict(list)
 for parent in parents:
  for mask in range(1<<7):
   if not 2<=mask.bit_count()<=6:continue
   g=parent.copy();g.add_node(7);g.add_edges_from((i,7) for i in range(7) if mask>>i&1)
   if max(dict(g.degree()).values())>6 or not nx.is_biconnected(g):continue
   h=weisfeiler_lehman_graph_hash(g,iterations=8,digest_size=16)
   if not any(nx.is_isomorphic(g,old) for old in buckets[h]):buckets[h].append(g)
 return [g for group in buckets.values() for g in group]
def run(q,start=0,end=None):
 gs=graphs(q);end=len(gs) if end is None else end;assert 0<=start<=end<=len(gs)
 total=eq=fallback=filtered=0;mins=None;t=time.time()
 for ix in range(start,end):
  A=nx.to_numpy_array(gs[ix],nodelist=list(range(q)),dtype=np.int64);p=A.sum(1)
  topocap=caps(A);it=product(*(range(max(4,int(x)),7) for x in p))
  while True:
   ds=np.array(list(islice(it,1024)),dtype=np.int64)
   if not len(ds):break
   total+=len(ds);a,b,c,f=verify_batch(A,ds,topocap);eq+=a;fallback+=b;filtered+=f
   if c is not None:mins=c if mins is None else min(mins,c)
 print('PASS q',q,'graphs',len(gs),'range',start,end,'allocations',total,'root_checks',q*total,'topology_filtered',filtered,'exact_fallback',fallback,'equalities',eq,'strict_min',mins,'seconds',round(time.time()-t,1),flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--qmin',type=int,default=3);p.add_argument('--qmax',type=int,default=7);p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int);a=p.parse_args()
 for q in range(a.qmin,a.qmax+1):run(q,a.start,a.end)
