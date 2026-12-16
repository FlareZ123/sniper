from fractions import Fraction as F
from math import isqrt
# Exact rational Rouché certificate for the characteristic zero.
def add(a,b):return a[0]+b[0],a[1]+b[1]
def mul(a,b):return a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]
def scale(a,b):return a[0]*b,a[1]*b
def inv(a):
 d=a[0]**2+a[1]**2;return a[0]/d,-a[1]/d
def l1(a):return abs(a[0])+abs(a[1])

a=(F(434580909082974,10**15),F(372901481658448,10**15));R=F(1,10**12)
# D^-5/2 = 2^-5/2 sum (5/2)_n/n! z^n, z=(1-u-u²)/2
N=80;p=[F(1)];coeff=F(1);P=[F(0)]*(2*N-1)
for n in range(N):
 for j,t in enumerate(p):P[j]+=coeff*t
 q=[F(0)]*(len(p)+2)
 for j,t in enumerate(p):q[j]+=t/2;q[j+1]-=t/2;q[j+2]-=t/2
 p=q;coeff*=F(2*n+5,2*n+2)
I=(F(0),F(0));Ip=I
for j,b in enumerate(P):
 for offset,sgn,w in [(j+3,1,2),(j+4,1,1),(j+1,-1,1),(j+2,-1,2)]:
  u=inv(add((F(offset),F(0)),scale(a,sgn)))
  I=add(I,scale(u,b*w));Ip=add(Ip,scale(mul(u,u),-sgn*b*w))
# 2^-5/2=sqrt(2)/8. Tail coefficients <=(n+1)^2.
D=10**30;s=isqrt(2*D*D);fac=F(s,8*D)
T=F(2*N*N+8*N+12,2**N)
# Integral absolute weights and their first derivatives are each <6.
assert F(2)/F(343,100)+F(1)/F(443,100)+F(1)/F(56,100)+F(2)/F(156,100)<6
assert F(2)/F(343,100)**2+F(1)/F(443,100)**2+F(1)/F(56,100)**2+F(2)/F(156,100)**2<6
err=6*T+F(6,10**30)
assert l1(I)<36 and l1(Ip)<36
G=add(a,scale(I,-F(9,16)*fac));Gp=add((F(1),F(0)),scale(Ip,-F(9,16)*fac))
# G'' <= 10 on disk from integral derivative (Re a in [.43,.44]).
assert F(9,16)*(F(4)/F(343,100)**3+F(2)/F(443,100)**3+F(2)/F(56,100)**3+F(4)/F(156,100)**3)<10
assert max(abs(x) for x in Gp)-err>1
assert l1(G)+err+5*R*R<R
print('PASS: unique simple characteristic zero in disk',float(a[0]),float(a[1]),'radius',float(R))
print('center residual bound',float(l1(G)+err),'derivative lower bound',float(max(abs(x) for x in Gp)-err))
