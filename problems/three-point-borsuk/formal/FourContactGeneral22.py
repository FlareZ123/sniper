#!/usr/bin/env python3
"""Exact adaptive LP-dual certificate for the four-contact shifted cover.
SciPy/HiGHS proposes multipliers; integer residual arithmetic certifies every leaf.
No reliance on floating-point optimality or feasibility status.
"""
from fractions import Fraction as F
from itertools import combinations
from math import lcm
import numpy as np
from scipy.optimize import linprog
import time
E=list(combinations(range(4),2)); n=13
A=[];R=[]
def row():return [0]*n
def add(r,b):A.append(r);R.append(b)
# g0..5,a6..9,y10,w11,z12
r=row();r[:6]=[-1]*6;add(r,2)
r=row();r[:6]=[4418]*6;add(r,-8692) # 4+2 sum g <=144/2209
for i in range(4):
 r=row();r[:6]=[2*(int(i in e)-1) for e in E];r[12]=-9;add(r,-6)
for k in range(6):
 r=row();r[k]=-1;r[12]=-2;add(r,-1)
W=[(1,1,1,3),(4,3,3,10),(3,4,3,10),(3,3,4,10),(2,1,1,4),(1,2,1,4),(1,1,2,4)]
for I in combinations(range(4),3):
 for w in W:
  d=w[3];r=row();r[12]=-d*d
  for j,k in combinations(range(3),2):r[E.index((I[j],I[k]))]=-2*w[j]*w[k]
  add(r,-d*d+sum(q*q for q in w[:3]))
for i in range(6,9):
 r=row();r[i]=1;r[i+1]=-1;add(r,0)
r=row();r[9]=-1;add(r,0)
r=row();r[9]=25600;r[10]=-40000;r[11]=9200;r[12]=40000;add(r,4625)
r=row();r[11]=-8;r[10]=-16;r[12]=16;add(r,1)
r=row();r[6]=-162;r[10]=120;r[12]=-490;add(r,-198)
for s in [-1,1]:
 r=row();r[6:10]=[50*s]*4;add(r,13)
r=row();r[6:10]=[47]*4;r[6]+=12;add(r,0)
r=row();r[6:10]=[-47]*4;r[9]-=12;add(r,0)
r=row();r[6]=291;r[7]=709;add(r,0)
r=row();r[9]=-291;r[8]=-709;add(r,0)
for k in [1,2,3,4]:
 for s in [-1,1]:
  r=row();r[:6]=[-200]*6;r[6:10]=[20*k*s]*4;r[10]=-k*k;add(r,400)
for k,(i,j) in enumerate(E):
 for a,b,c,d in W:
  r=row();r[6+i]=-2*a*b;r[6+j]=-2*a*c;r[k]=-2*b*c;r[10]=a*(d-a);r[12]=-d*d;add(r,-b*(d-b)-c*(d-c))
AA=np.array(A,dtype=float);RR=np.array(R,dtype=float)
# scale LP rows numerically; undo scaling when rationalizing multipliers
scale=np.maximum(1,np.max(np.abs(AA),axis=1));NA=AA/scale[:,None];NR=RR/scale
base=[(F(-1),F(1))]*10+[(F(0),F(1)),(F(-7,20),F(1)),(F(8,9),F(181,200))]
# integer arithmetic to lower-bound c*x+c0 by dual times b + residual box minimum.
# Dual multiplier m_i<=0 and m_i/D is applied to unscaled rows.
D=10**10
sc=[int(x) for x in scale]
def exact_bound(c,c0,marg,bounds):
 m=[min(0,int(round(float(a)/s*D))) for a,s in zip(marg,sc)]
 common=lcm(D,c0.denominator,*(x.denominator for x in c))
 M=[v*(common//D) for v in m]
 res=[int(v*common) for v in c];constant=int(c0*common)
 for r,b,mul in zip(A,R,M):
  if mul:
   constant+=mul*b
   for j,a in enumerate(r):
    if a:res[j]-=mul*a
 ans=F(constant)
 for j,r in enumerate(res):ans+=r*bounds[j][0 if r>=0 else 1]
 return ans/common
signs=[(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)]
def obj(q,l,u):
 c=[sum(s*x for s,x in zip(v,q))/2 for v in signs]
 return [2*c[i]*c[j] for i,j in E]+[-2*x for x in c]+[F(1),-l-u,F(0)],sum(x*x for x in c)+l*u

def lower(q,l,u):
 bounds=base.copy();bounds[11]=(l,u)
 cf,c0=obj(q,l,u);fl=[(float(a),float(b)) for a,b in bounds]
 r=linprog([float(c) for c in cf],A_ub=NA,b_ub=NR,bounds=fl,method='highs')
 if r.success:
  return exact_bound(cf,c0,r.ineqlin.marginals,bounds)
 # Never accept solver infeasibility by itself.
 return None

def main():
 start=time.time();stack=[((F(-8,5),F(8,5)),)*3+((F(-7,20),F(1)),)]
 tested=leaves=0;worst=None
 while stack:
  box=stack.pop();tested+=1
  mid=[(a+b)/2 for a,b in box];half=[(b-a)/2 for a,b in box]
  error=4*sum(t*t for t in half[:3])
  bd=lower(mid[:3],*box[3])
  if bd is not None and bd>error:
   leaves+=1;gap=bd-error
   if worst is None or gap<worst:worst=gap
  else:
   j=max(range(4),key=lambda j:(4 if j<3 else 1)*half[j]**2)
   if half[j]<F(1,512) or tested>1000000:
    raise RuntimeError(f'unresolved: {box} bound={bd} error={error}')
   x,y=box[j];k=mid[j]
   aa=list(box);bb=list(box);aa[j]=(x,k);bb[j]=(k,y)
   stack.append(tuple(aa));stack.append(tuple(bb))
  if tested%1000==0:print('nodes',tested,'leaves',leaves,'stack',len(stack),'seconds',round(time.time()-start,1),flush=True)
 if tested!=2*leaves-1 or worst is None or worst<=0:raise RuntimeError("incomplete certificate")
 print('nodes',tested,'leaves',leaves,'min_exact_gap',worst,flush=True)
 print('PASS',flush=True)
if __name__=='__main__':main()
