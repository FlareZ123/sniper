"""Exact bounded-order bridge-component certificate for D=4.
Floating-point solves only supply proposed dyadic potentials; integer residuals certify all inequalities.
"""
from fractions import Fraction as F
from itertools import permutations, product, combinations, islice
from collections import Counter
from math import comb
import numpy as np

D=4; RHO=16651; LAM=19147; DEN=73260
S=1<<22

def pairs(n): return [(i,j) for j in range(n) for i in range(j)]
def matrix(n,m):
 A=[[0]*n for _ in range(n)]
 for b,(i,j) in enumerate(pairs(n)):
  if m>>b&1:A[i][j]=A[j][i]=1
 return A

def canonical(n,m):
 A=matrix(n,m); groups={}
 for i,row in enumerate(A):groups.setdefault(sum(row),[]).append(i)
 ps=pairs(n); best=None
 for blocks in product(*(permutations(groups[d]) for d in sorted(groups))):
  p=sum(blocks,()); b=sum(A[p[i]][p[j]]<<k for k,(i,j) in enumerate(ps))
  if best is None or b<best:best=b
 return best

def all_graphs(nmax):
 gs={0}
 for n in range(1,nmax+1):
  if n>1:gs={canonical(n,m|(x<<comb(n-1,2))) for m in gs for x in range(1<<(n-1))}
  yield n,sorted(gs)

def bridgeless(A):
 n=len(A)
 def reachable(skip):
  vis={0}; stack=[0]
  while stack:
   i=stack.pop()
   for j in range(n):
    if A[i][j] and (min(i,j),max(i,j))!=skip and j not in vis:vis.add(j);stack.append(j)
  return len(vis)==n
 return reachable(None) and all(reachable((i,j)) for i,j in pairs(n) if A[i][j])

def inv_fraction(A):
 n=len(A); a=[[F(x) for x in r]+[F(i==j) for j in range(n)] for i,r in enumerate(A)]
 for j in range(n):
  p=next(i for i in range(j,n) if a[i][j]);a[j],a[p]=a[p],a[j];v=a[j][j];a[j]=[x/v for x in a[j]]
  for i in range(n):
   if i==j:continue
   v=a[i][j]
   if v:a[i]=[x-v*y for x,y in zip(a[i],a[j])]
 return [r[n:] for r in a]

def unweighted_caps(A):
 n=len(A);L=[[sum(A[i]) if i==j else -A[i][j] for j in range(n-1)] for i in range(n-1)]
 G=[r+[F(0)] for r in inv_fraction(L)]+[[F(0)]*n]
 U=[]
 for v in range(n):
  caps=[]
  for u in range(n):
   if A[v][u]:
    r=G[u][u]+G[v][v]-2*G[u][v];assert 0<r<1
    caps.append((2*r/(1+r),4*r/(3+r)))
  # greedy maximum linear envelope on p with coordinate caps; p+ <= second cap.
  rem=F(1);s=F(0)
  for c,cp in sorted(caps,key=lambda x:x[1],reverse=True):
   t=min(rem,c);s+=t*cp;rem-=t
  assert rem==0
  U.append(s)
 return U

def cutoff(A):
 q=len(A); h=list(map(sum,A)); k0=sum(max(0,D-x) for x in h); u=unweighted_caps(A); M=1+sum(u)-min(u)
 k=k0
 while F(RHO*q+LAM*(k-2),DEN)<=M-F(q*q,sum(h)+k):k+=1
 return k,k0

def compositions(s,n):
 if n==1:yield (s,);return
 for i in range(s+1):
  for z in compositions(s-i,n-1):yield (i,)+z

def main_count(qmax=7):
 for q,ms in all_graphs(qmax):
  if q<3:continue
  hs=Counter(); count=0; graphs=0; rootcount=0
  for m in ms:
   A=matrix(q,m)
   if not bridgeless(A):continue
   graphs+=1; k,k0=cutoff(A);hs[(k0,k)]+=1
   for j in range(max(1,k0),k):count+=comb(j-k0+q-1,q-1)
  print(q,len(ms),graphs,count,'cutoffs',sorted(hs.items()),flush=True)


def ceildiv(x,y):return (x+y-1)//y

def current_upper(Clo,v):
 """Returns integer upper bounds S*p[u,a] for a->v currents, on edges uv.
 The candidate inverse is never assumed accurate; the exact residual supplies the error.
 """
 B,q,_=Clo.shape; assert 3<=q<=10 and Clo.dtype==np.int64 and np.all((0<=Clo)&(Clo<=2*S))
 L=-Clo.copy();L[:,np.arange(q),np.arange(q)]=Clo.sum(2)
 ix=np.array([i for i in range(q) if i!=v]); sub=L[:,ix[:,None],ix[None,:]]
 cand=np.linalg.inv(sub.astype(np.float64)/S)
 assert np.all(np.isfinite(cand)) and np.max(np.abs(cand))<=q
 Fmat=np.zeros((B,q,q),dtype=np.int64);Fmat[:,ix[:,None],ix[None,:]]=np.rint(cand*S).astype(np.int64)
 assert np.max(np.abs(Fmat))<=q*S
 rhs=np.broadcast_to(np.eye(q,dtype=np.int64),(B,q,q)).copy();rhs[:,v,:]=0
 res=(L@Fmat-S*S*rhs)[:,ix,:]
 # Since actual c in [Clo/S,(Clo+1)/S], each residual coordinate differs
 # by at most 2(q-1)*max_u|F_u| / S^2.
 r=np.max(np.abs(res),axis=1)+2*(q-1)*np.max(np.abs(Fmat),axis=1)
 err=ceildiv((q-1)**2*r,S)
 assert np.all(err<=S), 'candidate too inaccurate for bounded arithmetic'
 hi=np.minimum(S,ceildiv((Clo[:,v,:,None]+1)*np.maximum(0,Fmat+err[:,None,:]),S))
 hi=np.where(Clo[:,v,:,None]>0,hi,0);hi[:,:,v]=0
 return hi

def verify_batch(A,bs):
 q=len(A); h=A.sum(1);d=bs+h; assert np.all((d>=4)&(d<=100))
 k=bs.sum(1); C=(S*d[:,:,None]*d[:,None,:])//(d[:,:,None]*d[:,None,:]-d[:,:,None]-d[:,None,:]);C=C*A
 cap=np.zeros_like(d)
 for v in range(q):
  p=current_upper(C,v); Cp=C.copy(); Cp[:,v,:]=(S*d)//(d-1)*A[v];Cp[:,:,v]=Cp[:,v,:]
  pp=current_upper(Cp,v); cap+=ceildiv((p*pp).sum(1),S)
 E=S-(S//d).sum(1)[:,None]+cap
 dual=(RHO*q+LAM*(k-2))*S
 # entry root has b_a>=1. K5 with k=1 is the one exact equality type.
 equality=(k==1) if q==5 and np.all(A+np.eye(q)==1) else np.zeros(len(bs),dtype=bool)
 need=(bs>0)&(~equality[:,None]); slack=dual[:,None]-DEN*E
 if np.any(slack[need]<=0):
  i,j=np.argwhere(need&(slack<=0))[0];raise AssertionError(('nonroot residual',q,A.tolist(),bs[i].tolist(),j,int(slack[i,j])))
 # Root contribution: subtract entrance 1-1/d_a, rounding safely.
 rootE=E-S+ceildiv(S,d); rslack=dual[:,None]-DEN*rootE
 if np.any(rslack<=0):
  i,j=np.argwhere(rslack<=0)[0];raise AssertionError(('root residual',q,A.tolist(),bs[i].tolist(),j,int(rslack[i,j])))
 return int(np.count_nonzero(need)), int(np.count_nonzero(bs>0)-np.count_nonzero(need)),int(rslack.size),int(min(slack[need],default=10**30)),int(rslack.min())

def run(qmax=7, qmin=3):
 for q,ms in all_graphs(qmax):
  if q<qmin:continue
  allocations=0; graphs=0; nr=eq=rt=0;sn=sr=10**30;hist=Counter(); kmax=0
  for m in ms:
   A=matrix(q,m)
   if not bridgeless(A):continue
   graphs+=1; k,k0=cutoff(A);hist[k]+=1;kmax=max(kmax,k)
   A=np.array(A,dtype=np.int64); h=A.sum(1);b0=np.maximum(0,D-h)
   for j in range(k0,k):
    cs=compositions(j-k0,q)
    while True:
     bs=np.array(list(islice(cs,512)),dtype=np.int64)
     if len(bs)==0:break
     bs+=b0;allocations+=len(bs)
     a,b,c,x,y=verify_batch(A,bs);nr+=a;eq+=b;rt+=c;sn=min(sn,x);sr=min(sr,y)
  print('q',q,'graphs',len(ms),'bridgeless',graphs,'cutoff_max',kmax,'allocations',allocations,'nonroot',nr,'cap_equality',eq,'root',rt,'min_nonroot_slack',F(sn,DEN*S) if nr else '-', 'min_root_slack',F(sr,DEN*S) if rt else '-',flush=True)
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--qmax',type=int,default=7);ap.add_argument('--qmin',type=int,default=3);args=ap.parse_args();run(args.qmax,args.qmin)
