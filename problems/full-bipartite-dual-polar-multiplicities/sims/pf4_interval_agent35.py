from functools import lru_cache
from fractions import Fraction
import sys,time
SCALE=1<<48
class I:
 __slots__=('l','h')
 def __init__(self,l,h=None):self.l=l;self.h=l if h is None else h;assert self.l<=self.h
 @staticmethod
 def rat(n,d=1):return I(n*SCALE//d,-(-n*SCALE//d))
 def __add__(a,b):
  if isinstance(b,int):b=I.rat(b)
  return I(a.l+b.l,a.h+b.h)
 __radd__=__add__
 def __neg__(a):return I(-a.h,-a.l)
 def __sub__(a,b):return a+-b if isinstance(b,I) else a+(-b)
 def __rsub__(a,b):return -a+b
 def __mul__(a,b):
  if isinstance(b,int):b=I.rat(b)
  p=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
  return I(min(p)//SCALE,-(-max(p)//SCALE))
 __rmul__=__mul__
 def __truediv__(a,b):
  if isinstance(b,int):b=I.rat(b)
  if b.l<=0:raise ValueError('denominator')
  return a*I(SCALE*SCALE//b.h,-(-SCALE*SCALE//b.l))
 def __rtruediv__(a,b):return I.rat(b)/a
 def __pow__(a,n):
  assert n>=0
  if n==0:return I.rat(1)
  if n==1:return a
  if a.l>=0:
   # endpoint powers, exact outward rounding
   den=SCALE**(n-1)
   return I(a.l**n//den,-(-a.h**n//den))
  return a*a**(n-1)
 def meet(a,b):return I(max(a.l,b.l),min(a.h,b.h))
 def __repr__(a):return '[%.9f,%.9f]'%(a.l/SCALE,a.h/SCALE)
ZERO=I.rat(0); ONE=I.rat(1); TWO=I.rat(2); THREEFOURTH=I.rat(3,4)
# Central indices: (n,False) exact, (n,True) all integers >=n.
def shift(v,d):return (v[0]+d,v[1])
class Bounds:
 def __init__(self,Q,s,small):
  self.Q=Q;self.s=s;self.small=small
 @lru_cache(None)
 def power(self,n):return self.Q**n
 @lru_cache(None)
 def u(self,k):
  n,tail=k;p=self.power(n)
  return I(0,p.h) if tail else p
 @lru_cache(None)
 def r(self,v):
  j,tail=v;Q,s=self.Q,self.s
  assert j>=1
  if tail:
   if self.small:return I(SCALE,(1/(1-self.power(j))).h)
   if j>=4:
    d=THREEFOURTH**(j-4)
    return I(max(THREEFOURTH.l,SCALE-d.h),min(2*SCALE,SCALE+d.h))
   return I(THREEFOURTH.l,2*SCALE) if j>=2 else I(I.rat(1,2).l,2*SCALE)
  if j==1:r=(1-s)/(1-Q)
  else:r=(1+s*(1/self.r((j-1,False))-1))/(1-self.power(j))
  # prior exact global ratio bounds
  r=r.meet(I(I.rat(1,2).l if j==1 else THREEFOURTH.l,2*SCALE))
  if self.small:r=r.meet(I(SCALE,(1/(1-self.power(j))).h))
  return r
 @lru_cache(None)
 def ss(self,k,t):
  u=self.u(k);n,tail=t;Q,s=self.Q,self.s
  assert n>=0
  H=min(n//2,5)
  a=ONE;term=ONE
  for h in range(1,H+1):
   term=term*s**2*self.power(2*h-2)*u/((1-self.power(h))*(1-u*self.power(h))*self.r(shift(t,-2*h+1))*self.r(shift(t,-2*h+2)))
   a=a+term
  if tail or n//2>H:
   b=(ONE if self.small else I.rat(4,3))*s**2*u/((1-Q)*(1-u*Q))
   # For h>=H+1, successive bound terms have ratio <= b Q^(2H+2).
   tailbound=b**(H+1)*self.power(H*(H+1))/(1-b*self.power(2*H+2))
   a=I(a.l,a.h+tailbound.h)
  return a
 @lru_cache(None)
 def x(self,k,t):
  n,tail=t
  if n<=0 and not tail:return ZERO
  Q,s=self.Q,self.s
  if k==(0,False):
   x=(s/(1-Q)*self.ss((1,False),shift(t,-1))/(self.r(t)*self.ss(k,t)))**2
  else:
   u=self.u(k)
   x=Q*(1-u)/(1-u*Q)*(self.r(shift(t,1))/self.r(t))*self.ss(shift(k,-1),shift(t,1))*self.ss(shift(k,1),shift(t,-1))/self.ss(k,t)**2
  return x
 def xs(self,k,t,radius):
  k0,kt=k;t0,tt=t
  out=[]
  for j in range(-radius,radius+1):
   if kt:kk=shift(k,j);ttt=shift(t,-j)
   else:kk=(abs(k0+j),False);ttt=shift(t,k0-kk[0])
   out.append(self.x(kk,ttt))
  return out

def gv(x,y,z):
 # g monotone decreasing in x and increasing in y,z on the unit cube.
 if any(a.l<0 or a.h>SCALE for a in (x,y,z)):raise ValueError('unit cube')
 def ev(a,b,c):return 1-2*a+a*a*(b+c-b*c)
 l=ev(I(x.h),I(y.l),I(z.l)).l
 h=ev(I(x.l),I(y.h),I(z.h)).h
 return I(l,h)
def test(B,k,t):
 try:
  x=B.xs(k,t,2)
  g=[gv(x[i],x[i-1],x[i+1]) for i in [1,2,3]]
  if min(a.l for a in g)<0:return False
  v=I(g[1].l)**2-I(x[2].h)**3*I(g[0].h)*I(g[2].h)
  return v.l>0
 except (ValueError,AssertionError):return False

def indices(K=12,T=24,minimum=2,maximum=None):
 ks=[(k,False) for k in range(K+2)]+[(K+2,True)]
 ts=[(t,False) for t in range(1,T+2)]+[(T+2,True)]
 return [(k,t) for k in ks for t in ts if k[0]+t[0]>=minimum and (maximum is None or (not k[1] and not t[1] and k[0]+t[0]<=maximum))]

def cell(qlo,qhi,slo,shi,small,ix,depth=0,maxdepth=22):
 B=Bounds(I(qlo,qhi),I(slo,shi),small)
 fail=[(k,t) for k,t in ix if not test(B,k,t)]
 # Clear memo caches (per-instance methods use global function cache).
 for f in [B.power,B.u,B.r,B.ss,B.x]:f.cache_clear()
 stats[0]+=1;stats[1]+=len(ix);stats[2]=max(stats[2],depth);stats[3]+=len(ix)-len(fail)
 if not fail:return
 if depth>=maxdepth or max(qhi-qlo,shi-slo)<=1:
  print('FAILED',depth, (I(qlo,qhi),I(slo,shi)),fail[:20],flush=True);raise RuntimeError('unproved')
 if qhi-qlo>=shi-slo:
  m=(qhi+qlo)//2
  cell(qlo,m,slo,shi,small,fail,depth+1,maxdepth);cell(m,qhi,slo,shi,small,fail,depth+1,maxdepth)
 else:
  m=(shi+slo)//2
  cell(qlo,qhi,slo,m,small,fail,depth+1,maxdepth);cell(qlo,qhi,m,shi,small,fail,depth+1,maxdepth)

if __name__=='__main__':
 regimes={
 'A':(I.rat(1,2).l,I.rat(1,2).h,0,I.rat(1,3).h,True,indices()),
 'B':(0,I.rat(1,3).h,0,I.rat(1,3).h,False,indices()),
 'C':(0,I.rat(1,6).h,I.rat(1,2).l,I.rat(1,2).h,False,indices(minimum=3)),
 'D':(0,I.rat(1,8).h,I.rat(1,2).l,I.rat(1,2).h,False,indices(minimum=2,maximum=2)),
 }
 for name in (sys.argv[1:] or regimes):
  stats=[0,0,0,0];start=time.monotonic();cell(*regimes[name]);print(name,'PASS',stats,'seconds',time.monotonic()-start,flush=True)
