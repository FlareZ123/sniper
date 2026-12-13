from fractions import Fraction as F
from math import comb
from functools import lru_cache
from pathlib import Path
import subprocess,sys
from SigmaSubcubic105 import exp_upper
from SigmaOrdinaryEight105 import N,floorroot

class Impossible(Exception):pass

@lru_cache(None)
def PU(p,n,b):
 if p<2:return 0,0
 if p==2:return 2,2**(n//4)
 m=n+b//2
 L=F(p**n)*F(p-1,p)**m
 U=F(p**(3*n))*F(N(p,2),p**2)**(n-b)*F(N(p,3),p**3)**b
 lo=-(-L.numerator//L.denominator);hi=floorroot(U.numerator//U.denominator,6)
 d=p*(p-1);lo=(lo+d-1)//d*d;hi=hi//d*d
 if lo>hi:raise Impossible()
 return lo,hi

def gain(p,C):
 z=F(0);j=C.bit_count();X=C
 while True:
  for S in range(16):
   paths=[(i,k) for i in range(2) for k in range(2) if X>>(2*i+k)&1 and S>>i&1 and S>>(2+k)&1]
   if not paths:continue
   caps=[]
   for i,l in paths:
    c=F(1)
    for a,b in paths:
     if (a,b)==(i,l):continue
     if a==i or b==l:c+=F(1,p-2)
     else:
      first=2 if (X>>(2*a+l)&1 or X>>(2*i+b)&1) else 3
      c+=F(1,(p-first)*(p-2))
    caps.append(c)
   J=max(sum(1/c for c in caps),sum(F(3,2)-c/2 for c in caps) if max(caps)<=3 else F(0))/(p-1)**2
   x=J/(p-1);a=S.bit_count()+X.bit_count();N=4+j;z+=(x-x*x/2)/((N+1)*comb(N,a))
  if X==0:break
  X=(X-1)&C
 return 1+z+z*z/2

def roots(x,k,D,ceil):
 a=x*D**k;z=floorroot(a.numerator//a.denominator,k)
 if ceil and F(z,D)**k<x:z+=1
 return F(z,D)

def params(p,exe):
 out={};w={};D=10**6;y=(p-1)*D
 table=subprocess.check_output([sys.executable,str(Path(__file__).with_name('SigmaDegree3CoverTable105.py')),str(p)])
 data=subprocess.check_output([exe],input=table).decode()
 for line in data.splitlines():
  a=line.split()
  if a[0]=='C':C,j=map(int,a[1:]);assert j==C.bit_count();out[C]=F(0);w[C]=F(0)
  else:
   n,k,m,z=map(int,a);out[C]+=F(z,6*y**3*(n+1)*comb(n,k));w[C]+=F(m,(n+1)*comb(n,k))
 assert list(out)==[0,1,3,6,7,15] and set(w.values())=={F(1)}
 U={C:exp_upper(k) for C,k in out.items()};u0=roots(U[0],1,D,True)
 g=min(roots(gain(p,C),C.bit_count(),D,False) for C in U if C and C!=15)
 f=max(roots(U[C]/u0,C.bit_count(),D,True) for C in U if C and C!=15)
 return g,u0,f

P={}

@lru_cache(None)
def PUC(p,n,b,I,k):
 if n==0:lo=hi=1
 else:lo,hi=PU(p,n,b)
 factor=(p*(p-1)**3+3*p*(p-1)*(p-2)**3+p*(p-1)*(p-2)*(p-3)**3)**k
 if p not in P or n==0:return lo*factor,hi*factor
 g,u0,f=P[p];m=n+b//2;base=F(p**n)*F(p-1,p)**m
 L=base*g**I;U=base*u0**m*f**I;d=p*(p-1)
 lo=max(lo,-(-L.numerator//(L.denominator*d))*d);hi=min(hi,U.numerator//(U.denominator*d)*d)
 if lo>hi:raise Impossible()
 return lo*factor,hi*factor
@lru_cache(None)
def B(p,n,b,I,k):
 if p<2:return 0,0
 lo=0;hi=None;l=0;u=0
 for j in range(p-1):
  c=comb(p,j);a,bnd=PUC(p-j,n,b,I,k)
  l+=c*(a if j%2==0 else -bnd);u+=c*(bnd if j%2==0 else -a)
  if j%2==0:hi=u if hi is None else min(hi,u)
  else:lo=max(lo,l)
 return max(0,lo,l),max(0,min(hi,u))

if __name__=='__main__':
 P={p:params(p,sys.argv[1]) for p in range(4,13)}
 print('parameters',[(p,tuple(float(x) for x in a)) for p,a in P.items()],flush=True)
 for q in range(9,12):
  count=0;nmax=q+1
  while 2*q*(q+1)*(q-1)**nmax>q**nmax:nmax+=1
  for n in range(17,nmax):
   for k in range(n//6+1):
    nn=n-6*k
    if nn in (1,2,3):continue
    for b in range(0,nn+1,2):
     for I in range(0,2*nn+2*b+1,4):
      try:x=B(q,nn,b,I,k)[0];a=B(q-1,nn,b,I,k)[1];c=B(q+1,nn,b,I,k)[1];count+=1
      except Impossible:continue
      assert (q+1)*x*x>=q*a*c,(q,n,k,b,I)
  print(q,'cutoff',nmax,'profiles',count,'PASS',flush=True)
