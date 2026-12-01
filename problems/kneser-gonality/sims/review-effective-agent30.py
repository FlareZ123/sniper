#!/usr/bin/env python3
"""Independent exact endpoint checker for Agent 17's pinned effective theorem."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache

@lru_cache(None)
def atanh_log(x):
 assert 1<=x<=2
 y=(x-1)/(x+1);r=80
 a=2*sum((y**(2*j+1)/Q(2*j+1) for j in range(r)),Q(0))
 return a,a+2*y**(2*r+1)/(Q(2*r+1)*(1-y*y))
@lru_cache(None)
def logint(x):
 x=Q(x);assert x>0
 if x<1:
  a,b=logint(1/x);return -b,-a
 k=0
 while x>2:x/=2;k+=1
 a,b=atanh_log(x);c,d=atanh_log(Q(2));return a+k*c,b+k*d

def add(*ls):return sum(x[0]for x in ls),sum(x[1]for x in ls)
def mul(a,x):return (a*x[0],a*x[1])if a>=0 else(a*x[1],a*x[0])
def H(a):return add(mul(1+a,logint(1+a)),mul(-a,logint(a)))
def J(a):return add(H(1+a),mul(-1,H(a)))
def R(c):return add(mul(3*(c-1),logint(c-1)),mul(-2*(c-2),logint(c-2)),mul(-c,logint(c)))
@lru_cache(None)
def explower(x):
 x=Q(x);assert x>=0
 s=t=Q(1)
 for j in range(1,201):t=t*x/j;s+=t
 return s

def em(x):return 1/explower(Q(x))
count=0
def check(name,condition):
 global count
 assert condition,name;count+=1
 print('PASS',name)
for name,iv,lo,hi in [
 ('J(.38)',J(Q(38,100)),Q(4,5),None),('J(.37)',J(Q(37,100)),None,Q(82,100)),('H(.49)',H(Q(49,100)),Q(94,100),None),
 ('Lrate(2.37)',R(Q(237,100)),None,-Q(15,1000)),('Lrate(2.38)',R(Q(238,100)),Q(5,1000),None),('J(1)',J(Q(1)),Q(52,100),None),('J(3)',J(Q(3)),Q(25,100),None)]:
 check(name,(lo is None or iv[0]>lo)and(hi is None or iv[1]<hi))
for x,lo,hi in [(36,None,Q(18,5)),(Q(4,3),Q(1,4),None),(2,Q(69,100),None),(1286,None,Q(36,5)),(Q(137,100),Q(31,100),None),(286,None,6),(Q(138,100),Q(32,100),None),(90,None,Q(9,2)),(2700,None,8),(450,None,Q(31,5)),(7500,None,9),(Q(3,2),Q(1,3),None)]:
 a,b=logint(Q(x));check('log '+str(x),(lo is None or a>lo)and(hi is None or b<hi))
check('q lower',Q(1,5)*Q(4,5)>Q(1,7))
check('rounding eps',4*7*Q(1,1000*10)<Q(1,64))
check('two-pair conditioning',Q(1,5)*Q(3,20)*Q(1,2)*Q(3,8)>Q(1,200))
check('two-pair residual',Q(800,1000*10)<Q(1,4))
check('one-low rounding',2*Q(100,237)+Q(1,210)<Q(86,100) and Q(14,100)**2>Q(9,1000))
check('initial bad fraction',Q(1,5)*Q(138,100)/Q(3,10)==Q(92,100))
check('good packing',Q(8,100)*Q(7,10)>Q(1,20))
check('bad budget',1/(5*Q(138,100)*Q(1,1000))-1>139 and Q(6,139)<Q(1,20))
check('short multiplicity',Q(33,100)/(Q(37,100)**2/Q(137,100)-Q(1,20))<8)
check('long ratio',Q(38,100)*25-2<=Q(1,2)*25-3)
check('star enlargement',Q(1,20)+Q(3,10)+Q(1,8)<Q(137,200))
check('large-shore coefficient',Q(7,16)*Q(2,5)*6>1)
check('larger-component coefficient',Q(31,32)*Q(21,20)>1)
for a,b,c in [(Q(100,138),Q(100,137),Q(1,4)),(Q(1,2),Q(100,138),Q(7,32)),(Q(1,4),Q(1,2),Q(3,16))]:
 check('spectral gap '+str(a),min(a-a**3,b-b**3)>=c)
k=1000
check('local E(L)',2*(3*k+1)*em(Q(3*k,100))<1)
check('local rounding delta',4*em(Q(k,20))<Q(1,3000*k))
check('local refinement',108*k*em(Q(k,20))+em(k)<Q(1,6*k))
check('local U1/N',8*em(Q(3*k,1000))+em(Q(453*k,1000))<1)
check('local E(U1)',em(Q(7*k,1000))+em(Q(31*k,18000))<Q(1,5))
check('local b entropy',Q(37,100)*Q(69,100)>Q(1,5))
check('local E(U2)',41*em(Q(k,20))+em(Q(31*k,4000))<Q(1,1000))
check('local E(6b)',6*(3*k+1)*em(Q(8*k,100))+em(Q(k,20))<Q(1,32))
check('shadow ratio',explower(Q(12*k,100))>20*(Q(3*k,2)+1)*(Q(138*k,100)+1))
check('charge coefficient at 500',Q(24,500)+Q(1,20)+9*501*Q(2,3)**25<1)
k=1600
check('lower R',3*(3*k+1)*em(Q(15*k,1000))<Q(1,2))
check('Robbins correction',Q(1,6*k)+Q(1,6)*Q(100,38*k)+Q(1,12)*Q(100,238*k)<Q(1,1000))
check('Robbins coefficient',Q(999,1000)>Q(381,1000)*Q(18,7) and Q(44,7)<Q(18,7)**2)
check('R above 25',explower(Q(k,200))>25*40)
check('B fraction', (1-Q(1,8))*(1-Q(2,8))>Q(1,2))
check('first band E(u)',(3*k+1)*em(Q(38*k,1000))<1)
check('first band delta',6*em(Q(32*k,1000))<Q(1,3000*k))
check('first band refinement',162*k*em(Q(32*k,1000))+em(k)<Q(1,6*k))
check('first band U1',12*em(Q(3*k,1000))+em(Q(471*k,1000))<1)
check('first band E(U1)',em(Q(7*k,3000))+em(Q(4*k,3750))<Q(1,4))
check('second band E(u)',(5*k+1)*em(Q(61*k,3000))<1)
check('second band delta',6*em(Q(23*k,1000))<Q(1,5000*k))
check('second band refinement',270*k*em(Q(23*k,1000))+em(k)<Q(1,10*k))
check('second band U1',12*em(Q(2*k,1000))+em(Q(479*k,1000))<1)
check('second band E(U1)',em(Q(3*k,1000))+em(Q(69*k,50000))<Q(1,8))
check('capacity final',Q(7,160)*25>1)
print('PASS',count,'independent exact rational comparisons')

def local_test(k,n):
 h=n-2*k;N=comb(n,k);d=comb(n-k,k);alpha=comb(n-1,k-1);b=comb(n-k-1,k-1)
 r=Q(b,d);p=Q(alpha+1,N)
 cv=[(comb(n,l),comb(n-k-l-1,k-l-1))for l in range(k)]
 def ceil(x):return -(-x.numerator//x.denominator)
 def E(u):return Q(min(N*d,min(u*d*c+N*v for c,v in cv)),N*d)
 delta=p*E(ceil(Q(21*b,20)))/(r-r**3)
 coarse=9*n*delta+Q(1,N*N);U1=ceil(N*(2*delta if coarse<=Q(1,2*n) else coarse))
 U2=ceil(Q(40*alpha,b))
 return k>=25 and b>=20 and delta<=Q(1,1000*n) and E(U1)<=Q(1,5) and E(U2)<=Q(1,1000) and comb(k+k//2,k)*b>=20*alpha and Q(24,k)+Q(1,20)+9*(k+1)*Q(2,3)**(k//20+1)<1 and E(6*b)<=Q(1,32)
if '--scan' in __import__('sys').argv:
 tested=passed=0;first=None;last_fail=None
 for k in range(25,501):
  for n in range((237*k+99)//100,238*k//100+1):
   tested+=1
   if local_test(k,n):
    passed+=1
    if first is None:first=(k,n)
   else:last_fail=k
 assert (tested,passed,first,last_fail)==(1257,343,(408,971),430),(tested,passed,first,last_fail)
 print('PASS independent direct-binomial finite scan',tested,passed,first,last_fail)
