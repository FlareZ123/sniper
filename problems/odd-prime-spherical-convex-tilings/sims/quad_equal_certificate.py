#!/usr/bin/env python3
"""Exact rational certificate excluding every repeated side in the four p=13
quadrilateral angle candidates. Floats propose brackets only; all decisions
that exclude an actual nondegenerate shape are rational or analytic.
"""
from fractions import Fraction as F
from math import sin,cos,atan2,sqrt,acos,pi,floor
from triangle_side_certificate import PI,add,mul,scale,div,trig
from functools import lru_cache
trig=lru_cache(None)(trig)

CANDIDATES=((3,8,9,10),(4,5,10,11),(4,6,9,11),(4,7,9,10))
ORDERS=((0,1,2,3),(0,1,3,2),(0,2,1,3))
TMAX=(10,2,6,2)

def neg(a):return scale(a,-1)
def sub(a,b):return add(a,neg(b))
def divide(a,b):
 if b[1]<0:return div(neg(a),neg(b))
 return div(a,b)
def C(a):return trig(scale(PI,abs(a)),'cos')
def S(a):return trig(scale(PI,a),'sin')

def adjacent(aa,i):
 # The equal corner is B; opposite D; neighbors A,C.
 a,b,c,d=[aa[(i+j)%4] for j in (-1,0,1,2)]
 if d+abs(a-c)>=1:return None
 lo=max(F(0),(1-b)/2,(a+c-d-1)/2)
 hi=min(a,c,(1+b)/2,(a+c+d-1)/2)
 if lo>=hi:return None
 K=div(add(C(d),C(a-c)),add((F(1),F(1)),C(b)))
 assert K[0]>0
 # Strictly decreasing f(theta)=sin(A-theta)sin(C-theta)/sin(theta)^2.
 A,B,CC,D=[float(x)*pi for x in (a,b,c,d)]
 kk=(cos(D)+cos(A-CC))/(1+cos(B))
 q=sin(A)*sin(CC);r=-(sin(A)*cos(CC)+sin(CC)*cos(A));ss=cos(A)*cos(CC)-kk
 u=(-r+sqrt(r*r-4*q*ss))/(2*q);th=atan2(1,u)
 M=10**14;n=floor(M*th);left,right=F(n-2,M),F(n+3,M)
 assert scale(PI,lo)[1]<left<right<scale(PI,hi)[0]
 def f(t):
  x=(t,t);s=trig(x,'sin')
  return div(mul(trig(sub(scale(PI,a),x),'sin'),trig(sub(scale(PI,c),x),'sin')),mul(s,s))
 assert f(left)[0]>K[1] and f(right)[1]<K[0]
 theta=(left,right)
 ang1=(theta,scale(PI,b),theta)
 ang2=(sub(scale(PI,a),theta),scale(PI,d),sub(scale(PI,c),theta))
 def side(angles,i):
  j,k=(i+1)%3,(i+2)%3
  co=[trig(x,'cos') for x in angles];si=[trig(x,'sin') for x in angles]
  ratio=div(add(co[i],mul(co[j],co[k])),mul(si[j],si[k]))
  approx=acos(float((ratio[0]+ratio[1])/2));M=10**9;n=floor(M*approx)
  lo,hi=F(n-2,M),F(n+3,M)
  assert F(0)<lo<hi<PI[0]
  assert trig((lo,lo),'cos')[0]>ratio[1]
  assert trig((hi,hi),'cos')[1]<ratio[0]
  return lo,hi
 # Three length classes: equal pair, then the two other sides.
 return side(ang1,0),side(ang2,0),side(ang2,2)

def opposite_impossible(aa,i):
 a,b,c,d=[1-aa[(i+j+1)%4] for j in range(4)]
 if (b-a)*(c-d)>=0:return 'same sign'
 # With u=cos(a+b),v=cos(a-b),s=cos(c+d),t=cos(c-d),
 # K1(x-u)(t-x)=K2(x-s)(v-x), where Ki=(1-v)/(1-u), etc.
 if a+b==c+d:return 'equal sums, degenerate root'
 if abs(a-b)==abs(c-d):return 'equal differences, degenerate root'
 u,v,s,t=C(a+b),C(a-b),C(c+d),C(c-d)
 one=(F(1),F(1));k1=div(sub(one,v),sub(one,u));k2=div(sub(one,t),sub(one,s))
 den=sub(k2,k1);assert den[0]>0 or den[1]<0
 x=divide(sub(mul(mul(k2,s),v),mul(mul(k1,u),t)),den)
 assert x[1]<max(u[0],s[0]) or x[0]>min(v[1],t[1]),(aa,i,x)
 return 'strictly outside diagonal interval'

def all_relations(B,N):
 M=10**9;ends=[(int(M*a),int(M*b)) for a,b in B]
 assert all((F(a,M),F(b,M))==x for (a,b),x in zip(ends,B))
 tested=0;least=None
 for a in range(-N,N+1):
  for b in range(-(N-abs(a)),N-abs(a)+1):
   lim=N-abs(a)-abs(b)
   for c in range(-lim,lim+1):
    co=(a,b,c)
    if not any(co):continue
    lo=sum(x*y[0 if x>=0 else 1] for x,y in zip(co,ends));hi=sum(x*y[1 if x>=0 else 0] for x,y in zip(co,ends))
    assert lo>0 or hi<0,(B,co,lo,hi)
    margin=min(abs(lo),abs(hi));least=margin if least is None else min(least,margin);tested+=1
 return tested,F(least,M)

def q1_short_side_certificate():
 # Polar sides a=10pi/13,d=3pi/13 sum pi, b,c=5pi/13,4pi/13.
 xlo=C(F(9,13));xhi=C(F(7,13));one=(F(1),F(1))
 assert xlo[1]<xhi[0]<0
 d=F(3,13);cd,sd=C(d),S(d)
 cospsi2=mul(div(mul(cd,cd),mul(sd,sd)),div(add(one,xlo),sub(one,xlo)))
 bound=trig((F(47,50),F(47,50)),'cos');assert bound[0]>0
 assert cospsi2[0]>mul(bound,bound)[1]
 for b,c in [(F(5,13),F(4,13)),(F(4,13),F(5,13))]:
  cb,cc,sb,sc=C(b),C(c),S(b),S(c)
  num=sub(cc,mul(cb,xhi));assert num[0]>0
  den=mul(mul(sb,sb),sub(one,mul(xhi,xhi)))
  costheta2=div(mul(num,num),den)
  bound=trig((F(26,25),F(26,25)),'cos');assert bound[0]>0
  assert costheta2[0]>mul(bound,bound)[1]
  cosphi=div(sub(xhi,mul(cb,cc)),mul(sb,sc))
  bound=trig((F(2),F(2)),'cos')
  assert cosphi[1]<bound[0]
 print('Q1 SHORT SIDE: theta<1.04, psi<0.94, phi>2.00; hence phi>theta+psi',flush=True)

if __name__=='__main__':
 total=0
 for ang,N in zip(CANDIDATES,TMAX):
  aa0=tuple(F(x,13) for x in ang);adj=opp=0;checks=0
  for cyc in ORDERS:
   aa=tuple(aa0[i] for i in cyc)
   for i in range(4):
    B=adjacent(aa,i)
    if B is None:continue
    adj+=1;n,margin=all_relations(B,N+2);checks+=n
    print('ADJ',ang,cyc,i,[(str(a),str(b)) for a,b in B],n,'margin',float(margin),flush=True)
   for i in range(2):
    why=opposite_impossible(aa,i);opp+=1;print('OPP',ang,cyc,i,why,flush=True)
  total+=checks;print('RESULT',ang,'adjacent shapes',adj,'opposite excluded',opp,'relations',checks,flush=True)
 print('TOTAL RELATIONS',total)
 q1_short_side_certificate()
