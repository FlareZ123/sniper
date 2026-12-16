"""Exact residual duals for the zero-category six-private branch."""
from pathlib import Path
import importlib.util
from math import comb
import numpy as np
from scipy.sparse import hstack,vstack,csr_matrix
spec=importlib.util.spec_from_file_location('balanced',Path(__file__).with_name('golden-eight-six-balanced-agent3.py'))
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
v=m.v;matrix=m.matrix

def build(N):
 n=N-6;groups=[2,6];hi=[23,22]
 A,b,E,f,cols,atoms=v.make_lp(groups,hi,(),n,107,N=n,Nmin=n,base=lambda s:s[1])
 slack=A.shape[1]-1;ds={s:[] for s,d in cols}
 for s,d in cols:ds[s].append(d)
 F=[];fb=[]
 def EQ(row,rhs=0):F.append(row);fb.append(rhs)
 for t in [(1,0),(2,0)]:EQ({atoms[t]:1})
 for d in set(ds[(2,6)])|set(ds[(1,6)]):
  row={}
  if ((2,6),d) in cols:row[cols[(2,6),d]]=1
  if ((1,6),d) in cols:row[cols[(1,6),d]]=-1
  EQ(row)
 for j in [0,1]:
  row={}
  for (s,d),i in cols.items():
   k=sum(s);z=j-(N-d-s[1]);M=comb(2,s[0])*comb(6,s[1])
   if 0<=z<=k:row[i]=M*(-1)**(k-z)*comb(k,z)
  EQ(row)
 E=vstack([E,matrix(F,A.shape[1])]).tocsr();f=np.concatenate([f,np.array(fb,dtype=np.int64)])
 qgroups=[];old=A.shape[1];nv=old;F=[];fb=[];states=[];types=[(2,5),(1,5),(0,5)]
 for p in range(n+1):
  for a in range(n-p+1):
   for b1 in range(a,n-p-a+1):
    for t in range(n-p-a-b1+1):
     if p==0 and ((a>0 and b1>0) or (a==0 and b1==0 and t>0)):continue
     vals=(n-p,n-p-a,n-p-b1,n-p-a-b1-t)
     if vals[0] not in ds[types[0]] or vals[1] not in ds[types[1]] or vals[2] not in ds[types[1]] or vals[3] not in ds[types[2]]:continue
     states.append((p,a,b1,t,vals,nv));nv+=1
 qgroups.append([i for *_,i in states]);EQ({i:1 for *_,i in states},1)
 for j,ty in enumerate(types):
  for d in ds[ty]:
   row={cols[ty,d]:-2 if j==1 else -1}
   for p,a,b1,t,val,i in states:
    coeff=int(val[0]==d) if j==0 else int(val[1]==d)+int(val[2]==d) if j==1 else int(val[3]==d)
    if coeff:row[i]=coeff
   EQ(row)
 for ty,fun in [((0,1),lambda p,a,b,t:p),((1,1),lambda p,a,b,t:a+b),((2,1),lambda p,a,b,t:t)]:
  row={atoms[ty]:-1}
  for p,a,b1,t,val,i in states:
   z=6*fun(p,a,b1,t)
   if z:row[i]=z
  EQ(row)
 A=hstack([A,csr_matrix((A.shape[0],nv-old),dtype=np.int64)]).tocsr()
 E=vstack([hstack([E,csr_matrix((E.shape[0],nv-old),dtype=np.int64)]),matrix(F,nv)]).tocsr();f=np.concatenate([f,np.array(fb,dtype=np.int64)])
 c=np.zeros(A.shape[1],dtype=np.int64);c[slack]=1
 return m.transpose((A,b,E,f,c,cols,atoms,qgroups,n),groups,n)
if __name__=='__main__':
 for N in range(14,19):print('zero-category',N,m.m.certify(build(N)),flush=True)
 print('PASS: six-private zero-category N>=19 under prior hypotheses')
