#!/usr/bin/env python3
"""One positive overhang, z<=1: exact signs and finite mass/conductor."""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from itertools import permutations
from concurrent.futures import ProcessPoolExecutor
from argparse import ArgumentParser
from math import prod,factorial
from DoubleRootSigns113 import times,sc,pm
from DenseOverhang113 import add
from NonTripleMass113 import reserve,budget,endpoint

def params(case):
 Rg,X,Y,W,Z=ring('X,Y,W,Z',ZZ)
 if isinstance(case,int):
  if case==1:
   v=1+X;x=v+Y;y=1+W;c=Z;k=v;w=x+c
  elif case==2:
   x=1+X;v=x+1+Y;c=v-x+W;y=1+Z;k=v;w=x+c
  elif case==3:
   x=1+X;c=Y;v=x+c+W;y=1+Z;k=x+c;w=v
  q=x+y+c;i=y+c;j=x+c
 else:
  vals={case[0]:X+1,case[1]:X+Y+1,case[2]:X+Y+W+1}
  i,j,v=map(vals.get,'ijv');q=i+j+1;x=q-i;y=q-j
  if case.index('j')<case.index('v'):k,w=j,v
  else:k,w=v,j
 return Rg,q,x,y,i,j,v,k,w

def cert(case):
 Rg,q,x,y,i,j,v,k,w=params(case)
 p=x;r=y+v;A=q+v-1;a=A+1;R=q+v
 Y0=[A+1,-1];Z0=[A+2,-2]
 S0=(16,A,A);S1=(4*A-1,4*A+1)
 dv=(R-k,2*y+k-1,2*R-k-1)
 denv=prod(dv);v0=times(k-1,*dv[1:]);Hv=[v0,denv];Jv=[v0+times(4,A,k,w,R-k),denv]
 # alpha=x/(q+1), beta=r*q/[R(R+1)], gamma=x*q*r/[R(R+1)(R+2)]
 # common denominator 16A² * dv * (q+1)*R*(R+1)*(R+2).
 R1=(R,R+1,R+2)
 H=add(sc(Jv,*S1,q+1,*R1,A,A),sc(pm(Jv,Y0),-1,*S1,x,*R1,A),sc(pm(Hv,Y0),-1,*S0,r,q,q+1,R+2,A),sc(pm(Hv,Y0,Z0),*S0,x,q,r,q+1))
 failed=[]
 for m,f in enumerate(H):
  if f and min(f.values())<0:
   neg=[(t,c) for t,c in f.items() if c<0];print('FAIL',case,m,len(neg),'of',len(f),'const',f.get((0,0,0,0),0),neg[:5],flush=True);failed.append(m)
 print('CONE',case,len(H),sum(len(f) for f in H),'fails',failed,flush=True)
 return len(H),sum(len(f) for f in H),len(failed)

def finite(q):
 facs=[factorial(n) for n in range(7*q+65)]
 def fac(n):return facs[n] if n<len(facs) else factorial(n)
 counts=[0,0,0,0];tail_mass=tail_budget=0
 def individual(x,y,v):
  if budget(q,x,y,0,v):counts[0]+=1
  elif reserve(q,x,y,0,v,fac):counts[1]+=1
  else:counts[1+endpoint(q,x,y,0,v,fac)]+=1
 for x in range(3,q):
  for y in range(1,min(q-1,q+1-x)+1):
   j=q-y;n0=x+y+1
   for v in range(max(1,3-y),j):individual(x,y,v)
   for v in range(max(j,1,3-y),max(31-q,q*q)+1):
    A=q+v-1
    if budget(q,x,y,0,v):tail_budget+=1;break
    if 2*n0*A >= 5*(2*A+n0+1) and reserve(q,x,y,0,v,fac,True):tail_mass+=1;break
    individual(x,y,v)
   else:raise AssertionError(('tail did not close',q,x,y))
 return q,*counts,tail_mass,tail_budget
if __name__=='__main__':
 ap=ArgumentParser();ap.add_argument('--q',type=int,default=80);ap.add_argument('--workers',type=int,default=4);ap.add_argument('--sign-only',action='store_true');ap.add_argument('--skip-sign',action='store_true');a=ap.parse_args()
 if not a.skip_sign:
  cs=list(range(1,4))+list(permutations('ijv'))
  with ProcessPoolExecutor(max_workers=a.workers) as pool:ans=list(pool.map(cert,cs))
  print('SIGN TOTAL',len(ans),*[sum(x[k] for x in ans) for k in range(3)],flush=True);assert all(x[-1]==0 for x in ans)
 if a.sign_only:raise SystemExit(0)
 with ProcessPoolExecutor(max_workers=a.workers) as pool:ans=list(pool.map(finite,range(3,a.q)))
 print('FINITE TOTAL',*[sum(x[k] for x in ans) for k in range(1,7)],flush=True)
