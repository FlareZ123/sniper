"""Exact argument-principle polygon for the Reuleaux characteristic function."""
from fractions import Fraction as F
from math import isqrt
# G(alpha)=alpha-9/16*int[(u^(alpha+2)(u+2)+u^(-alpha)(1+2u))/D^(5/2)]du.
# Grid rectangle Re alpha in [1/20,3/4], |Im alpha|<=4.
N=48;p=[F(1)];a=F(1);P=[F(0)]*(2*N-1)
for n in range(N):
 for j,b in enumerate(p):P[j]+=a*b
 q=[F(0)]*(len(p)+2)
 for j,b in enumerate(p):q[j]+=b/2;q[j+1]-=b/2;q[j+2]-=b/2
 p=q;a*=F(2*n+5,2*n+2)
T=F(2*N*N+8*N+12,2**N)
W=F(2)/F(305,100)+F(1)/F(405,100)+F(1)/F(25,100)+F(2)/F(125,100)
W1=F(2)/F(305,100)**2+F(1)/F(405,100)**2+F(1)/F(25,100)**2+F(2)/F(125,100)**2
assert F(9,16)*W<4 # outside rectangle, no zeros
assert 1+F(9,16)*W1<11 # derivative bound on closed strip
# Round the polynomial factor including sqrt(2)/8; approximate sqrt2 with a proven lower bound.
Q=10**30;fac=F(isqrt(2*Q*Q),8*Q)*F(9,16)
# Sum all reciprocals using integer floors (error < 4*len(P)/Q per coordinate).
C=[(j, (fac*v).numerator, (fac*v).denominator) for j,v in enumerate(P)]
# polynomial tail error <= W*T; sqrt error <= W*6/(8Q)*9/16, arithmetic <= 8len(P)/Q.
assert W*T+W*6/F(8*Q)+F(8*len(P),Q)<F(1,10**9)

def G(x,y):
 # alpha=(x+i*y)/100; return integer point on scale Q.
 re=x*(Q//100);im=y*(Q//100)
 for j,n,d in C:
  for offset,sgn,w in [(j+3,1,2),(j+4,1,1),(j+1,-1,1),(j+2,-1,2)]:
   r=100*offset+sgn*x;t=sgn*y;den=d*(r*r+t*t);num=Q*100*n*w
   re-=num*r//den;im+=num*t//den
 return re,im
# Counterclockwise boundary, segments of length 1/100.
path=[(x,-400) for x in range(5,75)]+[(75,y) for y in range(-400,400)]+[(x,400) for x in range(75,5,-1)]+[(5,y) for y in range(400,-400,-1)]
pts=[G(*z) for z in path]
# Entire G-curve and chord in the same disk of radius .11+2e-9, away from zero.
margin=min(max(abs(x),abs(y)) for x,y in pts)
assert margin>Q//5
wind=0
for (x,y),(u,v) in zip(pts,pts[1:]+pts[:1]):
 cross=x*v-y*u
 if y<=0<v and cross>0:wind+=1
 if v<=0<y and cross<0:wind-=1
assert wind==2
print('PASS: boundary segments',len(path),'min max-component',margin/Q,'winding',wind)
