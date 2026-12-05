"""Independent exact integer enclosure of the corner characteristic function."""
from fractions import Fraction as F
from math import isqrt
Q=10**36

def mul(p,q):
 c=[F(0)]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):c[i+j]+=a*b
 return c

def coeff(N):
 p=[F(1)];out=[F(0)]*(2*N-1);a=F(1);w=[F(1,2),F(-1,2),F(-1,2)]
 for n in range(N):
  for j,v in enumerate(p):out[j]+=a*v
  p=mul(p,w);a*=F(2*n+5,2*n+2)
 fac=F(isqrt(2*Q*Q),8*Q)
 return [fac*v for v in out]

def value(P,a,b,d,der=False):
 # Exact floor for each component of each summand, no floating arithmetic.
 re=Q if der else (Q*a)//d;im=0 if der else (Q*b)//d
 for j,p in enumerate(P):
  for k,s,w in ((3,1,2),(4,1,1),(1,-1,1),(2,-1,2)):
   x=(j+k)*d+s*a;y=s*b;den=x*x+y*y
   if der:
    c=F(9*s*w,16)*p;u=c.numerator*Q*d*d;v=c.denominator*den*den
    re+=u*(x*x-y*y)//v;im+=u*(-2*x*y)//v
   else:
    c=F(-9*w,16)*p;u=c.numerator*Q*d;v=c.denominator*den
    re+=u*x//v;im+=u*(-y)//v
 return re,im

def err(N,W):return W*(F(2*N*N+8*N+12,2**N)+F(6,8*Q))+F(2*(4*(2*N-1)+1),Q)

W=F(2,1)/F(305,100)+1/F(405,100)+1/F(25,100)+2/F(125,100)
W1=2/F(305,100)**2+1/F(405,100)**2+1/F(25,100)**2+2/F(125,100)**2
assert F(9,16)*W<4 and 1+F(9,16)*W1<11
p=coeff(56);assert err(56,W)<F(1,10**11)
# Counterclockwise polygon, rational vertices at spacing .01.
pts=[(a,-400) for a in range(5,75)]+[(75,b) for b in range(-400,400)]+[(a,400) for a in range(75,5,-1)]+[(5,b) for b in range(400,-400,-1)]
v=[value(p,a,b,100) for a,b in pts];margin=min(max(abs(x),abs(y)) for x,y in v)
assert margin>Q//5
wind=0
for (x,y),(X,Y) in zip(v,v[1:]+v[:1]):
 det=x*Y-X*y
 if y<=0<Y and det>0:wind+=1
 if Y<=0<y and det<0:wind-=1
assert len(v)==1740 and wind==2
print('winding PASS',len(v),float(F(margin,Q)),wind)
# Rouché disk at the exact proposed center.
P=coeff(80);a=434580909082974;b=372901481658448;d=10**15
ww=2/F(343,100)+1/F(443,100)+1/F(56,100)+2/F(156,100)
ww1=2/F(343,100)**2+1/F(443,100)**2+1/F(56,100)**2+2/F(156,100)**2
assert max(ww,ww1)<6
assert err(80,max(ww,ww1))<F(1,10**18)
x,y=value(P,a,b,d);X,Y=value(P,a,b,d,True)
# Exact L1 upper bound and Euclidean lower bound, respectively.
res=F(abs(x)+abs(y),Q)+F(1,10**18)
assert res<F(1,10**14)
assert X*X+Y*Y>(Q+10**18)**2
W2=4/F(343,100)**3+2/F(443,100)**3+2/F(56,100)**3+4/F(156,100)**3
assert F(9,16)*W2<10
rho=F(1,10**12);assert res+5*rho*rho<rho
print('Rouche PASS',float(res),float(F(X*X+Y*Y,Q*Q)))
