#!/usr/bin/env python3
"""Exhaustive top-class endpoint certificate. SciPy supplies candidates only.
Every positive result and Farkas row is checked in exact rational arithmetic.
Run next to top5_exact_agent36.py, top6_exact_agent36.py,
and contracted_budget_agent36.py. Default size 7.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter
from functools import lru_cache, reduce
from math import gcd,lcm
import json,sys,time
import numpy as np
from scipy.optimize import linprog
import top5_exact_agent36 as base
import top6_exact_agent36 as six
import contracted_budget_agent36 as cb
ORIGINAL_BUDGET=six.budget

@lru_cache(None)
def typ(C):return tuple(tuple(C.index(base.mul(f,g)) for g in C) for f in C)
# Regular representation identifies every abstract finite monoid with its left actions.
@lru_cache(None)
def vertices(T, extra=()):return six.vertices(T,extra)
def V(C,d=1,E=()):
 T=typ(C)
 return vertices(T,tuple(six.affine_rows(T,d)+[six.transform(r,d) for r in E]))

def candidate(A,b):
 # use raw integer coefficients, exact rational rhs; minimize largest coordinate
 m=len(A[0]);Q=linprog([0]*(m-1)+[1],A_ub=-np.array(A,float),b_ub=-np.array(b,float),bounds=(None,None),method='highs')
 if not Q.success:return None
 z=tuple(F(float(x)).limit_denominator(100000) for x in Q.x)
 if all(base.dot(a,z)>=v for a,v in zip(A,b)):return z
 # floating point candidate can be converted by exact solving tight rows
 ix=sorted(range(len(A)),key=lambda i:abs(float(b[i])-sum(a*x for a,x in zip(A[i],Q.x))))
 T=[];u=[]
 for i in ix:
  if six.rank(T+[A[i]])>len(T):T.append(A[i]);u.append(b[i])
  if len(T)==m:break
 if len(T)==m:
  z=base.gauss(T,u)
  if z is not None and all(base.dot(a,z)>=v for a,v in zip(A,b)):return z
 return None

def try_case(a,C,d,E):
 B=six.budget(E);cap=F(2**(len(a)-1),d)/B;top=F(0);count=0
 # Try c=0, larger number of nonzero endpoints first; failure cheaply discovered.
 vv=V(C,d,E)
 for c,L,U in vv:
  R=base.top_rows(a,C,c,L,U,cap)
  A,b=zip(*R)
  z=candidate(A,b)
  if z is None:return None
  assert all(base.dot(row,z)>=v for row,v in R)
  top=max(top,d*B*z[-1]);count+=1
 return count,top

def farkas(a,C,v):
 rows=six.symbolic_rows(a,C);c,L,U=v;v=(c,)+L+U
 b=np.array([float(base.dot(r,v)) for _,r in rows]);A=np.array([q for q,_ in rows],float)
 Q=linprog(np.ones(len(rows)),A_ub=-b[None,:],b_ub=[-1],A_eq=A.T,b_eq=[0]*len(a),bounds=(0,None),method='highs')
 if not Q.success:return None
 lam=tuple(F(float(z)).limit_denominator(100000) for z in Q.x)
 if not all(z>=0 for z in lam) or any(sum(lam[t]*rows[t][0][i] for t in range(len(rows))) for i in range(len(a))):return None
 D=lcm(*(x.denominator for x in lam));l=[int(D*x) for x in lam];g=reduce(gcd,l);l=[x//g for x in l]
 r=tuple(-sum(l[t]*rows[t][1][i] for t in range(len(rows))) for i in range(len(v)))
 if base.dot(r,v)>=0:return None
 try:six.budget([r])
 except AssertionError:return None
 return r,[(t,w) for t,w in enumerate(l) if w]

def reduce_extra(C,rows):
 used=list(dict.fromkeys(rows))
 for R in sorted(used,key=lambda r:six.budget([r]),reverse=True):
  T=[r for r in used if r!=R]
  if all(six.rowval(R,v)>=0 for v in V(C,1,T)):used=T
 return used

def gap_extras(C):
 used=[];vv=V(C)
 for R in six.cycles(C):
  if any(six.rowval(R,v)<0 for v in vv):used.append(R);vv=V(C,1,used)
 return reduce_extra(C,used)

def solve(a,C):
 for d in (1,2,3,4,5):
  out=try_case(a,C,d,[])
  if out is not None:return 'ordinary',d,[],[],out
 E=gap_extras(C)
 for d in (1,2,3,4,5):
  if E:
   out=try_case(a,C,d,E)
   if out is not None:return 'gap',d,E,[],out
 certs={}
 for it in range(10):
  new=[];rows=six.symbolic_rows(a,C);A=tuple(row for row,_ in rows)
  for v in V(C,1,E):
   c,L,U=v;vflat=(c,)+L+U;b=tuple(base.dot(r,vflat) for _,r in rows)
   if candidate(A,b) is None:
    ans=farkas(a,C,v)
    if ans:
     r,cert=ans;certs[r]=cert;new.append(r)
  if not new:break
  E=reduce_extra(C,E+new)
  for d in (1,2,3,4,5,6,7,8):
   out=try_case(a,C,d,E)
   if out is not None:return 'farkas',d,E,[(r,certs[r]) for r in E if r in certs],out
 return None

def run(m=7,lo=0,hi=1000000,output=None):
 base.M=m;base.I=tuple(range(m));base.S=(m-1,)*m
 stats=Counter();nc=nv=nt=0;T0=time.time();failed=[];max_top=F(0);sharp=0
 out=open(output,'w',buffering=1) if output else None
 def save(x):
  if out:out.write(json.dumps(x)+'\n')
 for ix,(s,a) in enumerate(base.monoids()):
  if not lo<=ix<hi:continue
  if a[0][0]==m-1:continue # arbitrary-size saturating theorem
  nt+=1
  if a[0][0]==m-2 and all(a[i][j]==m-1 for i in range(m) for j in range(i,m) if (i,j)!=(0,0)):
   assert m>=6;stats['analytic']+=1;save([s,'analytic']);continue
  t0=time.time();local=0
  for C in base.chains(a):
   nc+=1;local+=1;six.budget=ORIGINAL_BUDGET
   sol=solve(a,C)
   if sol is None:
    six.budget=cb.budget;sol=solve(a,C);sharp+=1
   key=[s,' '.join(map(base.fmt,C))]
   if sol is None:
    failed.append(key);stats['FAIL']+=1;save([*key,None]);print('FAIL',key,flush=True)
   else:
    kind,d,E,certs,(count,top)=sol;stats[kind+str(d)]+=1;nv+=count;max_top=max(max_top,top)
    save([*key,kind,d,E,certs,count,str(top)])
  if ix%25==0 or time.time()-t0>10:print('TABLE',ix,s,'chains',local,'time',round(time.time()-t0,1),'total',nc,'stats',dict(stats),'elapsed',round(time.time()-T0,1),flush=True)
 if out:out.close()
 print('FINAL',m,lo,hi,'tables',nt,'chains',nc,'vertices',nv,'stats',dict(stats),'sharp retries',sharp,'max_top',str(max_top),'failed',len(failed),'secs',time.time()-T0,flush=True)
 if m==7 and lo==0 and hi>=471:
  assert (nt,nc,nv,sharp,len(failed),max_top)==(470,7391,59326,19,0,F(245,4))
 assert not failed
 print('PASS all requested tables and chains')

if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--size',type=int,default=7);ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=1000000);ap.add_argument('--output');args=ap.parse_args()
 run(args.size,args.start,args.stop,args.output)
