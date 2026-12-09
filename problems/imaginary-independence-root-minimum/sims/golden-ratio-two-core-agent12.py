#!/usr/bin/env python3
"""Exact two-core profile and transposed binomial-moment LP certificate."""
from pathlib import Path
import importlib.util
spec=importlib.util.spec_from_file_location('exterior',Path(__file__).with_name('golden-ratio-exterior-clique-agent12.py'))
R=importlib.util.module_from_spec(spec);spec.loader.exec_module(R)
O=R.O;C=O.C
from functools import lru_cache
import numpy as np
from scipy.optimize import linprog

def make(n,r,q,rv=None):
 R.q=q;t=n-r-q
 assert 0<=t and 1<=q<=r
 sk,A0,B0=R.fixedq(n,r)
 ix=[(j,s,k)for s in range(t+1)for j in range(q+1)if 1<=j+s<=q for k in range(r-j-s+1)]
 L=len(ix);A=[];B=[]
 def add(row,b):A.append(tuple(row));B.append(b)
 def eq(row,b):add(row,b);add([-x for x in row],-b)
 def lin(*terms):return tuple(sum(c*v[i]for c,v in terms)for i in range(L))
 @lru_cache(None)
 def prof(j,s,k=0):return tuple(int(jj==j and ss==s and kk>=k)for jj,ss,kk in ix)
 @lru_cache(None)
 def f(i,j,s):return tuple(C(k,i)*(jj==j and ss==s)for jj,ss,k in ix)
 def f0(i,j,s):return C(r,i)if j==s==0 else 0
 @lru_cache(None)
 def trans(i,s,l):
  row=lin(*[((-1)**(j-l)*C(j,l),f(i,j,s))for j in range(l,q+1)])
  const=sum((-1)**(j-l)*C(j,l)*f0(i,j,s)for j in range(l,q+1))
  return row,const
 @lru_cache(None)
 def ta(i,s,l):
  fs=[trans(i,s,z)for z in range(l,q+1)];return lin(*[(1,v)for v,c in fs]),sum(c for v,c in fs)
 lookup={p:i for i,p in enumerate(sk)}
 for row,b in zip(A0,B0):add([row[lookup[(j+s,k)]]for j,s,k in ix],b)
 for j in range(1,q+1):eq(prof(j,0),C(q,j))
 for s in range(1,t+1):
  if rv is None:add(prof(0,s),C(t,s))
  else:eq(prof(0,s),rv[s])
 if t:eq(prof(0,1),t)
 for j,s,k in ix:
  if j and j+s>=2:add(lin((j,prof(j,s,k)),(-(q-j+1),prof(j-1,s,k))),0)
  if s and j+s>=2:add(lin((s,prof(j,s,k)),(-(t-s+1),prof(j,s-1,k))),0)
 for s in range(t+1):
  for i in range(r-s+1):
   for l in range(min(q,r-i-s)+1):
    row,c=trans(i,s,l);add([-v for v in row],c)
    if i:
     v0,c0=ta(i-1,s,l);v1,c1=ta(i,s,l)
     add(lin((i,v1),(-(r-i+1),v0)),(r-i+1)*c0-i*c1)
    if s:
     v0,c0=ta(i,s-1,l);v1,c1=ta(i,s,l)
     add(lin((s,v1),(-(t-s+1),v0)),(t-s+1)*c0-s*c1)
 for i,(j,s,k) in enumerate(ix):
  a=[0]*L;a[i]=1;add(a,C(q,j)*C(t,s))
 return ix,A,B

def exact_lp(n,r,q):
 ix,A,B=make(n,r,q);L=len(ix)
 assert all(x==1 for x in A[0])
 print('variables',L,'rows',len(B),flush=True)
 M=np.array(A,float);b=np.array(B,float);sc=np.maximum(1,np.maximum(np.max(abs(M),axis=1),abs(b)))
 p=linprog(np.zeros(L),A_ub=M/sc[:,None],b_ub=b/sc,bounds=(0,None),method='highs')
 if p.status!=2:raise RuntimeError(('not LP-infeasible',p.status,p.message))
 w=O.farkas(A,B);assert w is not None
 O.check(A,B,w)
 print('EXACT LP PASS',n,r,q,flush=True)

if __name__=='__main__':
 import sys
 exact_lp(*map(int,sys.argv[1:]) if len(sys.argv)>1 else (21,10,10))
