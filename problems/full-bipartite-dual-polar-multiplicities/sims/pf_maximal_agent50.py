"""Maximal PF order: exact certificates for all fixed exceptional pairs.
Run from sims/ with Python 3; optional row indices (0..12) select cases.
No external libraries. Imports the pinned A35 dyadic arithmetic and A50 edge helpers.
"""
import pf4_interval_agent35 as a
from pf4_interval_agent35 import I,Bounds,gv,shift
from pf5_edge_agent50 import poly,interpolate
from functools import lru_cache
import sys,time

# Increase precision before constructing any intervals. This changes neither
# the rounding rules nor the analytic inequalities of the imported module.
a.SCALE=1<<512
S=a.SCALE
a.ZERO=I.rat(0);a.ONE=I.rat(1);a.TWO=I.rat(2);a.THREEFOURTH=I.rat(3,4)
ONE=a.ONE

# q,E, eventual maximal order R, first rank D0, tail cutoffs K,T,
# finite exceptional ranks preceding D0 (unlisted ranks are real-rooted).
ROWS=[
 (2,3,4,2,12,16,{}),
 (2,5,7,6,12,16,{2:11,3:8,4:8,5:8}),
 (2,6,10,5,24,32,{2:25,3:13,4:11}),
 (2,7,14,6,24,32,{3:23,4:17,5:15}),
 (2,8,23,9,29,32,{4:43,5:29,6:25,7:24,8:24}),
 (3,2,2,2,12,16,{}),
 (3,4,11,4,13,16,{2:17,3:12}),
 (4,3,8,3,12,16,{2:7}),
 (5,2,3,3,12,16,{2:2}),
 (6,2,4,3,12,16,{2:3}),
 (7,2,5,4,12,16,{2:3,3:4}),
 (8,2,6,3,12,16,{2:4}),
 (9,2,10,4,24,32,{2:4,3:9}),
]
TRANSIENT=[(10,2,2,5),(10,2,3,10),(11,2,2,7),(12,2,2,11)]

class B(Bounds):
 @lru_cache(None)
 def ss(self,k,t):
  # Same analytic term ratio and remainder as A35, with longer truncation.
  u=self.u(k);n,tail=t;Q,s=self.Q,self.s
  assert n>=0
  H=min(n//2,32)
  z=ONE;term=ONE
  for h in range(1,H+1):
   term=term*s**2*self.power(2*h-2)*u/((1-self.power(h))*(1-u*self.power(h))*self.r(shift(t,-2*h+1))*self.r(shift(t,-2*h+2)))
   z=z+term
  if tail or n//2>H:
   b=(ONE if self.small else I.rat(4,3))*s**2*u/((1-Q)*(1-u*Q))
   tailbound=b**(H+1)*self.power(H*(H+1))/(1-b*self.power(2*H+2))
   z=I(z.l,z.h+tailbound.h)
  return z
 @lru_cache(None)
 def f(self,r,k,t):
  # Normalized solid determinant a_r, with boundary sentinel 1.
  if t[0]<=0 and not t[1]:return ONE
  if r<=1:return ONE
  x=self.x(k,t)
  assert 0<=x.l<=x.h<S
  if r==2:return 1-x
  def nei(j):
   if k[1]:return shift(k,j),shift(t,-j)
   z=(abs(k[0]+j),False);return z,shift(t,k[0]-z[0])
  if r==3:
   return gv(x,self.x(*nei(-1)),self.x(*nei(1)))
  b=self.f(r-1,k,t);l=self.f(r-1,*nei(-1));h=self.f(r-1,*nei(1));d=self.f(r-2,k,t)
  assert min(b.l,l.l,h.l,d.l)>0,(r,k,t)
  return (b**2-x**(r-1)*l*h)/d

def tails(q,E,R,K,T):
 assert min(K,T)>=R+2
 b=B(I.rat(1,q),I.rat(1,E),E>=q)
 cells=[((K,True),(j,False)) for j in range(1,T)]+[((i,False),(T,True)) for i in range(K)]+[((K,True),(T,True))]
 for k,t in cells:
  assert b.f(R,k,t).l>0,(q,E,R,k,t)
 for f in [b.power,b.u,b.r,b.ss,b.x,b.f]:f.cache_clear()
 return len(cells)

def exact(q,E,D,R,negative):
 p=poly(q,E,D);a=[1]*len(p);b=p
 for r in range(2,R+2 if negative else R+1):
  c=[1]*len(p)
  for i in range(1,len(p)-1):
   z=b[i]**2-b[i-1]*b[i+1]
   assert a[i]>0 and z%a[i]==0
   c[i]=z//a[i]
  if r<=R:assert min(c)>0,(q,E,D,R,r)
  else:assert min(c)<0,(q,E,D,R,r)
  a,b=b,c

def verify(row):
 q,E,R,D,K,T,special=row
 n=tails(q,E,R,K,T)
 for d,r in special.items():exact(q,E,d,r,True)
 for d in range(D,K+T-1):exact(q,E,d,R,False)
 V=(q**(D-1)-1)//(q-1);p=interpolate(q,E,R+1,V)
 assert p[0]<0 and all(c<=0 for c in p),(q,E,R,D)
 print(q,E,'R',R,'D>=',D,'tail cells',n,'finite ranks',K+T-1-D+len(special),'PASS',flush=True)

if __name__=='__main__':
 for i in map(int,sys.argv[1:] or range(len(ROWS))):verify(ROWS[i])
 for q,E,D,R in TRANSIENT:
  exact(q,E,D,R,True);print(q,E,D,R,'transient PASS',flush=True)
