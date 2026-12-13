#!/usr/bin/env python3
"""Exact reserve grid and finite carry for z<=1, positive overhangs."""
from fractions import Fraction as F
from math import prod,factorial
from argparse import ArgumentParser
from concurrent.futures import ProcessPoolExecutor
from collections import defaultdict
from DenseOverhang113 import add,mul,scale,pol
from UnitOverhang113 import minprod

def cells(d,Q):
 err=F(1,Q)
 for i in range(d):
  for j in range(d):
   if i+j<d-2:continue # actual i+j>=q-1, floor sum may be d-2
   xlo=F(d-i-1,d);xhi=F(d-i,d);ylo=F(d-j-1,d);yhi=F(d-j,d)
   uvk=[(u,v,v) for v in range(j+1) for u in range(v+1)]
   uvk += [(u,u,j) for u in range(j,d)]
   for u,v,k in uvk:
    Ulo=F(u,d);Vlo=F(v,d);Uhi=F(u+1,d);Vhi=F(v+1,d)
    cu=max(Ulo,min(Uhi,F(2*i-d,d)));cv=max(Vlo,min(Vhi,F(2*j-d,d)))
    bu=(1+cu-F(i,d))/(1+cu)**2+(1+cv-F(j,d))/(1+cv)**2
    if bu<=1-F(4,3*Q):continue
    Alo=1+Ulo+Vlo-err;Ahi=1+Uhi+Vhi
    nlo=max(xlo+ylo,F(1,2)-F(4,3*Q))+Ulo+Vlo
    Blo=max(nlo/2,xlo+Ulo,ylo+Vlo,F(k,d))
    m=max(u,min(d-i-1+u,d-j-1+v))
    bases=[F(1) for _ in range(2*d+2)]
    for h in range(k):bases[h]*=(nlo+F(h,d))/Ahi
    bases[k]*=min(F(1),(nlo+F(k,d))/Ahi)
    for h in range(k+1,d):bases[h]*=1+nlo/F(h+1,d)
    for h in range(u):bases[h]*=(Blo+F(h,d))/Ahi
    bases[u]*=min(F(1),(Blo+F(u,d))/Ahi)
    for h in range(u+1,m):bases[h]*=1+Blo/F(h+1,d)
    for lo,hi,c in ((ylo,yhi,k),(xlo,xhi,u)):
     for h in range(c):
      low=min(Alo-hi-F(h+1,d),lo+F(h,d)-err)
      bases[h]*=max(F(1),low/F(h+1,d))
    yield (i,j,u,v,k,bases)

def mass_grid(d=16,Q=80):
 count=checks=0
 target=32*3**5
 worst=(None,None)
 for i,j,u,v,k,bs in cells(d,Q):
  count+=1
  if prod(bs)*Q**6<(Q+d)**6:
   print('growth fail',i,j,u,v,k,float(prod(bs)),flush=True);return False
  for q in range(Q,Q+d):
   val=prod(x**(((h+1)*q)//d-(h*q)//d) for h,x in enumerate(bs))
   if val<target*q**6:
    print('base fail',i,j,u,v,k,q,float(val/(target*q**6)),flush=True);return False
   checks+=1
 print('MASS GRID',d,Q,count,checks,flush=True)
 return True

def budget(q,x,y,u,v):
 p=x+u;r=y+v;a=q+u+v;P=q+u;R=q+v
 return a>=31 and 3*a*(p*q*R*(R+1)+r*q*P*(P+1))<=(3*a-4)*P*(P+1)*R*(R+1)

def reserve(q,x,y,u,v,fac,strong=False):
 p=x+u;r=y+v;A=q+u+v-1;N=p+q+r
 k=min(q-y,v);d=k+u+2
 M=minprod(A,y,k,fac)*minprod(A,x,u,fac)
 rhs=16*d*(A if strong else A-1)*A**(d+1)*(q+u)*(q+u+1)*fac(p)*fac(q)*fac(r)
 return fac(N)*p*q*M>=rhs

def numerator(q,x,y,u,v,Aeval,fac):
 p=x+u;r=y+v;a=q+u+v;P=q+u;R=q+v;N=p+q+r;k=min(q-y,v)
 f=fac(N);c=[f//(fac(p)*fac(q)*fac(r)),f//(fac(P+1)*fac(x-1)*fac(r)),
 f//(fac(p)*fac(R+1)*fac(y-1)),f//(fac(a+2)*fac(x-1)*fac(y-1))]
 A=Aeval;U=pol(A,x,u);V=pol(A,y,k);Up=pol(A,q,u);Vp=pol(A,R-k,k);WW=pol(A,R-k,k+u)
 K0=[A*A];K1=[-A*(A+1),A];K2=[(A+1)*(A+2),-(3*A+4),2]
 return add(scale(mul(mul(U,V),K0),c[0]),scale(mul(mul(Up,V),K1),c[1]),scale(mul(mul(U,Vp),K1),c[2]),scale(mul(WW,K2),c[3]))

def endpoint(q,x,y,u,v,fac):
 A=q+u+v-1;d=min(q-y,v)+u+2
 f=numerator(q,x,y,u,v,A,fac);assert len(f)==d+1 and f[-1]>=0,(q,x,y,u,v)
 if min(f[:-1])>=d*(A-1)*A**d:return 1
 terms=defaultdict(int)
 for b,c in enumerate(numerator(q,x,y,u,v,1,fac)):terms[b,0]=c
 for b in range(d,0,-1):
  for k in range(d-b+1):
   h,r=divmod(terms.pop((b,k),0),A);assert 0<=r<A
   terms[b-1,k]+=(A-1)*h;terms[b-1,k+1]+=h
 assert all(terms[0,k]>=0 for k in range(d+1)),('carry',q,x,y,u,v,dict(terms))
 return 2

def finite(q):
 facs=[factorial(n) for n in range(7*q+65)]
 def fac(n):return facs[n] if n<len(facs) else factorial(n)
 counts=[0,0,0,0];tail_mass=tail_budget=0
 def individual(x,y,u,v):
  if budget(q,x,y,u,v):counts[0]+=1
  elif u<q and reserve(q,x,y,u,v,fac):counts[1]+=1
  else:counts[1+endpoint(q,x,y,u,v,fac)]+=1
 for x in range(1,q):
  for y in range(1,min(q-1,q+1-x)+1):
   if x+y<3:continue # ribbons
   i=q-x;j=q-y;n0=x+y+1
   for u in range(max(1,3-x),q):
    for v in range(max(u,3-y),j):individual(x,y,u,v)
    for v in range(max(j,u,3-y),max(31-q-u,max(j,u,3-y),(q*q+u-1)//u)+1):
     A=q+u+v-1
     if budget(q,x,y,u,v):tail_budget+=1;break
     if 2*n0*A >= 5*(2*A+n0+1) and reserve(q,x,y,u,v,fac,True):tail_mass+=1;break
     individual(x,y,u,v)
    else:raise AssertionError(('tail did not close',q,x,y,u))
   # u>=q implies budget for a>=31; small widths handled directly.
   for u in range(q,31-q):
    for v in range(u,31-q-u):individual(x,y,u,v)
 return q,*counts,tail_mass,tail_budget
if __name__=='__main__':
 p=ArgumentParser();p.add_argument('--q',type=int,default=80);p.add_argument('--grid',type=int,default=16);p.add_argument('--workers',type=int,default=4);p.add_argument('--grid-only',action='store_true');p.add_argument('--skip-grid',action='store_true');a=p.parse_args()
 if not a.skip_grid:assert mass_grid(a.grid,a.q)
 if a.grid_only:raise SystemExit(0)
 with ProcessPoolExecutor(max_workers=a.workers) as pool:
  ans=[]
  for x in pool.map(finite,range(3,a.q)):
   ans.append(x);print('Q',*x,flush=True)
 print('FINITE TOTAL',*[sum(x[k] for x in ans) for k in range(1,7)],flush=True)
