#!/usr/bin/env python3
"""Exact scalar margins for M<160000 odd minimum-counterexample reduction."""
from fractions import Fraction as R
from math import isqrt
from nearhalf11_structural import F,Q,spf
# Structural lemmas begin at X=100, m>=140.
X=100;m=140
assert 2*X*X-2>(R(7,5)*X+1)**2
assert 3+R(7,12)*(m+2)<m-4
assert R(5,7)*m+R(1,10)*(m+2)<m-4
for h,a in [(3,1),(9,4)]:
 assert (m-a)**2+2*h*(m-a)-4*h>=m*m+2*m+5 and h-a-1>0
for h,d in [(9,6),(15,8)]:
 assert 4*h+(m-d)**2+2*h*(m-d)>=m*m+2*m+5 and h-d-1>0
assert 2*isqrt(X)+4<R(172,1000)*m
assert R(3,2)*R(828,1000)**2>1+R(2,m)+R(5,m*m)
assert 5+R(9,20)*(m+2+R(7,6)*X)<m
assert R(5,7)*m+R(1,10)*(R(11,6)*m+2)<m
assert R(X*X,9)>5*X
assert R(16,5)*isqrt(X)+1<R(236,1000)*m
assert R(9,4)*R(764,1000)**2>1+R(2,m)+R(5,m*m)
assert R(m,6)>R(29,20)*isqrt(X)
# Prime caps at m=140, all smaller prime rows except inherited five-bin case.
n=0;gap=None
for h in range(5,100):
 if spf(h)!=h:continue
 b=isqrt(4*h-5)+1
 for a in range(b-1):
  for L in range(b,h+1):
   t=next(j for j in range(1,L//2+1) if j*(L-j)+F(a)>=h);d=a+2*t
   assert d<=b<=h-1
   if (h,a,L)==(5,2,5):continue
   D=4*h*L+h*(m-d)**2+2*h*L*(m-d)-L*(m*m+2*m+4)
   assert D>0;n+=1;gap=D if gap is None else min(D,gap)
print('prime cap rows',n,'min margin',gap)
# Budget: large h>=2X full by convexity over q in [3,X/2].
assert 3+R(7,12)*(m+2)<R(3,4)*m
assert R(5,14)*m+R(1,7)*(m+2)<R(3,4)*m
assert R(1,7)**2>R(2,X)
for beta,r0 in [(R(4,5),R(5,3)),(R(3,4),R(13,6))]:
 A=r0*beta**2-1;B=2*beta-R(2,5)*r0*beta-R(1,50)
 assert A>0 and B>0 and R(7,10)*B>R(2,5)
 n=0;gap=None
 for h in range(3,100,2):
  l=spf(h);a=isqrt(4*h-5)-1;e=0
  if h==3:L=1;e=1
  elif h%3==0:L=h//3+1
  elif beta==R(3,4) and l<=11:
   if h==l:L=1;e=l-2
   else:L=h//l+l-2
  else:L=h//l*isqrt(4*l-5)
  d=a+e;r=R(h,L);A=r*beta**2-1;B=2*h*beta-2*r*beta*d-2;C=4*h+r*d*d-2*h*d-5
  D=A*m*m+B*m+C;der=2*A*m+B
  assert min(A,der,D)>0,(h,d,L,A,der,D)
  n+=1;gap=D if gap is None else min(gap,D)
 print('budget',beta,'rows',n,'min scaled margin',gap)
# Near-half and endpoints begin at X=400.
X=400;s=R(7,10)*X-2
assert R(7,100)*X-R(2,5)>X/R(15)
assert R(91,200)*X*X-8*X*isqrt(X)-R(19,20)*X-2>0
assert R(1,2)*X*X-8*X*isqrt(X)-R(1,2)*X-1>0
assert 2*(X-2-8*isqrt(X))>X
n=0;gs=ge=None
for h in range(5,101,2):
 l=spf(h)
 if l>=19:continue
 a=isqrt(4*h-5)-1;e=1 if l==3 else l-2;b=(h//l+1)//2;d=a+e;r=R(h,b)
 A=r-4;B=2*h-2*r*d-4;C=r*d*d-2*h*d+4*h-8
 D=A*s*s+B*s+C;assert D>0 and 2*A*s+B>0 and A>0
 gs=D if gs is None else min(gs,D)
 dd=d+2;B=2*h-2*r*dd;C=r*dd*dd-2*h*dd+4*h
 D=A*X*X+B*X+C;assert D>0 and 2*A*X+B>0
 ge=D if ge is None else min(ge,D);n+=1
print('small kernel nearhalf',n,'rows, min scaled margins',gs,ge)
# 100<h<=400, small least prime.
for r,d,cs,ce in [(R(29,5),41,R(852,1000),R(892,1000)),(R(17,2),55,R(802,1000),R(857,1000))]:
 assert s-d>cs*s and X-2-d>ce*X
 assert r*cs**2>4+R(4,s)+R(8,s*s) and r*ce**2>4
# h>=400, h<=2X, small least prime: exact leading coefficients at s=.345h and X=h/2.
for r,alpha in [(R(29,5),R(41,400)),(R(17,2),R(55,400))]:
 t=R(69,200)
 assert r*(t-alpha)**2+2*(t-alpha)-4*t*t>0
 assert 2*(r-4)*t+2-2*r*alpha>R(1,100)
 alpha+=R(1,200)
 t=R(1,2)
 assert r*(t-alpha)**2+2*(t-alpha)-4*t*t>0
 assert 2*(r-4)*t+2-2*r*alpha>0
# large prime dedup and no-dedup, h<=2X. Use exact upper root 57 > 2 sqrt(800).
assert 57**2>8*X
assert R(3,4)*s-57>R(544,1000)*s
assert R(19)*R(544,1000)**2>4+R(4,s)+R(8,s*s)
assert R(3,4)*X-2-57>R(602,1000)*X
assert R(19)*R(602,1000)**2>4
assert R(7,40)**2*X>2 and R(7,40)*X>64
assert R(64,1)/R(17,2)>R(15,2)
assert s-57>R(794,1000)*s and X-2-57>R(852,1000)*X
assert R(15,2)*R(794,1000)**2>4+R(4,s)+R(8,s*s)
assert R(15,2)*R(852,1000)**2>4
# Line projection faithfulness, c>=277, small l and large l separate.
c=277
assert (R(2,5)*c-15)**2>12*c
assert (R(2,3)*c-7)**2>12*c
assert (1-R(3,19)-R(1,4))**2*c*c>12*c
assert R(c,4)**2>12*c
assert R(1,4)*c>12
assert 3*(X-4)**2>2*X*X+6
print('PASS: tightened cutoff scalar checks')
