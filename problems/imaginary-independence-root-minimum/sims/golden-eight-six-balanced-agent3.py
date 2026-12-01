"""Exact residual duals for balanced six-private covers."""
from pathlib import Path
import importlib.util
from itertools import product
from math import comb
import numpy as np
from scipy.sparse import coo_matrix,hstack,vstack,csr_matrix
spec=importlib.util.spec_from_file_location('closure',Path(__file__).with_name('golden-eight-private-closure-agent3.py'))
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
w=m.w;v=w.v

def matrix(rows,nv):
 ii=[];jj=[];dd=[]
 for i,row in enumerate(rows):
  for j,z in row.items():
   if z:ii.append(i);jj.append(j);dd.append(z)
 return coo_matrix((dd,(ii,jj)),shape=(len(rows),nv),dtype=np.int64).tocsr()

def build(k,K,cap=37,fixed=False):
 groups=[2,k,k,6-2*k];groups=[x for x in groups if x]
 baseN=6+3*k;hi=[23-2*k,21,20,22][:len(groups)]
 degree_cap=113-(6+7*k)
 def base(s):
  vv,p,m=s[:3];r=s[3] if len(s)>3 else 0
  return p+m+r+(k if vv else p)+k*vv+m*(2-vv)
 K0=K;K-=baseN;cap-=baseN
 A,b,E,f,cols,atoms=v.make_lp(groups,hi,(),cap,degree_cap,N=K if fixed else None,Nmin=K,base=base)
 slack=A.shape[1]-1;ds={s:[] for s,d in cols}
 for s,d in cols:ds[s].append(d)
 F=[];fb=[]
 def EQ(row,rhs=0):F.append(row);fb.append(rhs)
 def pad(t):return t if len(groups)==3 else (*t,0)
 bans=[pad(t) for t in [(1,0,0),(2,0,0),(0,1,0),(0,0,1),(1,1,0)]]
 for t in bans:EQ({atoms[t]:1},0)
 full=tuple(groups)
 for i in [0,1,2]:
  t=list(full);t[i]-=1;t=tuple(t)
  for d in set(ds[full])|set(ds[t]):
   a={}
   if (full,d) in cols:a[cols[full,d]]=1
   if (t,d) in cols:a[cols[t,d]]=-1
   EQ(a)
 if fixed:
  def co(j):
   row={}
   for (s,d),i in cols.items():
    z=j-(K0-d-base(s));size=sum(s)
    if 0<=z<=size:
     M=1
     for a,b in zip(groups,s):M*=comb(a,b)
     row[i]=M*(-1)**(size-z)*comb(size,z)
   return row
  EQ(co(0));EQ(co(1))
 E=vstack([E,matrix(F,A.shape[1])]).tocsr();f=np.concatenate([f,np.array(fb,dtype=np.int64)])
 c=np.zeros(A.shape[1],dtype=np.int64);c[slack]=1
 return A,b,E,f,c,cols,atoms,[],cap

def extend_local(data,k,N):
 A,b,E,f,c,cols,atoms,qgroups,cap=data
 groups=[2,k,k,6-2*k];r=groups[-1];n=N-(6+3*k);old=A.shape[1];nv=old;F=[];fb=[]
 def EQ(row,rhs=0):F.append(row);fb.append(rhs)
 ds={s:[] for s,d in cols}
 for s,d in cols:ds[s].append(d)
 types=[(2,k,k,r-1),(1,k,k,r-1),(0,k,k,r-1)]
 states=[]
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
 for ty,fun in [((0,0,0,1),lambda p,a,b,t:p),((1,0,0,1),lambda p,a,b,t:a+b),((2,0,0,1),lambda p,a,b,t:t)]:
  row={atoms[ty]:-1}
  for p,a,b1,t,val,i in states:
   z=r*fun(p,a,b1,t)
   if z:row[i]=z
  EQ(row)
 A=hstack([A,csr_matrix((A.shape[0],nv-old),dtype=np.int64)]).tocsr()
 E=vstack([hstack([E,csr_matrix((E.shape[0],nv-old),dtype=np.int64)]),matrix(F,nv)]).tocsr()
 return A,b,E,np.concatenate([f,np.array(fb,dtype=np.int64)]),np.pad(c,(0,nv-old)),cols,atoms,qgroups,cap

def transpose(data,groups,n):
 A,b,E,f,c,cols,atoms,qgroups,cap=data
 states=list(product(*(range(x+1) for x in groups)))
 M={s:np.prod([comb(x,y) for x,y in zip(groups,s)],dtype=np.int64).item() for s in states}
 zero=tuple(0 for _ in groups);rows=[];rhs=[]
 def UB(row,c=0):rows.append(row);rhs.append(c)
 def C(a,b):return comb(a,b) if 0<=b<=a else 0
 def linear(k,e):
  r=tuple(x-y for x,y in zip(groups,e));row={};const=0
  for s in states:
   if any(x<y for x,y in zip(s,r)):continue
   fac=(-1)**(sum(s)-sum(r))*np.prod([C(x,y) for x,y in zip(s,r)],dtype=np.int64).item()
   if s==zero:const+=fac*C(n,k);continue
   for (t,d),i in cols.items():
    if t==s:
     z=fac*M[s]*C(n-d,k)
     if z:row[i]=row.get(i,0)+z
  return row,const
 L={}
 for k in range(1,n+1):
  for e in states:
   row,c0=linear(k,e);L[k,e]=row,c0
   UB({i:-x for i,x in row.items()},c0)
   if e==zero:UB(row,-c0)
 for k in range(1,n):
  for h in states:
   if h==zero:continue
   row={};const=0
   for e in states:
    if any(x<y for x,y in zip(e,h)):continue
    for j,mul in [(k,n-k),(k+1,-(k+1))]:
     rr,cc=L[j,e];const+=mul*cc
     for i,x in rr.items():row[i]=row.get(i,0)+mul*x
   UB(row,-const)
 A=vstack([A,matrix(rows,A.shape[1])]).tocsr();b=np.concatenate([b,np.array(rhs,dtype=np.int64)])
 return A,b,E,f,c,cols,atoms,qgroups,cap

if __name__=='__main__':
 for k,K,cap in [(3,22,37),(3,15,21),(2,25,37),(2,14,24)]:
  print('range',k,K,cap,m.certify(build(k,K,cap)),flush=True)
 for N in list(range(14,20))+list(range(27,38))+[20,25,26]:
  data=extend_local(build(1,N,N,True),1,N)
  if N in [20,25,26]:data=transpose(data,[2,1,1,4],N-9)
  print('fixed one-pair',N,m.certify(data),flush=True)
 print('PASS: k<=1; k=1 requires 21<=N<=24')
