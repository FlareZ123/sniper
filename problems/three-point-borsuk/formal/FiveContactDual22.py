#!/usr/bin/env python3
"""Exact adaptive LP-dual certificate for the five-contact ball cover.
SciPy/HiGHS proposes multipliers; integer residual arithmetic certifies every leaf.
No reliance on floating-point optimality or feasibility status.
"""
from fractions import Fraction as F
from itertools import combinations
from math import lcm
import numpy as np
from scipy.optimize import linprog
import time
E=list(combinations(range(5),2)); n=17
A=[];R=[]
def row():return [0]*n
def add(r,b):A.append(r);R.append(b)
# g0..9,a10..14,y15,z16; z<=173/200, T<=1/3 and T<=29delta/10.
r=row();r[:10]=[-2]*10;add(r,5)
r=row();r[:10]=[6]*10;add(r,-14)
r=row();r[:10]=[80]*10;r[16]=-522;add(r,-635)
for e in E:
 r=row();r[:10]=[-2*int(set(f).isdisjoint(e)) for f in E];r[16]=-9;add(r,-6)
 r=row();r[:10]=[14*int(set(f).isdisjoint(e))-24 for f in E];r[16]=-300;add(r,-198)
for i in range(5):
 r=row();r[:10]=[-int(i not in e) for e in E];r[16]=-9;add(r,-6)
for k in range(10):
 r=row();r[k]=-1;r[16]=-2;add(r,-1)
W=[(a,b,10-a-b,10) for a in range(1,9) for b in range(1,10-a)]+[(1,1,1,3)]
for I in combinations(range(5),3):
 for w in W:
  d=w[3];r=row();r[16]=-d*d
  for j,k in combinations(range(3),2):r[E.index((I[j],I[k]))]=-2*w[j]*w[k]
  add(r,-d*d+sum(q*q for q in w[:3]))
for i in range(10,14):
 r=row();r[i]=1;r[i+1]=-1;add(r,0)
r=row();r[14]=-1;add(r,0)
r=row();r[14]=60;r[15]=-100;r[16]=100;add(r,9)
# Sorted weighted-mean constraints using maximal cumulative masses.
for sign,weights in [(1,[133,117,110,70,70]),(-1,[70,70,110,117,133])]:
 r=row();r[10:15]=[sign*w for w in weights];add(r,0)
# Conditional average other contacts, t>=7/43, alpha<=beta.
for a,b,c,d in W+[(3,3,1,7),(9,9,2,20),(1,1,0,2)]:
 if a>b:continue
 r=row();r[10]=-86*a*b+14*a*c;r[15]=43*a*(d-a);r[16]=-43*d*d
 add(r,-43*b*(d-b)-43*c*(d-c)-14*b*c)
# Tangent bounds |sum a| <= T/(2p)+p*y/2, p=k/5.
for k in [1,2,3,4]:
 for sign in [-1,1]:
  r=row();r[:10]=[-50]*10;r[10:15]=[10*k*sign]*5;r[15]=-k*k;add(r,125)
for k,(i,j) in enumerate(E):
 for a,b,c,d in W:
  r=row();r[10+i]=-2*a*b;r[10+j]=-2*a*c;r[k]=-2*b*c;r[15]=a*(d-a);r[16]=-d*d;add(r,-b*(d-b)-c*(d-c))
AA=np.array(A,dtype=float);RR=np.array(R,dtype=float)
# scale LP rows numerically; undo scaling when rationalizing multipliers
scale=np.maximum(1,np.max(np.abs(AA),axis=1));NA=AA/scale[:,None];NR=RR/scale
base=[(F(-1),F(1))]*15+[(F(0),F(1)),(F(5,6),F(173,200))]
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
# Rational scaled Helmert columns, basis of 1-perp, squared norms in [24/25,27/25].
B=[(F(7,10),F(2,5),F(3,10),F(2,9)),(-F(7,10),F(2,5),F(3,10),F(2,9)),(F(0),-F(4,5),F(3,10),F(2,9)),(F(0),F(0),-F(9,10),F(2,9)),(F(0),F(0),F(0),-F(8,9))]
def obj(q):
 c=[sum(s*x for s,x in zip(v,q)) for v in B]
 return [2*c[i]*c[j] for i,j in E]+[-2*x for x in c]+[F(1),F(0)],sum(x*x for x in c)
def lower(q):
 cf,c0=obj(q);fl=[(float(a),float(b)) for a,b in base]
 r=linprog([float(c) for c in cf],A_ub=NA,b_ub=NR,bounds=fl,method='highs')
 if r.success:
  return exact_bound(cf,c0,r.ineqlin.marginals,base)
 return None

def main():
 start=time.time();stack=[((F(-13,10),F(13,10)),)*4]
 tested=leaves=0;worst=None
 while stack:
  box=stack.pop();tested+=1
  mid=[(a+b)/2 for a,b in box];half=[(b-a)/2 for a,b in box]
  error=6*sum(t*t for t in half)
  bd=lower(mid)
  if bd is not None and bd>error:
   leaves+=1;gap=bd-error
   if worst is None or gap<worst:worst=gap
  else:
   j=max(range(4),key=lambda j:half[j]**2)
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
