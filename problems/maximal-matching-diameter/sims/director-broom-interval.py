from fractions import Fraction as F
from itertools import product
# interval arithmetic, rational exact
class I:
 def __init__(self,l,h=None):self.l=F(l);self.h=F(l if h is None else h);assert self.l<=self.h
 def __add__(a,b):
  if not isinstance(b,I):b=I(b)
  return I(a.l+b.l,a.h+b.h)
 __radd__=__add__
 def __neg__(a):return I(-a.h,-a.l)
 def __sub__(a,b):return a+-b if isinstance(b,I) else a+(-b)
 def __rsub__(a,b):return -a+b
 def __mul__(a,b):
  if not isinstance(b,I):b=I(b)
  t=[x*y for x,y in product((a.l,a.h),(b.l,b.h))];return I(min(t),max(t))
 __rmul__=__mul__
 def __truediv__(a,b):
  if not isinstance(b,I):b=I(b)
  assert b.l>0 or b.h<0
  return a*I(1/b.h,1/b.l)
 def __repr__(a):return str((float(a.l),float(a.h)))
N=50
A=[(1,0),(1,0),(1,1)]
for i in range(3,2*N+1):
 c=A[i-2][0]+A[i-3][0];s=A[i-2][1]+A[i-3][1]+c;A.append((c,s))
def alpha(i):return F(A[i][1],A[i][0])
def t(i):return F(A[i-1][0],A[i][0])
def delta(i):return alpha(i)-alpha(i-1)
r=I(F(132471795,10**8),F(132471796,10**8))
assert r.l**3-r.l-1<0<r.h**3-r.h-1
ell=(r+1)/(2*r+3)
gamma=2*ell+r/(r+1)*ell-1-(2*r)/(2*r+3)*ell
rho=I(F(1,1))/r
eps=F(1,100000)
E=I(-eps,eps);E2=2*E
largeT=rho+E;largeD=ell+E2
assert 4*F(2,3)**49*(7+2*49)/(1-4*F(2,3)**49)<eps
assert 4*(F(2,3)**49+F(2,3)**50)/(1-4*F(2,3)**50)<eps
# ensure error bounds decreasing (obvious ratio <= (2/3)*(109/107)<1)
print('ell',ell,'gamma',gamma,'t',largeT,'delta',largeD)

def check(L,ta,tb,td,da,db,dd):
 T=ta+tb; R=1+td;U=ta*da+tb*db;V=td*dd
 H=L*(2+T+R)+V-U
 G=L+V/(1+R)-U/(1+T)
 assert L.l>=0 and H.l>=0 and G.l>0,(L,H,G)
 return L.l,H.l,G.l
# small-small exact
best=[None]*3; arg=[None]*3
for a in range(2,N):
 for b in range(a,N):
  d=a+b-1
  vals=check(I(alpha(a)+alpha(b)-alpha(d)),I(t(a)),I(t(b)),I(t(d)),I(delta(a)),I(delta(b)),I(delta(d)))
  for i,val in enumerate(vals):
   if best[i] is None or val<best[i]:best[i]=val;arg[i]=(a,b)
print('small-small minima',[(str(x),y) for x,y in zip(best,arg)])
# small-large, use cancellation
best=[None]*3;arg=[None]*3
for a in range(2,N):
 L=I(alpha(a))-(a-1)*ell+E2
 vals=check(L,I(t(a)),largeT,largeT,I(delta(a)),largeD,largeD)
 for i,val in enumerate(vals):
  if best[i] is None or val<best[i]:best[i]=val;arg[i]=a
print('small-large minima',[(float(x),y) for x,y in zip(best,arg)])
# both-large
print('both-large lower bounds',[float(x) for x in check(ell+gamma+3*E,largeT,largeT,largeT,largeD,largeD,largeD)])
