#!/usr/bin/env python3
"""Find a positive integer dual certificate; solver status alone proves nothing."""
import argparse,time
from fractions import Fraction
from pathlib import Path
import numpy as np
from scipy.sparse import coo_matrix,vstack,hstack,csr_matrix
from scipy.optimize import linprog

def load(path,t):
 with open(path) as g:r,s,c=map(int,g.readline().split());h=np.array(list(map(int,g.readline().strip())));a=np.loadtxt(g,dtype=np.int32)
 T=coo_matrix((a[:,2],(a[:,0],a[:,1])),shape=(r+s,c)).tocsr();S=coo_matrix((a[:,3],(a[:,0],a[:,1])),shape=(r+s,c)).tocsr();hh=np.flatnonzero(h==1)+r;ll=np.flatnonzero(h==0)+r
 p,q=t.numerator,t.denominator
 A=vstack([p*T[:r]-q*S[:r],(q+p)*T[hh]-2*q*S[hh],p*T[ll]-q*S[ll]],format='csc');A.eliminate_zeros();return A

def check_round(A,y,out):
 for scale in [10**k for k in range(3,10)]:
  z=np.rint(y*scale).astype(np.int64);m=A.T.astype(np.int64)@z
  print('integer scale',scale,'minimum',m.min(),flush=True)
  if m.min()>0:
   assert np.all(z>=0)
   Path(out).write_text(''.join(f'{i} {z[i]}\n' for i in np.flatnonzero(z)));print('EXACT CERTIFICATE',out,'weights',np.count_nonzero(z),'margin',m.min(),flush=True);return True
 return False

def run(A, args):
 R,C=A.shape;print('matrix',R,C,'nnz',A.nnz,flush=True)
 rng=np.random.default_rng(42);idx=np.unique(np.r_[np.linspace(0,C-1,min(C,2500),dtype=int),rng.choice(C,min(C,2500),replace=False)])
 start=time.monotonic();obj=np.r_[np.zeros(R),-1.];eq=csr_matrix(np.r_[np.ones(R),0.].reshape(1,-1));bounds=[(0,None)]*R+[(None,None)]
 for iteration in range(1000):
  left=args.seconds-(time.monotonic()-start)
  if left<5:break
  A_ub=hstack([-A[:,idx].T,np.ones((len(idx),1))],format='csr')
  print('iteration',iteration,'cols',len(idx),'elapsed',round(time.monotonic()-start,1),flush=True)
  res=linprog(obj,A_ub=A_ub,b_ub=np.zeros(len(idx)),A_eq=eq,b_eq=[1],bounds=bounds,method='highs',options={'time_limit':min(left,180)})
  print('status',res.status,res.message[:120],flush=True)
  if res.status!=0:break
  y=res.x[:-1];gamma=res.x[-1];scores=A.T@y
  print('margin subset',gamma,'full',scores.min(),'nnz',np.count_nonzero(y>1e-10),flush=True)
  if gamma<1e-9: print('no positive-margin dual for restricted columns',flush=True);return False
  if scores.min()>1e-9:
   if check_round(A,y,args.out):return True
   raise RuntimeError('positive floating margin did not round')
  scores[idx]=np.inf;bad=np.flatnonzero(scores<gamma-1e-8)
  if not len(bad):break
  k=min(args.batch,len(bad));chosen=bad[np.argpartition(scores[bad],k-1)[:k]]
  idx=np.unique(np.r_[idx,chosen])
 print('NO CERTIFICATE at resource limit',flush=True);return False

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('data');p.add_argument('density',type=Fraction);p.add_argument('--seconds',type=int,default=1200);p.add_argument('--batch',type=int,default=1000);p.add_argument('--out',required=True);a=p.parse_args();run(load(a.data,a.density),a)
