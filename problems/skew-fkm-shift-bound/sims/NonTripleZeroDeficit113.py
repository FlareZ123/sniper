#!/usr/bin/env python3
"""Zero middle-row deficit boundaries of the four-term determinant."""
from sympy.polys.rings import ring
from sympy.polys.domains import ZZ
from argparse import ArgumentParser
from math import prod,factorial
from concurrent.futures import ProcessPoolExecutor
from DoubleRootSigns113 import times,sc,pm
from DenseOverhang113 import add
from NonTripleMass113 import reserve,budget,endpoint
from UnitOverhang113 import minprod

def signs_j0():
 Rg,X,Y,W=ring('X,Y,W',ZZ)
 u=2+X;i=u+Y;v=u+W;q=i+1;x=1;y=q;p=1+u;r=q+v;A=q+u+v-1;a=A+1;P=q+u;R=q+v;n=u-1
 Y0=[A+1,-1];Z0=[A+2,-2];S0=(16,A,A);S1=(4*A-1,4*A+1)
 du=(q,2*x+u-1,2*q+u-1);denu=prod(du);u0=times(u+v-1,*du[1:]);Hu=[u0,denu];Ju=[u0+times(4,A,u,i,q),denu]
 Pa=(P,P+1);Ra=(R+1,);Ga=(a,a+1,a+2)
 # alpha=pq/[P(P+1)], beta=q/(R+1), gamma=pqR/[a(a+1)(a+2)]
 K=add(sc(Ju,*S1,*Pa,*Ra,*Ga,A,A),sc(pm(Ju,Y0),-1,*S1,*Pa,*Ga,q,A),sc(pm(Hu,Y0),-1,*S0,*Ra,*Ga,p,q,A))
 C=sc(pm([0,1],Y0,Z0),*du,*S0,*Pa,*Ra,p,q,r)
 K=(K+[Rg.zero]*4)[:4];C=(C+[Rg.zero]*4)[:4];T=add(K,C)
 h=(q+1)*R;nn=A*(v-1)*n;nmnum=v;nmden=q+u-1
 tests=[T[0]]
 # C has positive degrees 1,3 and negative degree 2.
 assert all(c>=0 for c in C[1].values()) and all(c<=0 for c in C[2].values()) and all(c>=0 for c in C[3].values())
 for m in range(1,4):
  G=times(T[m],h)-times(C[3],nn) if m==2 else times(T[m],h)
  tests.append(G)
  if m==1:tests.append(times(times(T[0],h)-times(C[1],nn),nmden)+times(G,nmnum))
 for i,f in enumerate(tests):
  if f and min(f.values())<0:
   print('FAIL j0',i,len([c for c in f.values() if c<0]),[(t,c) for t,c in f.items() if c<0][:3],flush=True);return False
 print('J0 SIGNS',len(tests),sum(len(f) for f in tests),flush=True);return True

def reserve_j0(q,u,v,fac,strong=False):
 p=1+u;r=q+v;A=q+u+v-1;N=p+q+r;d=u+2
 M=minprod(A,1,u,fac)
 rhs=16*d*(A if strong else A-1)*A**(d+1)*(q+v+1)*fac(p)*fac(q)*fac(r)
 return fac(N)*q*M>=rhs

def finite(q):
 facs=[factorial(n) for n in range(7*q+65)]
 def fac(n):return facs[n] if n<len(facs) else factorial(n)
 counts=[0,0,0,0];tail_mass=tail_budget=0
 for j0 in (False,True):
  x,y=(1,q) if j0 else (q,1);j=q-y;n0=q+2
  def res(u,v,strong=False):return reserve_j0(q,u,v,fac,strong) if j0 else reserve(q,x,y,u,v,fac,strong)
  def individual(u,v):
   if budget(q,x,y,u,v):counts[0]+=1
   elif u<q and res(u,v):counts[1]+=1
   else:counts[1+endpoint(q,x,y,u,v,fac)]+=1
  for u in range(2 if j0 else 1,q):
   for v in range(max(u,3-y),j):individual(u,v)
   for v in range(max(j,u,3-y),max(31-q,q*q+31)+1):
    A=q+u+v-1
    if budget(q,x,y,u,v):tail_budget+=1;break
    if 2*n0*A >= (7 if j0 else 5)*(2*A+n0+1) and res(u,v,True):tail_mass+=1;break
    individual(u,v)
   else:raise AssertionError(('tail did not close',q,x,y,u))
  for u in range(q,31-q):
   for v in range(u,31-q-u):individual(u,v)
 return q,*counts,tail_mass,tail_budget
if __name__=='__main__':
 ap=ArgumentParser();ap.add_argument('--q',type=int,default=80);ap.add_argument('--workers',type=int,default=4);ap.add_argument('--sign-only',action='store_true');a=ap.parse_args()
 assert signs_j0()
 if a.sign_only:raise SystemExit(0)
 with ProcessPoolExecutor(max_workers=a.workers) as pool:ans=list(pool.map(finite,range(3,a.q)))
 print('FINITE TOTAL',*[sum(x[k] for x in ans) for k in range(1,7)],flush=True)
