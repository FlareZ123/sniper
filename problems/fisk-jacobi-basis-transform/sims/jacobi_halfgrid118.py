"""Exact sufficient certificate for diagonal half-integer Jacobi points."""
from fractions import Fraction as F
from math import comb,factorial,lcm,isqrt
import sympy as S
import sys
from functools import lru_cache

s=S.symbols('s',positive=True);u,v=S.symbols('u v');z=S.symbols('z',positive=True)
def diff(f): return S.expand(S.diff(f,s)-v*S.diff(f,u)+(u-v/s)*S.diff(f,v))
@lru_cache(None)
def mat(r):
 J=[u,v]
 for j in range(1,2*r+1):J.append(S.expand(2*j/s*J[-1]-J[-2]))
 h=u*J[2*r+1]/s**(2*r+1)
 for k in range(r+1,2*r+2):h=S.expand(s/2*diff(h)+k*h)
 Q=S.expand((-1)**r*s**(2*r)*h)
 M=S.hessian(Q,(u,v))/2
 def toz(a):return S.factor(a.subs(s,S.sqrt(z)))
 return toz(M[0,0]),toz(M[0,1]/s),toz(M[1,1])

def rat(x):return F(int(S.numer(x)),int(S.denom(x)))
def positive_from(expr,Z):
 n,d=S.fraction(S.factor(expr));n=S.Poly(n,z).shift(Z);d=S.Poly(d,z).shift(Z)
 return min(n.all_coeffs())>=0 and n.eval(0)>0 and min(d.all_coeffs())>=0 and d.eval(0)>0

def bessel_interval(nu,x,N):
 term=(x/2)**nu/factorial(nu);total=term
 for j in range(1,N+1):
  term=-term*x*x/F(4*j*(j+nu));total+=term
 assert N%2==0 and x*x < 4*(N+1)*(N+1+nu)
 return total-term*x*x/F(4*(N+1)*(N+1+nu)),total

def sq_bounds(a):
 l,h=a
 return (F(0) if l<=0<=h else min(l*l,h*h),max(l*l,h*h))
def mul_bounds(a,b):
 p=[x*y for x in a for y in b];return min(p),max(p)
def add_bounds(a,b):return a[0]+b[0],a[1]+b[1]
def neg_bounds(a):return -a[1],-a[0]
def sign(a):
 assert a[0]>0 or a[1]<0,('indeterminate sign',a)
 return 1 if a[0]>0 else -1

def sqrt_bounds(x,den=10**30):
 assert x>0
 n=isqrt((x.numerator*den*den)//x.denominator)
 return F(n,den),F(n+1,den)

class IntPoly:
 def __init__(self,p):
  self.D=lcm(*(c.denominator for c in p));self.p=[int(c*self.D) for c in p];self.d=len(p)-1
  self.comb=[[comb(i,k) for k in range(i+1)] for i in range(self.d+1)]
  self.L=lcm(*self.comb[-1]);self.W=[self.L//b for b in self.comb[-1]]
 def value(self,x):
  y=0
  for a in reversed(self.p):y=y*x+a
  return F(y,self.D)
 def bounds(self,l,h):
  d=self.d;p=self.p;C=self.comb;W=self.W;lp=[1];hp=[1]
  for i in range(d):lp.append(lp[-1]*l);hp.append(hp[-1]*(h-l))
  a=[sum(p[j]*C[j][k]*lp[j-k] for j in range(k,d+1))*hp[k]*W[k] for k in range(d+1)]
  b=[sum(C[i][k]*a[k] for k in range(i+1)) for i in range(d+1)]
  return F(min(b),self.D*self.L),F(max(b),self.D*self.L)

def wp(r,N,g):
 c=F((-1)**r,2**(2*r+1)*factorial(r)*g**(2*(r+1)));p=[F(0)]*(r+1)
 for j in range(N+1):
  p.append(c)
  c=-c*F(2*j+2*r+3,2*g*g*(j+1)**2*(j+2*r+2))
 return IntPoly(p)

QUADS={(1,1):0,(-1,1):1,(-1,-1):2,(1,-1):3}

def certify(r,s0,g=4):
 A,Bt,C=mat(r);B2=z*Bt**2;T=S.factor(A+C);R2=S.factor((A-C)**2/4+B2);det=S.factor(A*C-B2)
 p=S.factor(S.diff(R2,z));q=S.factor(p*p-S.diff(T,z)**2*R2);Z=s0*s0
 bv=rat(Bt.subs(z,Z))*s0;bs=1 if bv>0 else -1
 assert positive_from(-det,Z) and positive_from(p,Z) and positive_from(q,Z) and positive_from(bs*Bt,Z)
 print('r',r,'threshold',s0,'spectral PASS',flush=True)
 if r%4==0: a2=1
 elif r%4==1:a2=0;assert bs==-1
 elif r%4==2:a2=3 if bs==1 else -1
 else:a2=2;assert bs==1
 lead=[S.limit(A/z**S.Rational(r,2),z,S.oo),S.limit(S.sqrt(z)*Bt/z**S.Rational(r,2),z,S.oo),S.limit(C/z**S.Rational(r,2),z,S.oo)]
 assert lead==[[S.Rational(1,2),0,-S.Rational(1,2)],[0,-S.Rational(1,2),0],[-S.Rational(1,2),0,S.Rational(1,2)],[0,S.Rational(1,2),0]][r%4]
 N=2*((4*s0+2*r+20+1)//2)
 phi_quad=0
 for j in range(1,s0+1):
  j0=bessel_interval(0,F(j),N);j1=bessel_interval(1,F(j),N)
  a=QUADS[sign(j0),sign(j1)]
  if j==1:assert a==0
  else:
   assert a==phi_quad%4 or a==(phi_quad+1)%4
   if a==(phi_quad+1)%4:phi_quad+=1
 av,cv=rat(A.subs(z,Z)),rat(C.subs(z,Z));tv=(av+cv)/2
 rr=sqrt_bounds((av-cv)**2/4+bv*bv)
 mp=(tv+rr[0],tv+rr[1]);mm=(rr[0]-tv,rr[1]-tv)
 assert mp[0]>0 and mm[0]>0
 ex=(mp[0]-cv,mp[1]-cv);ey=(bv,bv);assert ex[0]>0
 dot=add_bounds(mul_bounds(ex,j0),mul_bounds(ey,j1));cross=add_bounds(mul_bounds(ex,j1),neg_bounds(mul_bounds(ey,j0)))
 aq=QUADS[sign(dot),sign(cross)];choices=[phi_quad-1,phi_quad] if bs>0 else [phi_quad,phi_quad+1]
 psi_quad=next(k for k in choices if k%4==aq);k0=psi_quad+1
 rho2=add_bounds(sq_bounds(j0),sq_bounds(j1));ep=Z*rho2[0]*mp[0];em=Z*rho2[0]*mm[0]
 delta=F(1,4) if r%2 else F(3,4)
 target=-(r+1)//2 if r%2 else -r//2
 shift=(delta-F(a2,2)).__floor__()
 L=target-shift+k0-1
 assert L>=0 and (-1)**(r+L+1)==(-1)**k0
 print('phase',phi_quad,psi_quad,'k0',k0,'a2',a2,'early records needed',L,'envelopes approx',float(ep),float(em),flush=True)
 K=2*((3*s0+2*r+30+1)//2)
 n=S.symbols('n');ratpoly=(n+1)**2*(n+2*r+2)-Z*(n+S.Rational(2*r+3,2))
 assert min(S.Poly(ratpoly.subs(n,n+K),n).all_coeffs())>0
 even,odd=wp(r,K,g),wp(r,K+1,g)
 lo,hi=(odd,even) if r%2==0 else (even,odd)
 Ncell=g*s0;prefix_min=[F(0)];prefix_max=[F(0)]
 records=[];want=(-1)**(r+1);prev=0
 for i in range(1,Ncell+1):
  l=(i-1)**2;h=i*i
  lb=lo.bounds(l,h)[0];ub=hi.bounds(l,h)[1]
  prefix_min.append(min(prefix_min[-1],lb));prefix_max.append(max(prefix_max[-1],ub))
  if len(records)<L:
   if (want>0 and lo.value(h)>prefix_max[prev]) or (want<0 and hi.value(h)<prefix_min[prev]):
    records.append(i);prev=i;want=-want
 print('records',[(F(i,g)) for i in records],'found',len(records),'range approx',float(prefix_min[-1]),float(prefix_max[-1]),flush=True)
 assert len(records)==L,('not enough records',r,L,records)
 assert prefix_min[-1]>-em and prefix_max[-1]<ep,('early envelope fail',r,float(prefix_min[-1]/(-em)),float(prefix_max[-1]/ep))
 print('PASS',r,'degree',K+r+2,'cells',Ncell,'coefficient count',(2*K+2*r+5)*Ncell,flush=True)
 return r,s0,g,K,phi_quad,psi_quad,k0,a2,L,records

if __name__=='__main__':
 opts={2:4,3:10,4:8,5:24,6:17,7:45,8:29,9:72,10:44}
 for r in map(int,sys.argv[1:] or [2,3,4,5,6]):certify(r,opts[r])
