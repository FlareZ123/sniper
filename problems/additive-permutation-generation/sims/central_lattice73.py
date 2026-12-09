#!/usr/bin/env python3
"""Exact rational certificate for A73's degree-24 central product potential.
All acceptance uses integers/Fraction; floating output is diagnostic only.
Chebyshev coefficients are rational data, not a floating-point root assumption.
"""
from fractions import Fraction as F
from math import comb, factorial, lcm
from decimal import Decimal, localcontext
from functools import lru_cache

DEN=10**17
CHEB=[115771211495415472,47867922545021320,-2076396531968578,
 -4140603038605048,-482965581942410,217082553930018,68766190372905,
 -2770440005752,-5112935294207,-768967964484,208300392819,95369238140,
 3324015420,-6278197831,-1411625969,185098878,134480170,12365848,
 -7192768,-2280997,79196,181223,28989,-7770,-3507]

def add(p,q):
 return [(p[i] if i<len(p) else 0)+(q[i] if i<len(q) else 0)
         for i in range(max(len(p),len(q)))]
def mul(p,q):
 a=[0]*(len(p)+len(q)-1)
 for i,v in enumerate(p):
  for j,w in enumerate(q): a[i+j]+=v*w
 return a
def scale(p,c): return [c*a for a in p]
def der(p): return [i*p[i] for i in range(1,len(p))]
def shifted_cheb(c):
 prev,cur=[1],[-1,2]
 p=add(scale(prev,c[0]),scale(cur,c[1]))
 for k in range(2,len(c)):
  prev,cur=cur,add(mul([-2,4],cur),scale(prev,-1))
  p=add(p,scale(cur,c[k]))
 return p

def mass_poly(a,den):
 """Numerator and denominator of the product marginal polynomial."""
 d=len(a)-1; fac=factorial(2*d+1); C=[0]*(2*d+2)
 for i,ai in enumerate(a):
  for j,aj in enumerate(a):
   t=ai*aj
   C[i+j+1]+=t*factorial(i)*factorial(j)*(fac//factorial(i+j+1))
   for k in range(j+1):
    z=2*t*comb(j,k)*(fac//(i+k+1))
    for ell in range(i+k+2):
     C[j-k+ell]+=z*comb(i+k+1,ell)*(-1)**ell
 den=2*fac*den**3
 return mul(a,C),den

def residual(a):
 m,den=mass_poly(a,DEN);m[0]-=den
 return m,den

def bern_bounds(p,den,depth=4):
 """Exact Bernstein bounds by integer de Casteljau subdivision."""
 d=len(p)-1; L=lcm(*(comb(d,j) for j in range(d+1)))
 b=[sum(p[j]*comb(i,j)*(L//comb(d,j)) for j in range(i+1)) for i in range(d+1)]
 den*=L; parts=[b]
 for _ in range(depth):
  new=[]
  for v in parts:
   a=v[:];left=[];right=[]
   for k in range(d+1):
    left.append(a[0]<<(d-k));right.append(a[-1]<<(d-k))
    a=[x+y for x,y in zip(a,a[1:])]
   new.extend((left,right[::-1]))
  parts=new;den<<=d
 return F(min(min(b) for b in parts),den),F(max(max(b) for b in parts),den)

def integral(p,den): return sum((F(v,den*(i+1)) for i,v in enumerate(p)),F(0))
def integral_log(a,terms=96):
 """Enclose integral log a via log(4/3)+log(1+b), b=3a/4-1."""
 b=scale(a,3); b[0]-=4*DEN; bd=4*DEN
 lo,hi=bern_bounds(b,bd);assert -F(1,2)<lo<=hi<F(1,2)
 deg=len(b)-1; L=lcm(*range(1,deg*terms+2)); J=lcm(*range(1,terms+1))
 p=[1];acc=0
 # Common denominator of integrated Taylor polynomial.
 for k in range(1,terms+1):
  p=mul(p,b)
  integ=sum(v*(L//(i+1)) for i,v in enumerate(p))
  acc+=(-1)**(k+1)*integ*(J//k)*bd**(terms-k)
 s=F(acc,J*L*bd**terms)
 u=F(1,7);at=sum((2*u**(2*j+1)/(2*j+1) for j in range(64)),F(0))
 err=F(1,2**terms*(terms+1));at_err=2*u**129/(129*(1-u*u))
 return s+at-err,s+at+err+at_err

def trace_bounds(a,R):
 # S(a) is the integrated product marginal of a^2.
 s,sd=mass_poly(mul(a,a),DEN**2)
 S=integral(s,sd)
 # Reflection trace: integral over positive u,t of u*a(u(1+t)/2)^2
 # *a(u(1-t)/2)^2*a(u)*a(ut). Monotonicity of a gives interval bounds.
 M=64;K=2*M*M;d=len(a)-1;D=DEN*K**d
 @lru_cache(None)
 def v(k):return sum(p*k**i*K**(d-i) for i,p in enumerate(a))
 lo=hi=0
 for i in range(M):
  for j in range(M):
   xlo=i*(M+j);xhi=(i+1)*(M+j+1)
   ylo=i*(M-j-1);yhi=(i+1)*(M-j)
   ulo=2*M*i;uhi=2*M*(i+1)
   wlo=2*i*j;whi=2*(i+1)*(j+1)
   lo+=i*v(xlo)**2*v(ylo)**2*v(ulo)*v(wlo)
   hi+=(i+1)*v(xhi)**2*v(yhi)**2*v(uhi)*v(whi)
 Tlo,Thi=F(lo,D**6*M**3),F(hi,D**6*M**3)
 assert F(1503,1000)<S*(1-6*R) and S/(1-6*R)<F(1504,1000)
 assert F(690,1000)<Tlo*(1-6*R) and Thi/(1-6*R)<F(760,1000)
 assert (F(1504,1000)+F(760,1000))/2-1<F(2,5)**2
 assert (F(1504,1000)-F(690,1000))/2-F(1,4)<F(2,5)**2
 print('S enclosure',show(S*(1-6*R)),show(S/(1-6*R)))
 print('T enclosure',show(Tlo*(1-6*R)),show(Thi/(1-6*R)))

def show(x):
 with localcontext() as c:
  c.prec=55
  return str(Decimal(x.numerator)/Decimal(x.denominator))

def main():
 a=shifted_cheb(CHEB);m,md=residual(a)
 alo,ahi=bern_bounds(a,DEN);print('a bounds',show(alo),show(ahi))
 assert F(693,1000)<alo<=ahi<F(19,12)
 lo,hi=bern_bounds(m,md);e=max(-lo,hi);print('max residual',show(e))
 dlo,dhi=bern_bounds(der(m),md);ed=max(-dlo,dhi);print('max residual derivative',show(ed))
 d=der(a)+[0]
 assert bern_bounds(add(scale(d,50),scale(a,-1)),DEN)[0]>0
 assert bern_bounds(add(scale(a,6),scale(d,-5)),DEN)[0]>0
 # b_a(x)=a(1)a(x)a(1-x)/2
 rev=[sum(a[j]*comb(j,i)*(-1)**i for j in range(i,len(a))) for i in range(len(a))]
 assert bern_bounds(scale(mul(a,rev),sum(a)),2*DEN**3)[1]<F(11,10)
 # Deliberately round error bounds upwards to small rationals for the analytic proof.
 eps=F(1,10**14);epsd=F(2,10**12);R=F(3,10**13);gamma=F(4,25)
 assert e<eps and ed<epsd
 assert F(693,1000)*(1-R)>F(69,100)
 assert F(19,12)/(1-R)<F(8,5)
 assert F(69,100)**3/2>gamma
 assert 4*(1+eps)<F(201,100)**2
 assert (1+2*F(201,100)/gamma)/(1-eps)<27
 assert 27*(eps+(1+eps)*F(9,2)*R*R/(1-3*R))<R
 assert 27*3*(1+eps)*(1/(1-3*R)-1)<F(1,4)
 # Derivative correction: Id+K_alpha has inverse sup norm <14.
 assert F(8,5)**3<F(203,100)**2
 assert 1+F(203,100)/gamma<14
 delta=3*R/(1-3*R)
 derr=14*(epsd+eps*F(6,5)+delta*(F(11,10)+(1+eps)*F(6,5)))
 assert derr<F(1,10**10)
 u1=F(sum(d),sum(a));print('u1 polynomial',show(u1),'derivative correction',show(derr))
 assert F(251681706,10**10)<u1-derr and u1+derr<F(251681708,10**10)
 # Dual objective; gap <= 3||m-1||_2^2/(2 gamma exp(-3R)).
 # Use the exact integrated squared residual, not the supremum estimate.
 Llo,Lhi=integral_log(a)
 meanres=integral(m,md)
 gap=3*integral(mul(m,m),md*md)/(2*gamma*(1-3*R))
 Elo=3*Llo-meanres; Ehi=3*Lhi-meanres+gap
 print('E lower',show(Elo));print('E upper',show(Ehi));print('gap upper',show(gap))
 # fixed decimal interval verified below after certificate design
 assert F(35736409790390861702675502805,10**29)<Elo<Ehi<F(35736409790390861702675502815,10**29)
 trace_bounds(a,R)
 print('PASS all exact rational bounds')
if __name__=='__main__': main()
