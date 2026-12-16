#!/usr/bin/env python3
"""Quotient-13 certificates. Uses the independently checkable ideal and lattice
   constructions in repunit_symbolic13 and repunit_finite13.
   Optional fpylll only proposes integer combinations; exact checks certify them.
"""
import argparse, sys, time
from fractions import Fraction as F
from math import gcd, isqrt
from functools import lru_cache
from sympy import integer_nthroot, Poly, symbols, QQ
import repunit_symbolic13 as sym
import repunit_finite13 as num
if hasattr(sys,'set_int_max_str_digits'):sys.set_int_max_str_digits(0)

# (cutoff, dimension, h,m,l), contiguous intervals of width 1/12.
TABLE13=[(64,8,3,1,0),(76,7,3,1,0),(107,7,3,1,0),
 (117,11,5,2,1),(135,12,5,2,1),(108,12,5,2,1),
 (166,12,5,2,1),(159,11,5,2,1),(173,11,5,2,1),
 (198,10,4,2,1),(214,12,5,3,1),(178,10,4,2,1),
 (185,12,5,3,2),(166,12,5,3,2),(166,12,5,3,2),
 (152,12,5,3,2),(186,8,3,2,1),(114,8,3,2,1),
 (152,8,3,2,1),(178,9,4,3,2),(118,9,4,3,2),(98,9,4,3,2)]

@lru_cache(None)
def interval_rows(i):
 S,d,h,m,l=TABLE13[i];b=F(1,2)+F(i,12);g=b+F(1,12)
 T=h+(2+b)*m+(1+2*b)*l
 low=F(9,10) if i==0 else F(1);up=F(11,10) if i==len(TABLE13)-1 else F(1)
 C=F(100,99)**(h+m+l)*12**max(h,l)*low**(-m-2*l)
 good=[];allrows=[]
 for row in sym.reduce(sym.base(13,d,(h,m,l)),g):
  gap=T-sym.wd(row,g)[0]
  if gap<=0:continue
  H=sym.certify(13,row,(h,m,l));allrows.append(H)
  N=C*sum(sum(abs(int(c)) for c in p.values())*up**j for j,p in enumerate(H))
  if 3**(S*gap.numerator)*N.denominator**gap.denominator>N.numerator**gap.denominator:good.append(H)
 w=sym.mod_witness(good) if good else None
 assert w is not None and w<=S,(i,S,w)
 return allrows

def symbolic(start=0,end=len(TABLE13)):
 assert F(1,2)+F(len(TABLE13),12)==F(7,3)
 for i in range(start,end):
  rows=interval_rows(i);print('SYMBOLIC',i,TABLE13[i],len(rows),flush=True)
 print('SYMBOLIC PASS',start,end,flush=True)

@lru_cache(None)
def evalrows(a,i):
 return [[int(p.evaluate(0,a)) if p else 0 for p in row] for row in interval_rows(i)]

def specialized(a,i,Y,X):
 """Use certified symbolic ideal combinations at the actual base and bound."""
 from math import lcm
 S,d,h,m,l=TABLE13[i];q=abs(a-1);b=a*(a-1)*Y-1;D=Y*(abs(a)*Y-1)
 T=q**h*b**m*D**l
 # gcd(q,d) divides 12; gcd(B,q*d)=1.
 ps=[]
 for p in evalrows(a,i):
  if any(p) and sum(abs(c)*X**j for j,c in enumerate(p))*12**max(h,l)<T:
   ps.append(p)
 return ps

def primitive_nonzero(p):
 p=num.primitive(p)
 while p and p[0]==0:p=p[1:]
 assert any(p)
 return p

K=symbols('K')
def exclude(ps,a,Y,X):
 ps=[primitive_nonzero(p) for p in ps if any(p)]
 if not ps:return False
 if num.modular_excludes(ps):return True
 # Exact rational polynomial gcd, followed by exact real-root isolation.
 # Any feasible integer root of all input polynomials is a root of this gcd.
 g=Poly.from_list(ps[0][::-1],K,domain=QQ)
 for p in ps[1:]:
  g=g.gcd(Poly.from_list(p[::-1],K,domain=QQ))
  if g.degree()==0:return True
 # Exact divisibility checks guard construction; gcd is exact over QQ.
 for p in ps:assert Poly.from_list(p[::-1],K,domain=QQ).rem(g).is_zero
 for (u,v),m in g.intervals(eps=QQ(1,2)):
  from sympy import ceiling,floor
  for k in range(int(ceiling(u)),int(floor(v))+1):
   if Y<=abs(k)<=X and g.eval(k)==0 and num.check(a,13,k):return False
 return True

exact_reduce=num.reduce_basis
try:
 from fpylll import IntegerMatrix, LLL
 def fast_reduce(b,exe=None):
  n=len(b);A=IntegerMatrix.from_matrix(b);U=IntegerMatrix.identity(n)
  LLL.reduction(A,U,delta=.75,method='wrapper')
  return [[int(U[i,j]) for j in range(n)] for i in range(n)]
 num.reduce_basis=fast_reduce
except ImportError:pass

def finite_interval(a,i,Y,X):
 count=0;dims=0;special=0;leaves=0
 while Y<=X:
  if X-Y<=5000:
   assert not num.search(a,13,Y,X);leaves+=1;break
  Z=X
  # Try the actual evaluated symbolic certificate before numeric LLL.
  ps=specialized(a,i,Y,Z)
  if exclude(ps,a,Y,Z):special+=1;break
  p=num.plan(a,13,Y,Z)
  while p is None and Z>Y:
   Z=(Y+Z)//2;p=num.plan(a,13,Y,Z)
  if p is None:
   assert not num.search(a,13,Y,Z);leaves+=1;Y=Z+1;continue
  ps,_=num.short_polys(a,Y,Z,p)
  assert exclude(ps,a,Y,Z),('certificate failure',a,i,Y,Z)
  count+=1;dims=max(dims,p[0]);Y=Z+1
 return count,dims,special,leaves

def run(a,s):
 lo,hi=num.bounds(a,13)
 assert all(not num.check(a,13,k) for k in (-3,4))
 if hi<=10000:
  assert not num.search(a,13,lo,hi);return (0,0,0,1,0)
 # x>=243 for the symbolic interval splitting; small s use exact numerical bounds.
 x=abs(a);Y=lo;count=dim=special=leaves=skip=0
 for i,(S,*_) in enumerate(TABLE13):
  gamma=F(1,2)+F(i+1,12)
  X=hi if i==len(TABLE13)-1 else min(hi,int(integer_nthroot(x**gamma.numerator,gamma.denominator)[0]))
  if Y<=X:
   if s>=S:
    interval_rows(i);skip+=1
   else:
    n,d,m,l=finite_interval(a,i,Y,X);count+=n;dim=max(dim,d);special+=m;leaves+=l
   Y=X+1
  if Y>hi:break
 assert Y>hi
 return count,dim,special,leaves,skip

def finite(start,end):
 count=dim=special=leaves=skip=0;now=time.monotonic()
 for s in range(start,end+1):
  for sg in (-1,1):
   n,d,m,l,b=run(sg*3**s,s);count+=n;dim=max(dim,d);special+=m;leaves+=l;skip+=b
  print('s',s,'numeric',count,'maxdim',dim,'specialized',special,'brute',leaves,'symbolic',skip,'elapsed',round(time.monotonic()-now,2),flush=True)
 print('FINITE PASS 13',start,end,count,dim,special,leaves,skip,flush=True)

if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('mode',choices=['symbolic','finite']);p.add_argument('start',type=int);p.add_argument('end',type=int);a=p.parse_args()
 if a.mode=='symbolic':symbolic(a.start,a.end)
 else:finite(a.start,a.end)
