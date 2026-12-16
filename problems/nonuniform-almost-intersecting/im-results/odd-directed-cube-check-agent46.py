#!/usr/bin/env python3
"""Exact rational certificate for the directed cube inequality.
Run without options to verify deposited JSON. --generate uses scipy to discover duals;
verification itself only uses the Python standard library.
"""
from fractions import Fraction as F
from itertools import product
from math import comb
import json,sys
from pathlib import Path
# lower bounds r(a)>= slope*a+intercept, tail 0<a<=1/8 has r>=a.
BINS=[(F(1,8),F(3,8),0,F(1,8)),(F(3,8),F(1,2),-1,F(1,2)),(F(1,2),F(1),0,0)]

def count_cases():
 for n in range(17):
  for m in range(6):
   for l in range(5):
    if n+3*m+4*l<=16:yield (n,m,l)

def rows(counts):
 bins=[(n,bl) for n,bl in zip(counts,BINS) if n];m=3+3*len(bins)
 obj=[0]*m;obj[0]=obj[2]=1
 eq=[0]*m;eq[0]=eq[1]=1
 bounds=[(0,F(1,2)),(0,2),(0,F(1,2))];ineq=[];rhs=[];labels=[]
 def row(vals,R,label=''):
  a=[0]*m
  for i,v in vals:a[i]+=v
  ineq.append(a);rhs.append(R);labels.append(label)
 rr=[(1,1),(2,-2)];const=0
 for j,(n,(l,u,s,c)) in enumerate(bins):
  i=3+3*j;bounds.extend([(l,u),(0,F(1,2)),(0,1)])
  eq[i]=n;obj[i+1]=n
  row([(i,1),(i+1,1)],1,f'a{j}+b{j}<=1')
  row([(i,1),(i+1,-2),(0,-1)],0,f'v{j}<=D')
  row([(i,-1),(i+1,2),(0,-1)],0,f'-v{j}<=D')
  row([(i+2,1),(i+1,-2)],0,f'q{j}<=2b{j}')
  row([(i+2,1),(i,1),(i+1,1)],1,f'q{j}<=1-a{j}-b{j}')
  rr.extend([(i,n*s),(i+2,-n)]);const+=n*c
 row(rr,-const,'mixed total')
 for sub in product(*(range(n+1) for n,bl in bins)):
  t=sum(sub)
  if t<2:continue
  rr=[]
  for j,s in enumerate(sub):rr.extend([(3+3*j,s),(4+3*j,-2*s)])
  for q in range(t%2,t+1,2):
   c=F(sum(comb(t,k)*max(0,abs(t-2*k)-q) for k in range(t+1)),2**(t-1))
   row(rr+[(0,-q)],c,f'sub={sub},q={q}')
 # all variables nonnegative; lower bounds above zero included as inequalities.
 for i,(l,u) in enumerate(bounds):
  if l:row([(i,-1)],-l,f'x{i}>={l}')
  row([(i,1)],u,f'x{i}<={u}')
 row(list(enumerate(eq)),2,'mass upper')
 row([(i,-v) for i,v in enumerate(eq)],-2,'mass lower')
 row(list(enumerate(obj)),F(1,2),'candidate S>=3/2')
 return ineq,rhs,m,labels

def expected(counts):
 n,m,l=counts
 if n==0 and m+l==3:
  return [F(1,2),0,0]+[v for a in counts if a for v in (F(1,2),0,0)]
 if n==2 and m+l==2:
  return [F(1,4),F(1,4),0,F(1,4),0,0]+[v for a in (m,l) if a for v in (F(1,2),F(1,8),F(1,4))]
 return None

def check(weights,A,b,c,target):
 # z>=0, z^T A >= c componentwise -> c*x <= z^T b <= target for x>=0.
 total=[F(0)]*len(c);rhs=F(0)
 for i,n,d in weights:
  assert 0<=i<len(A) and n>=0 and d>0
  z=F(n,d);rhs+=z*b[i]
  for j,v in enumerate(A[i]):total[j]+=z*v
 assert all(v>=w for v,w in zip(total,c)),(total,c)
 assert rhs<=target,(rhs,target)
 return rhs

def verify(data):
 casekeys=list(count_cases());assert len(data)==len(casekeys)==118
 feasible=0
 for counts,cert in zip(casekeys,data):
  A,b,m,_=rows(counts);e=expected(counts)
  if e is None:
   assert check(cert,A,b,[0]*m,F(-1,10**20))<0,counts
  else:
   assert len(cert)==2*m and len(e)==m
   assert all(sum(a*x for a,x in zip(row,e))<=rhs for row,rhs in zip(A,b))
   for i in range(m):
    for t,s in enumerate([1,-1]):
     c=[0]*m;c[i]=s;check(cert[2*i+t],A,b,c,s*e[i])
   feasible+=1
 print('PASS:',len(casekeys)-feasible,'exact infeasibility certificates;',feasible,'exact singleton classifications')

def generate():
 import numpy as np
 from scipy.optimize import linprog
 data=[]
 def encode(z):
  zs=[F(float(v)).limit_denominator(10**7) for v in z];return [[i,v.numerator,v.denominator] for i,v in enumerate(zs) if v]
 for counts in count_cases():
  A,b,m,labels=rows(counts);e=expected(counts);AA=np.array(A,dtype=float);bb=np.array(b,dtype=float)
  if e is None:
   res=linprog(bb,A_ub=-AA.T,b_ub=np.zeros(m),A_eq=np.ones((1,len(b))),b_eq=[1.],bounds=(0,None),method='highs')
   assert res.success and res.fun<-1e-10,(counts,res.message,res.fun)
   z=encode(res.x);check(z,A,b,[0]*m,F(-1,10**20));data.append(z)
  else:
   zs=[]
   for i in range(m):
    for s in [1,-1]:
     c=np.zeros(m);c[i]=-s
     res=linprog(c,A_ub=AA,b_ub=bb,bounds=(0,None),method='highs')
     assert res.success and abs(res.fun+s*e[i])<1e-8,(counts,i,s,res)
     z=encode(-res.ineqlin.marginals);cc=[0]*m;cc[i]=s;check(z,A,b,cc,s*e[i]);zs.append(z)
   data.append(zs)
 verify(data)
 return data

if __name__=='__main__':
 p=Path(__file__).with_name('directed-certificate.json')
 if '--generate' in sys.argv:
  data=generate();p.write_text(json.dumps(data,separators=(',',':'))+'\n')
 else:verify(json.loads(p.read_text()))
