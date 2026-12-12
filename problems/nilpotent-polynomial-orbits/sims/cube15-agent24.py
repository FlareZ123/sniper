#!/usr/bin/env python3
"""Exact coefficient certificate for the t=15 perfect-cube bound.
The real-analytic estimate is proved in the accompanying manuscript.
The script verifies the polynomial comparison and optionally enumerates
all signed coefficients d^3 with 0<|d|<=D (exact modular/root tests).
"""
import argparse, math, sys, time
from fractions import Fraction
import sympy as sp
A,D=sp.symbols('A D')
c=D**3;q=A-1;E=1+q*(c-1);T=q*(1+c*A*q)
H=3*D**4;N=3*D**3*(A**3+A**2+A+1)-A-2
F=sp.Poly(A*T*N**3+(A*E-T)*N**2*H-E*N*H**2-sum(A**i for i in range(14))*H**3,A,D)
coeffs=F.as_dict();degree=F.degree(A);lead=sp.Poly(sum(z*D**j for (i,j),z in coeffs.items() if i==degree),D)
assert degree==9
assert lead.as_expr().expand()==(-9*D**6*(3*D**7+9*D**6-9*D**3+2)).expand()
lower=[(i,j,int(z)) for (i,j),z in coeffs.items() if i<degree]
assert sum(abs(z) for i,j,z in lower)==3335 and max(j for i,j,z in lower)==14
# For |D|>=6: 3|D|^7-9|D|^6-9|D|^3-2 >= |D|^7.
# Equiv 2-9/z-9/z^4-2/z^7 >= 0, increasing for z>=6.
assert 2-Fraction(9,6)-Fraction(9,6**4)-Fraction(2,6**7)>0
assert Fraction(3335,9)*6 < 20*6**4
for d in range(-5,6):
 if not d:continue
 lc=int(lead.eval(d));assert lc
 s=sum(abs(sum(z*d**j for ii,j,z in lower if ii==i)) for i in range(degree))
 assert s<20*d**4*abs(lc)
 print('SMALL-LEAD',d,Fraction(s,abs(lc)))
# Exact rational checks for analytic constants in the proof.
# x>=16: bound |k-r| <= (4/3)(1/x+6/(x(x-1))+6/(x^2(x-1))).
assert Fraction(4,3)*(1+Fraction(6,15)+Fraction(6,16*15))<2
# |v|<=1/240, second Taylor derivative <= (4/9)*(240/239)^(7/3) < 1.
assert Fraction(4,9)**3*Fraction(240,239)**7<1
# U tail <=16/15, correction U*v/3 after degree-3 truncation <=(4/3)*w^4.
# exact (3+2/16)/(1-1/16)^2<4.
assert (3+Fraction(2,16))/Fraction(15,16)**2<4
# Taylor remainder U v^2/2 <= (16/15)^3/2 * |w|^4.
assert Fraction(16,15)+Fraction(4,3)+Fraction(16,15)**3/2< Fraction(31,10)
# |U (1+v)^(-1/3)| < 2; 1-(1-w^14)^(1/3) <= |w|^14.
assert Fraction(16,15)**3*Fraction(240,239)<8
assert Fraction(31,10)+Fraction(2,16**10)<4
print('SYMBOLIC AND RATIONAL CERTIFICATE PASS',len(coeffs))

# Exact root isolation on the integer lattice for a cubic of nonzero leading term.
def integer_roots(u,v,w,z):
 if not u:
  if not v:
   return [-z//w] if w and z%w==0 else []
  delta=w*w-4*v*z
  if delta<0:return []
  s=math.isqrt(delta)
  if s*s!=delta:return []
  return sorted({n//(2*v) for n in (-w+s,-w-s) if n%(2*v)==0})
 if u<0:u,v,w,z=-u,-v,-w,-z
 h=2+max(abs(v),abs(w),abs(z))//u
 f=lambda k:((u*k+v)*k+w)*k+z
 disc=v*v-3*u*w
 points=set();intervals=[]
 if disc<=0:intervals=[(-h,h,1)]
 else:
  s=math.isqrt(disc);p=(-v-s)//(3*u);q=(-v+s)//(3*u)
  points.update(k for a in (p,q) for k in range(a-1,a+2) if -h<=k<=h)
  intervals=[(-h,min(h,p-2),1),(max(-h,p+2),min(h,q-2),-1),(max(-h,q+2),h,1)]
 out={k for k in points if f(k)==0}
 for a,b,sg in intervals:
  if a>b:continue
  if sg*f(a)>0 or sg*f(b)<0:continue
  while a<b:
   m=(a+b)//2
   if sg*f(m)<0:a=m+1
   else:b=m
  if f(a)==0:out.add(a)
 return sorted(out)

def coeff(a,d):
 q=a-1;c=d**3;T=q*(1+c*a*q);E=1+q*(c-1)
 return a*T,a*E-T,-E,-(a**14-1)//q

def signed_floor_cube_ratio(n,d):
 # floor(real cuberoot(n/d)), exact.
 if d<0:n,d=-n,-d
 if n<0:
  r=signed_floor_cube_ratio(-n,d)
  return -r if r**3*d==-n else -r-1
 r=int(sp.integer_nthroot(n//d,3)[0]);assert r**3*d<=n<(r+1)**3*d
 return r

def wheel(d,p):
 # Adjacent equation over F_p. Necessary, not claimed sufficient.
 good=[]
 for a in range(p):
  q=(a-1)%p;c=d**3%p;T=q*(1+c*a*q)%p;E=(1+q*(c-1))%p
  R=sum(pow(a,i,p) for i in range(14))%p
  good.append(any(((a*T*k+a*E-T)*k-E)*k%p==R for k in range(p)))
 return good

# Fully exact recursive Lucas certificates. Factorization is only discovery;
# every factor is recursively verified and every product is checked.
from functools import lru_cache
@lru_cache(None)
def prime_cert(n):
 if n<2:return False
 if n<10000:return all(n%p for p in range(2,math.isqrt(n)+1))
 fac=sp.factorint(n-1)
 assert math.prod(int(p)**int(e) for p,e in fac.items())==n-1
 assert all(prime_cert(int(p)) for p in fac)
 for g in range(2,min(n,10000)):
  if pow(g,n-1,n)==1 and all(math.gcd(pow(g,(n-1)//int(p),n)-1,n)==1 for p in fac):return True
 return False

def divisors64(n):
 assert 0<n<2**64
 fac=sp.factorint(n);assert math.prod(int(p)**int(e) for p,e in fac.items())==n
 out=[1]
 for p,e in fac.items():
  p,e=int(p),int(e);assert e>0 and prime_cert(p)
  out=[a*p**i for a in out for i in range(e+1)]
 return out

def candidates(d):
 e=abs(d);bound=20*e**4;J=18*e**4;L=max(16,12*e+1)
 # Every solution at |a|>=16 satisfies r=N(a)-H*k, |a*r|<J.
 # Write j=R4(a)-d*k, so a=3*d^3*j-2-r exactly.
 for a in range(-min(bound,L-1),min(bound,L-1)+1):
  if abs(a)>=2:yield a
 if bound<L:return
 # Since |r|<1.5 e^3 and |a|<=20e^4, |j|<=7e+1.
 # j=0 gives d*k=R4(a). The congruence at A=0 gives a|W.
 W=d**4-d*d-2*d+1;assert W
 for x in divisors64(abs(W)):
  if L<=x<=bound:
   yield x;yield -x
 # For j!=0, |a|>=e^3 |j| (e>=2); hence |r*j|<18e.
 # Also j==R4(-2-r) mod e, so enumerate j in that residue only.
 if e==1:
  # e=1 is small, no need the large branch estimate.
  for x in range(L,bound+1):yield x;yield -x
  return
 for r in range(-18*e+1,18*e):
  jmax=min(7*e+1,(18*e-1)//abs(r)) if r else 7*e+1
  a0=(-2-r)%e;j0=((a0+1)*a0*a0+a0+1)%e
  first=-jmax+(j0+jmax)%e
  for j in range(first,jmax+1,e):
   if not j:continue
   a=3*d**3*j-2-r;x=abs(a)
   if L<=x<=bound and x*abs(r)<J:yield a

def census(Dmax):
 t=time.time();tot=0;surv=0;pre=0;hits=[]
 for d in range(-Dmax,Dmax+1):
  if not d:continue
  e=abs(d);bound=20*d**4;H=3*d**4
  tables=[(p,wheel(d,p)) for p in (2,3,5,7,11,13,17,19,23,29,31,37,41,43)]
  n=0;pn=0
  for a in candidates(d):
   pn+=1
   if abs(a)>=16:
    # The stronger nearest-integer test using the full denominator H.
    r=(3*d**3*(a**3+a*a+a+1)-a-2)%H
    if abs(a)*min(r,H-r)>=6*H:continue
   if any(not good[a%p] for p,good in tables):continue
   n+=1
   u,v,w,z=coeff(a,d)
   if abs(a)>=16:
    k0=signed_floor_cube_ratio(-z,u);roots=[k for k in (k0,k0+1) if ((u*k+v)*k+w)*k+z==0]
   else:roots=integer_roots(u,v,w,z)
   for k in roots:
    if k:hits.append((a,k,d**3))
  tot+=2*(bound-1);surv+=n;pre+=pn
  print('D',d,'domain',2*(bound-1),'candidate',pn,'survivors',n,'hits',len(hits),flush=True)
 print('CENSUS',Dmax,'domain',tot,'candidate',pre,'survivors',surv,'hits',hits,'sec',round(time.time()-t,2))
 assert not hits

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--census',type=int,default=0);args=p.parse_args()
 if args.census:census(args.census)
