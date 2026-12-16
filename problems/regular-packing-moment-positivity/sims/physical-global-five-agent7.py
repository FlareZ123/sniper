#!/usr/bin/env python3
"""Exact companion checks for the uniform-shift global fifth theorem."""
from fractions import Fraction as F
from math import comb, factorial, lcm
from itertools import product, combinations, combinations_with_replacement

def add(a,b):
 c=[F(0)]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 while len(c)>1 and not c[-1]:c.pop()
 return c

def scale(a,b):return [v*b for v in a]
def mul(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):c[i+j]+=v*w
 while len(c)>1 and not c[-1]:c.pop()
 return c

def power(a,n):
 p=[F(1)]
 for _ in range(n):p=mul(p,a)
 return p

def bern(a,lo=F(0),hi=F(1)):
 d=len(a)-1
 q=[sum(a[j]*comb(j,i)*lo**(j-i)*(hi-lo)**i for j in range(i,d+1)) for i in range(d+1)]
 return [sum(q[j]*F(comb(i,j),comb(d,j)) for j in range(i+1)) for i in range(d+1)]

def check_kappa():
 U=[[F(1)],[F(0),F(2)]]
 for n in range(2,24):U.append(add(mul([0,2],U[-1]),scale(U[-2],-1)))
 P=add(add(scale(mul(U[23],power(U[4],3)),-1024),scale(mul(mul(U[7],U[20]),power(U[4],2)),F(14592,5))),add(scale(mul(mul(power(U[7],2),U[17]),U[4]),-2448),scale(mul(power(U[7],3),U[14]),640)))
 Q=[-1,-198,6288,-94224,779712,-3685632,10368000,-17694720,17989632,-10027008,2359296]
 Qx=[F(0)]*21
 for i,v in enumerate(Q):Qx[2*i]=F(v)
 R=Qx
 for factor in ([0,1],[-1,0,1],[-1,0,4],[-1,0,2],[-1,-2,4],[-1,2,4],[1,0,-8,0,8]):R=mul(R,factor)
 assert P==scale(R,F(6144,5))
 assert min(bern(Q,F(1,2),F(2,3)))==2
 print('Exterior density polynomial PASS')

POLY={1:(F(251,1000),F(2695,1000),F(-3952,1000),F(2088,1000)),2:(F(175,10000),F(2516,1000),F(-3943,1000),F(3964,1000),F(-1554,1000)),3:(F(-18,1000),F(1317,1000),F(-304,1000))}
def rbin(a,n):
 p=F(1)
 for i in range(n):p*=a-i;p/=i+1
 return p

def check_moments():
 for k,a in POLY.items():
  p=[F(0)]*(2*len(a)-1)
  for i,v in enumerate(a):p[2*i]=v
  q=add(mul(p,power([1,1],k)),scale([0]*k+[1],-(2**k)))
  if k==3:q=scale(q,-1)
  N={1:8,2:4,3:8}[k]
  mn=min(min(bern(q,F(i,N),F(i+1,N))) for i in range(N))
  assert mn=={1:F(22991,57344000),2:F(5999,131072000),3:F(14829,57344000)}[k]
 # Lagrange inversion coefficient: A(w)=int_0^1 (1-w v^2)^(1/3) dv.
 cs=[]
 for n in range(1,5):
  A=[(-1)**j*rbin(F(1,3),j)/(2*j+1) for j in range(n)]
  V=add(A,[-1]); An=[F(0)]
  for j in range(n):An=add(An,scale(power(V,j),rbin(F(-(2*n-1)),j)))
  R=mul(mul([1,F(5,3)],[(-1)**j*rbin(F(-7,3),j) for j in range(n)]),An)
  cs.append(R[n-1]/(3*(2*n-1)))
 assert cs==[F(1,3),F(13,27),F(278,405),F(24869,25515)]
 N=16384;Q=10**11
 def floorroot(a,b):
  lo,hi=0,Q
  while hi-lo>1:
   m=(lo+hi)//2
   if m**3*b<=a*Q**3:lo=m
   else:hi=m
  assert lo**3*b<=a*Q**3<(lo+1)**3*b
  return lo
 low=sum(floorroot(i*(N-i),N*N) for i in range(1,N));high=sum(floorroot((2*i+1)*(2*N-2*i-1),4*N*N)+1 for i in range(N))
 assert (low,high)==(868336094598936,868338729090286)
 Llo,Lhi=F(low,N*Q),F(high,N*Q)
 clo,chi=F(2519842099,10**9),F(2519842100,10**9)
 assert clo**3<16<chi**3
 Rlo,Rhi=Llo**2*clo,Lhi**2*chi
 lo=[F(1,20)];hi=[F(1,20)]
 for i,c in enumerate(cs,1):lo.append(F(1,4)-c*Rhi**i);hi.append(F(1,4)-c*Rlo**i)
 H={k:sum(c*(hi[i] if ((c>=0)==(k!=3)) else lo[i]) for i,c in enumerate(a)) for k,a in POLY.items()}
 assert H[1]<F(3,100) and H[2]<F(39,2000) and H[3]>F(149,10000)
 D=F(1,8)+F(3,5)*F(39,2000)-2*(F(1,20)-F(3,100))*F(149,10000)
 assert D==F(17013,125000) and D/F(5,16)==F(34026,78125)<F(109,250)
 print('Moment and damping bounds PASS')

def check_three():
 K=3;N=2;tau=F(109,250)
 B={(b,i):tuple(sum(F(comb(k,a)*b**(k-a)*comb(i,a),N**k*comb(K,a)) for a in range(min(k,i)+1)) for k in range(1,K+1)) for b,i in product(range(N),range(K+1))}
 mn=F(1);cnt=0
 for a in combinations_with_replacement(B.keys(),K):
  v=F(1)
  for k in range(1,K+1):
   for ix in combinations(range(K),k):
    p=F(1)
    for i in ix:p*=B[a[i]][k-1]
    v+=(-tau)**k*p
  mn=min(mn,v);cnt+=1
 assert cnt==120 and mn==F(57412913,375000000)>F(3,20)
 print('Three-factor tail bound PASS')

def check_arithmetic():
 S=2**48;P=1768559438007110;tau=F(109,250)
 def atan_bounds(x):
  # alternating series, 32 terms lower, plus next term upper
  a=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(32))
  return a,a+x**65/65
 a,b=atan_bounds(F(1,5));c,d=atan_bounds(F(1,239));lo,hi=16*a-4*d,16*b-4*c
 assert F(P-1,S)<2*lo<2*hi<F(P+1,S)
 assert F(314,100)<lo<hi<F(324,100)
 assert 4**42*S<factorial(42) and 4**43*S<factorial(43) and S<factorial(21)
 for off,cap in [(0,200),(1,100)]:
  e=F(0);tot=F(0)
  for j in range(20):
   den=(2*j+off+1)*(2*j+off+2);e=16*e/den+F(64,den)+2;tot+=e
  assert tot<cap
 e=F(0);tot=F(0)
 for j in range(1,21):e=e/j+2;tot+=e
 assert tot<100
 e=F(102)
 for _ in range(5):e=3*e+1
 assert e<100000
 assert F(1)+tau+F(4000,S)<F(3,2)
 assert 5*F(3,2)**4*4000+4*sum(F(3,2)**j for j in range(5))<110000
 num=101*(200000*8+2*110000+1);den=101*200000
 assert F(num+8*den+1,S)+F(1,10**7)<F(1,100000)
 assert F(2,3)*tau*(1+tau)**3<1 and F(2,3)*tau*(1+tau)**4<F(5,4)
 # elementary Gaussian truncation tail bound: e>2.7 and ratio <2/3
 assert F(27,10)**25>10**10 and F(1)+F(203,400)+F(203,400)**2/2>F(3,2)
 assert F(3,20)-tau*F(9,10)/5>F(1,25)
 assert F(1,25)-tau*F(9,10)/10>F(3,4000)
 print('Fixed point, Fourier and interpolation constants PASS')

def check_tail():
 J=F(625,1732);c1=F(1307,8000)
 rows=[(1,794,644),(2,1020,792),(3,1129,856),(4,1191,893),(10,1318,964),(20,1359,990),(30,1371,999),(40,1375,1003),(50,1378,1006),(100,1381,1011)]
 def T(w):
  assert J*w<42
  return J**6*w**5/(factorial(6)*factorial(5)*(1-J*w/42))
 for k,x,y in rows:
  x,y=F(x,100),F(y,100)
  assert c1*(1+x)/(3*(1+x+x*x/3))>T(x*x/(1+x)+x*x/(k*(k+x)))
  assert y>=F(3,2) and c1/3*(1-5*y*y/(12*(1+y+y*y/3)))>T(y*(1+F(1,k)))
 print('20 exact fifth-order interval comparisons PASS')

if __name__=='__main__':
 check_kappa();check_moments();check_three();check_arithmetic();check_tail()
