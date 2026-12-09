"""Exact rational outward-cap witness: beats every nonnegative affine test.
Physical meridian t=L*x, |z|<=r(x); m=20; r vertices (0,0),(2/5,1),(1,17/20).
The ratio below is scaled by 1/L. Every integral and square-root enclosure is rational.
"""
from fractions import Fraction as F
m=20; L=F(1,1000); q=F(3,5); k=F(1001,1000)
knots=[(F(0),F(0)),(F(2,5),F(1)),(F(1),F(17,20))]

def add(a,b):
 c=[F(0)]*max(len(a),len(b))
 for i,v in enumerate(a):c[i]+=v
 for i,v in enumerate(b):c[i]+=v
 return c

def mul(a,b):
 c=[F(0)]*(len(a)+len(b)-1)
 for i,v in enumerate(a):
  for j,w in enumerate(b):c[i+j]+=v*w
 return c

def scale(a,s):return [v*s for v in a]
def power(a,n):
 p=[F(1)]
 for _ in range(n):p=mul(p,a)
 return p

def integral(p,a,b):return sum((v*(b**(i+1)-a**(i+1))/(i+1) for i,v in enumerate(p)),F(0))
def ev(p,t):return sum((v*t**i for i,v in enumerate(p)),F(0))

def affine(f):
 N=F(0);Dlo=F(0);Dhi=F(0)
 for (a,u),(b,v) in zip(knots,knots[1:]):
  slope=(v-u)/(b-a);r=[u-slope*a,slope]
  N+=integral(mul(f,power(r,m)),a,b)/m
  Z=integral(mul(f,power(r,m-1)),a,b);assert Z>=0
  Dlo+=abs(slope)*Z;Dhi+=(abs(slope)+L*L/(2*abs(slope)))*Z
 for t,r in (knots[0],knots[-1]):
  C=ev(f,t)*r**m/m;Dlo+=C;Dhi+=C
 return N/Dhi,N/Dlo

def cap():
 N=F(0);Dlo=F(0);Dhi=F(0);g=[k/q,-1/q]
 for (a,u),(b,v) in zip(knots,knots[1:]):
  slope=(v-u)/(b-a);r=[u-slope*a,slope];d=add(r,scale(g,-1))
  assert ev(g,a)>=0 and ev(g,b)>=0
  if ev(d,a)<=0 and ev(d,b)<=0:continue
  if ev(d,a)<0:a=-d[0]/d[1]
  if ev(d,b)<0:b=-d[0]/d[1]
  poly=add(add(scale(power(r,m+1),F(1,m+1)),scale(mul(g,power(r,m)),F(-1,m))),scale(power(g,m+1),F(1,m*(m+1))))
  N+=q*integral(poly,a,b)
  Z=q*integral(mul(d,power(r,m-1)),a,b);assert Z>=0
  Dlo+=abs(slope)*Z;Dhi+=(abs(slope)+L*L/(2*abs(slope)))*Z
 for t,r in (knots[0],knots[-1]):
  g0=ev(g,t)
  if r>g0:
   C=q*(r**(m+1)/(m+1)-g0*r**m/m+g0**(m+1)/(m*(m+1)))
   assert C>=0;Dlo+=C;Dhi+=C
 return N/Dhi,N/Dlo

if __name__=='__main__':
 for name,interval in [('outward cap',cap()),('axial x',affine([F(0),F(1)])),('axial 1-x',affine([F(1),F(-1)])),('mass ratio',affine([F(1)]))]:
  print(name,tuple(float(v) for v in interval))
 assert cap()[0]>F(13,100)
 assert affine([F(0),F(1)])[1]<F(3,25)
 assert affine([F(1),F(-1)])[1]<F(3,25)
 assert affine([F(1)])[1]<F(3,25)
 # Nonlinear axial witness (x-2/5)_+ exceeds the cap upper bound.
 (a,u),(b,v)=knots[1:];slope=(v-u)/(b-a);r=[u-slope*a,slope];f=[-a,F(1)]
 N=integral(mul(f,power(r,m)),a,b)/m
 Z=integral(mul(f,power(r,m-1)),a,b);C=ev(f,b)*v**m/m
 Dlo=abs(slope)*Z+C;Dhi=(abs(slope)+L*L/(2*abs(slope)))*Z+C
 print('nonlinear axial x-2/5',float(N/Dhi),float(N/Dlo))
 assert N/Dhi>F(4,25) and cap()[1]<F(7,50)
 print('PASS: outward cap > both affine endpoint ratios, but nonlinear axial hinge > outward cap')
