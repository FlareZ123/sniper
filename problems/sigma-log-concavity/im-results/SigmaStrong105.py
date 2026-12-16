#!/usr/bin/env python3
"""Exact arithmetic certificate for all subcubic strong index-three gate.
No external dependencies. LP dual coefficients are supplied as untrusted integers.
"""
from fractions import Fraction as F
from math import comb
import json,sys

def choose(n,k):return comb(n,k) if 0<=k<=n else 0

def profiles(k,t):
 for b0 in range(k+1):
  for b1 in range(k-b0+1):
   b3=3*t-b1-2*(k-b0-b1);b2=k-b0-b1-b3
   if b2>=0 and b3>=0:yield b0,b1,b2,b3

def zlower(k,t,b):
 b0,b1,b2,b3=b;r=k-t
 if not r:return 2**k
 N=max(0,r-2*b1,k-7*t);S=min(3*b0,3*N,b0*N)
 a,h=divmod(S,N) if N else (0,0)
 total=0
 for u in range(b0+1):
  den=comb(b0,u)
  if b1+u==0:lb=F(2**r)
  else:
   EI=F((N-h)*choose(b0-a,u)+h*choose(b0-a-1,u),den)
   Ecomp=EI+max(F(1),F(max(0,b0-4*b1)*choose(b0-7,u-1),den) if u else F(0))
   j=Ecomp.numerator//Ecomp.denominator
   lb=max(F(2**max(r-b1-2*u,1)),2**j*(1+Ecomp-j))
  total+=den*lb
 ans=2**b3*total
 return -(-ans.numerator//ans.denominator)

def moments(k,t,t2,t3):
 den=comb(k,t)
 t1=3*k-2*t2-3*t3;t0=comb(k,2)-t1-t2-t3
 cnt=[t0,t1,t2,t3];assert min(cnt)>=0
 b0=F(k*choose(k-3,t),den);b3=F(k*choose(k-3,t-3),den)
 b00=b0+2*sum(F(cnt[j]*choose(k-(6-j),t),den) for j in range(4))
 b33=b3+2*sum(F(cnt[j]*choose(k-(6-j),t-(6-j)),den) for j in range(4))
 b03=F(2*t0*choose(k-6,t-3),den)
 return [1,b0,b3,b00,b03,b33]

def affine(k,ds):
 assert len(ds)==k+1
 for t,a in enumerate(ds):
  assert len(a)==6 and all(type(x)==int for x in a)
  for b in profiles(k,t):
   f=[1,b[0],b[3],b[0]**2,b[0]*b[3],b[3]**2]
   assert sum(x*y for x,y in zip(a,f))<=zlower(k,t,b),(k,t,b,a)
 v=[]
 for t2,t3 in [(0,0),(1,0),(0,1)]:
  v.append(sum(comb(k,t)*sum(x*y for x,y in zip(a,moments(k,t,t2,t3))) for t,a in enumerate(ds)))
 assert all(x.denominator==1 for x in v)
 return v[0],v[1]-v[0],v[2]-v[0]

f11,f12,f22,f23=F(1023,1000),F(77,76),F(10071,10000),F(237,236)
f,g,h,s=F(1021,1000),F(201,200),F(1079,1000),F(41,40)
B=F(256,243)/f23**3;A=F(27,16)*f23
B0=F(104018,100000);C=F(53,50)
penalty=min((f23/f12)**2,f23/f11)
assert h*f23**2*penalty*(f23/f22)**2>=C
C6cubed=F(33,32)**2*(f23/f12)**6*(f23/f22)**3
assert 0<C6cubed<1 and B**2*C6cubed>B0**2
assert B0**56>=9 and B0**30*A**2>=9 and B0**16*A**3>=9 and B0**3*A**4>=9
assert B0>1 and A>1 and C>1 and s>1

def check_k(k,ds):
 a,b,c=affine(k,ds);n=2*k;m=3*k
 # Two thresholds: strong for cubic G (3), and strong for deficiency-2 H=G-e (4 via G, or direct rate).
 count=refined=defcount=0
 for t2 in range(3*k//2+1):
  for t3 in range(k+1):
   if 2*t2+3*t3>m:continue
   s4=t2+3*t3;P=max(F(0),a+b*t2+c*t3)
   for c4 in range((4*s4+2)//3,min(m,4*t2+6*t3)+1):
    count+=1
    extra=4*s4-c4
    assert extra>=0
    rate=B0**n*C**c4*s**extra
    U1sq=4**(2*n)*(F(3,4)*f12)**(2*m)*(f/f12)**(2*c4)*g**(2*extra)*(f11/f12)**min(c4,2*(m-c4))
    # Finner's bound P4<=420^(k/3); alternatively P4^2<=U1sq.
    def passes(z):return rate>=z*z or P**6>=z**3*420**k or P**4>=z*z*U1sq
    if not passes(3):
     for c6 in range(m-c4+1):
      refined+=1
      b22twice=min(2*c4+c6,2*(m-c4-c6))
      U2sq=4**(2*n)*(F(3,4)*f23)**(2*m)*(f/f23)**(2*c4)*g**(2*extra)*(f12/f23)**(2*c6)*(f22/f23)**b22twice/penalty**c4
      Q=B**n*C**c4*s**extra*(f23/f12)**(2*c6)*(f23/f22)**(b22twice-2*c4)
      addmulti=max(0,c6-n) if not c4 else 0
      assert P**4>=9*U2sq or Q**9*F(33,32)**(6*c6+2*addmulti)>=3**18,(k,t2,t3,c4,c6)
    if k<=14:
     # Deleting one edge destroys at most 8 E4 edges; G has no K3,3 component.
     defcount+=1
     assert passes(4) or B0**n*A**2*C**max(0,c4-8)>=9,(k,t2,t3,c4,'d2')
 print(k,'profiles',count,'refined',refined,'deficiency2',defcount,'PASS')

if __name__=='__main__':
 D=json.load(open(sys.argv[1] if len(sys.argv)>1 else 'SigmaStrongDual105.json'))
 assert set(D)==set(map(str,range(11,28)))
 for k in range(11,28):check_k(k,D[str(k)])
 print('PASS: all exact strong-gate profile inequalities')
