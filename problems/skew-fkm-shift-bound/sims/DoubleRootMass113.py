#!/usr/bin/env python3
"""Exact quantitative conductor for all proper positive-overhang triples.
Rational grid with integer base inequalities and geometric propagation;
finite remainder including monotone infinite tails.
"""
from fractions import Fraction as F
from math import prod,factorial
from argparse import ArgumentParser
from concurrent.futures import ProcessPoolExecutor
from collections import defaultdict
from DenseOverhang113 import add,mul,scale,kernels,pol
from UnitOverhang113 import minprod

def cells(d,Q):
 step=F(1,d);err=F(1,Q)
 for i in range(d):
  for j in range(d):
   if i+j>=d:continue
   e=min(i,j);elo=F(e,d);ehi=F(e+1,d)
   zlo=max(F(0),F(d-i-j-2,d));zhi=F(d-i-j,d)
   xlo=F(d-i-1,d);xhi=F(d-i,d);ylo=F(d-j-1,d);yhi=F(d-j,d)
   # base v<=j: u<=v<=j; base v=u>=j.
   uvk=[(u,v,v) for v in range(j+1) for u in range(v+1)]
   uvk += [(u,u,j) for u in range(j,d)]
   for u,v,k in uvk:
    # q>=Q and p,q,r actual; discard cells where upper budget <= threshold.
    Ulo=F(u,d);Vlo=F(v,d);Uhi=F(u+1,d);Vhi=F(v+1,d)
    # alpha <= max_{c in cell} (1+c-i/d)/(1+c)^2;
    # derivative can change sign at 2i/d-1, so clamp optimum.
    cu=max(Ulo,min(Uhi,F(2*i-d,d)));cv=max(Vlo,min(Vhi,F(2*j-d,d)))
    bu=(1+cu-F(i,d))/(1+cu)**2+(1+cv-F(j,d))/(1+cv)**2
    if bu<=1-F(4,3*Q):continue
    Alo=1+Ulo+Vlo-err;Ahi=1+Uhi+Vhi
    nlo=1+Ulo+Vlo+zlo # (p+r)/q exactly.
    plo=xlo+Ulo;rlo=ylo+Vlo
    Blo=max(nlo/2,plo,rlo,F(k+u,d),F(e+v,d));m=max(e+u,k,min(d-i-1+u,d-j-1+v))
    slo=e+u;shi=slo+2
    bases=[F(1) for _ in range(2*d+2)]
    for h in range(k):bases[h]*=1+(zlo+F(h,d))/Ahi
    for h in range(k+1,d):bases[h]*=1+nlo/F(h+1,d)
    for h in range(slo):bases[h]*=(Blo+F(h,d))/Ahi
    for h in range(slo,shi):bases[h]*=min(F(1),(Blo+F(h,d))/Ahi)
    for h in range(shi,m):bases[h]*=1+Blo/F(h+1,d)
    # Improve raw min-product baselines L>=ell!, V>=k!, U>=(ell+u)!/ell!.
    for lo,hi,c,off in ((zlo,zhi,e,F(0)),(ylo,yhi,k,F(0)),(xlo,xhi,u,ehi)):
     for h in range(c):
      low=min(Alo-hi-F(h+1,d),lo+F(h,d)-err)
      bases[h]*=max(F(1),low/(off+F(h+1,d)))
    yield (i,j,u,v,k,bases)

def mass_grid(d=16,Q=80):
 count=checks=0
 target=32*3**6
 for i,j,u,v,k,bs in cells(d,Q):
  count+=1
  assert prod(bs)*Q**7>=(Q+d)**7,(i,j,u,v,k,'growth')
  for q in range(Q,Q+d):
   val=prod(x**(((h+1)*q)//d-(h*q)//d) for h,x in enumerate(bs))
   assert val>=target*q**7,(i,j,u,v,k,q)
   checks+=1
 assert Q*Q-34*Q-56>=0 and 2*Q+1>=34
 print('MASS GRID',d,Q,count,checks,flush=True)

def budget(z,i,j,u,v):
 q=z+i+j;p=z+j+u;r=z+i+v;a=q+u+v;P=q+u;R=q+v
 return 3*a*(p*q*R*(R+1)+r*q*P*(P+1))<=(3*a-4)*P*(P+1)*R*(R+1)

def reserve(z,i,j,u,v,fac,strong=False):
 q=z+i+j;x=z+j;y=z+i;p=x+u;r=y+v;A=q+u+v-1;N=p+q+r
 k=min(j,v);ell=min(i,j);d=k+ell+u+3
 M=minprod(A,z,ell,fac)*minprod(A,y,k,fac)*minprod(A,x,u,fac)
 rhs=16*d*(A if strong else A-1)*A**(d+1)*(q+u)*(q+u+1)*fac(p)*fac(q)*fac(r)
 return fac(N)*p*q*M>=rhs

def numerator(z,i,j,u,v,Aeval,fac):
 q=z+i+j;x=z+j;y=z+i;p=x+u;r=y+v;a=q+u+v;P=q+u;R=q+v;N=p+q+r
 k=min(j,v);ell=min(i,j);big=max(i,j)
 f=fac(N);c=[f//(fac(p)*fac(q)*fac(r)),f//(fac(P+1)*fac(x-1)*fac(r)),
  f//(fac(p)*fac(R+1)*fac(y-1)),f//(fac(a+2)*fac(q)*fac(z-2)),
  f//(fac(P+1)*fac(R+1)*fac(z-2)),f//(fac(a+2)*fac(x-1)*fac(y-1))]
 A=Aeval;U=pol(A,x,u);V=pol(A,y,k);Up=pol(A,q,u);Vp=pol(A,R-k,k);WW=pol(A,R-k,k+u)
 L=pol(A,z,ell);M=pol(A,z+big,ell);K0,K1,_,K3,K4,K5=kernels(A)
 H2=add(scale(mul(mul(U,V),K0),c[0]),scale(mul(mul(Up,V),K1),c[1]),
  scale(mul(mul(U,Vp),K1),c[2]),scale(mul(WW,K5),c[5]))
 H3=add(scale(mul(WW,K3),c[3]),scale(mul(mul(Up,Vp),K4),c[4]))
 return add(mul(L,H2),mul(M,H3))

def endpoint(z,i,j,u,v,fac):
 A=z+i+j+u+v-1;d=min(i,j)+min(j,v)+u+3
 f=numerator(z,i,j,u,v,A,fac);assert len(f)==d+1 and f[-1]>=0,(z,i,j,u,v)
 if min(f[:-1])>=d*(A-1)*A**d:return 1
 terms=defaultdict(int)
 for b,c in enumerate(numerator(z,i,j,u,v,1,fac)):terms[b,0]=c
 for b in range(d,0,-1):
  for k in range(d-b+1):
   h,r=divmod(terms.pop((b,k),0),A);assert 0<=r<A
   terms[b-1,k]+=(A-1)*h;terms[b-1,k+1]+=h
 assert all(terms[0,k]>=0 for k in range(d+1)),(z,i,j,u,v)
 return 2

def finite(q):
 facs=[factorial(n) for n in range(7*q+10)]
 def fac(n):return facs[n] if n<len(facs) else factorial(n)
 counts=[0,0,0,0];tail_mass=tail_budget=0
 def individual(z,i,j,u,v):
  if budget(z,i,j,u,v):counts[0]+=1
  elif reserve(z,i,j,u,v,fac):counts[1]+=1
  else:counts[1+endpoint(z,i,j,u,v,fac)]+=1
 for z in range(2,q-1):
  for i in range(1,q-z):
   j=q-z-i;ell=min(i,j);n0=q+z+1
   for u in range(2,q):
    for v in range(u,j):individual(z,i,j,u,v)
    for v in range(max(j,u),max(max(j,u),(q*q+u-1)//u)+1):
     A=q+u+v-1
     if budget(z,i,j,u,v):tail_budget+=1;break
     if 2*n0*A >= (ell+6)*(2*A+n0+1) and reserve(z,i,j,u,v,fac,True):tail_mass+=1;break
     individual(z,i,j,u,v)
    else:raise AssertionError(('tail did not close',q,z,i,j,u))
 return q,*counts,tail_mass,tail_budget
if __name__=='__main__':
 p=ArgumentParser();p.add_argument('--q',type=int,default=80);p.add_argument('--workers',type=int,default=2);p.add_argument('--grid-only',action='store_true');p.add_argument('--skip-grid',action='store_true');a=p.parse_args()
 if not a.skip_grid:mass_grid()
 if a.grid_only:raise SystemExit(0)
 with ProcessPoolExecutor(max_workers=a.workers) as pool:
  ans=[]
  for x in pool.map(finite,range(4,a.q)):
   ans.append(x);print('Q',*x,flush=True)
 print('FINITE TOTAL',*[sum(x[k] for x in ans) for k in range(1,7)],flush=True)
