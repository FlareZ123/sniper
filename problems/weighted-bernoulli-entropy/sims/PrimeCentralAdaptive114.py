#!/usr/bin/env python3
"""Exact amplitude-domain central gate; one length certificate propagates upward."""
from fractions import Fraction as F
from math import isqrt, factorial
S=1<<20

def lo_sqrt(x):return F(isqrt(x.numerator*S*S//x.denominator),S)
def hi_sqrt(x):return lo_sqrt(x)+F(1,S)
def atan_sum(x,n):return sum((-1)**k*x**(2*k+1)/F(2*k+1) for k in range(n))
plo=16*atan_sum(F(1,5),10)-4*atan_sum(F(1,239),11)
phi=16*atan_sum(F(1,5),11)-4*atan_sum(F(1,239),10)
assert F(314159,100000)<plo<phi<F(314160,100000)
def sinsum(x,n):return sum((-1)**k*x**(2*k+1)/factorial(2*k+1) for k in range(n))
def bounds(d,j):
 l=sinsum(j*plo/d,4);u=sinsum(j*phi/d,5)
 assert 0<l<u<1
 b=l*l;c=u*u
 return F(b.numerator*S//b.denominator,S),F(c.numerator*S//c.denominator+1,S)

def param(d,t):
 b1lo,_=bounds(d,1);b2lo,_=bounds(d,2);_,bmaxhi=bounds(d,(d-1)//2)
 w=1-t*t
 a=b1lo/(1-w*b1lo);b=bmaxhi/(1-bmaxhi)
 r1=hi_sqrt(1-w*b1lo);r2=hi_sqrt(1-w*b2lo);r12=hi_sqrt(r1*r2)
 R=b/a;root=hi_sqrt(R);K=(a+b)/(2*lo_sqrt(a*b))
 assert 1>r1>=r12>=r2>0 and root>=2
 return r1,r2,r12,R,root,K

def verify(d,n,t,cap=18):
 r1,r2,r12,R,root,K0=param(d,t)
 U=r1**n;P=(r1*r2)**n;Bmax=r12**n
 s=(d-1)//2;cnt=(d-1)*(d-2)-6
 assert F(n+1,n)*r1<1 and F(3*n+2,3*n-1)*r1<1 and F(n,n-1)*r1*r1<1
 nodes=direct=cubic=0;depth=0
 # Feasible dominant amplitudes A in [0,U]; secondary B <= min(A,P/A,Bmax).
 todo=[(F(0),U,0)]
 while todo:
  l,u,j=todo.pop();nodes+=1;depth=max(depth,j)
  b=min(u,Bmax,P/l) if l else min(u,Bmax)
  delta=2*(u+(s-1)*b)
  K=K0
  if l:
   x=min(F(1),b/l)
   K=min(K,hi_sqrt(1+(R-1)**2*((s-1)*x*x+F((s-1)*(s-2),2)*x**4)))
  if delta<1 and delta*(n+F(n-1,2)*K)<1-delta:
   direct+=1;continue
  # Six triples with two dominant frequencies. Other triples have >=2 secondary factors.
  special=min((2+R)*b,(root+F(1,2)/root)*u)
  # root is upper sqrt(R); x+1/(2x) increases for x>=1.
  other=cnt*root*b/4
  if l:other=min(other,cnt*R*b*b/(2*l))
  if delta<1 and F(3*n-1,2)*(special+other)+F(n-1,3)*K*delta**2/(1-delta)<1:
   cubic+=1;continue
  if j==cap:return None
  mid=(l+u)/2;todo.extend(((l,mid,j+1),(mid,u,j+1)))
 assert nodes==2*(direct+cubic)-1
 return nodes,direct,cubic,depth

def endpoint_checks(d,C):
 p=F(1,512);q=1-p;L=(d-1)//2
 z=F(d-1,2)/C**2+sum(F(d-r+1)/C**r for r in range(3,d+1))
 assert z<1
 M=d-1+C*7/q
 A=2*(1+p)/(1-3*p)+F(3,2)+2*p
 T=(1-3*p)/(1+p)
 assert A*M < (T/p-1)**2+2
 heat=(L-(d-1)*p)**(d-1)*F(255,256)**(512*L)/factorial(d-1)
 assert heat>2*(p/q)**2

if __name__=='__main__':
 for d,C,n,t,expected in ((11,F(31,10),91,F(5,32),(17,3,6,8)),(13,F(33,10),140,F(1,8),(19,3,7,8))):
  endpoint_checks(d,C)
  v=verify(d,n,t)
  assert v==expected
  print('PASS',d,'central cutoff',n,'t',t,'nodes/direct/cubic/depth',v,'endpoint PASS',flush=True)
