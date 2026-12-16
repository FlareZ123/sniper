#!/usr/bin/env python3
"""Exact rational k=7 uniform tail. All proof comparisons are Fraction/integer.
Lambda table credited to Agent 71's k7_root_filter_tail_agent71.py.
New bound uses a disjoint-subset maximum per cardinality j, not sum over s.
"""
from fractions import Fraction as Q
from math import comb,factorial
N=300
U=[Q(1,40),Q(1,20),Q(1,10),Q(1,5),Q(3,10),Q(1,2),Q(1)]
lam=[[897,897,893,854,715,434],[895,895,886,823,659,381],
     [889,889,868,774,588,323],[876,876,828,698,503,264],
     [861,861,788,640,448,230],[825,821,709,551,374,187],
     [776,683,552,414,274,132]]
cos=[Q(-1),Q(0),Q(1,2),Q(708,1000),Q(810,1000),Q(867,1000)]
M=256
SCALE=10**8

def mul(p,q):
 r=[Q(0)]*(len(p)+len(q)-1)
 for i,x in enumerate(p):
  for j,y in enumerate(q):r[i+j]+=x*y
 return r

def sub(p,q):
 r=p+[Q(0)]*max(0,len(q)-len(p))
 for i,y in enumerate(q):r[i]-=y
 return r

def bern_positive(p,u):
 d=len(p)-1
 b=[sum((p[j]*u**j*Q(comb(i,j),comb(d,j)) for j in range(i+1)),Q(0)) for i in range(d+1)]
 assert min(b)>=0

def ceil_root(x,a,D):
 # Exact ceiling of D*x^(1/a), divided by D.
 lo=0;hi=D
 while Q(hi,D)**a<x:hi*=2
 while lo<hi:
  m=(lo+hi)//2
  if Q(m,D)**a>=x:hi=m
  else:lo=m+1
 return Q(lo,D)

def check_ratios():
 x=Q(22,49);y=Q(471,350)
 assert 1-x*x/2+x**4/24-x**6/720>Q(9,10)
 assert x-x**3/6+x**5/120-x**7/5040+x**9/362880<Q(435,1000)
 assert 1-y*y/2+y**4/24<Q(232,1000)
 assert 2*Q(708,1000)**2>1 and Q(56,25)**2>5 and 4*Q(867,1000)**2>3
 # rho3(v)<=1-3v/5
 bern_positive(sub(mul([1,-2*Q(232,1000),1],[1,-Q(6,5),Q(9,25)]),[1,-Q(9,5),1]),Q(1))
 for u,row in zip(U,lam):
  for a,h in enumerate(row,1):
   h=Q(h,1000);assert 1-h*u>0
   p=[Q(0)]*15;p[0]=p[14]=1;p[7]=-2*cos[a-1]
   q=[Q(0)]*(2*a+1);q[0]=1;q[a]=-2*h;q[2*a]=h*h
   r=[Q(0)]*(2*a+1);r[0]=r[2*a]=1;r[a]=-Q(9,5)
   bern_positive(sub(mul(p,q),r),ceil_root(u,a,10**6))

def tail(N):
 zmin=Q(314,100)-Q(22,7)**3/(6*N*N)
 zmin/=Q(435,1000)+Q(22,7)/N
 # phase sample gives nv>=zmin; use rational floor to thousandths
 zmin=Q((zmin*1000).__floor__(),1000)
 base=Q(5,7)/(1+Q(3,5)*zmin/M)**M
 L=Q(0);maxcor=Q(0)
 for u,row in zip(U,lam):
  z0=max(N*L,zmin);best=[]
  for j in range(1,7):
   bounds=[]
   for s in range(j,7):
    a=7-s;h=Q(row[a-1],1000);p=Q(7*j,a)
    z=max(z0,M*p/(h*(M-p)))
    pa=Q(N)**(a*j-7*j)*z**(7*j)/(factorial(j)**a*(1+h*z/M)**(M*a))
    bounds.append(ceil_root(pa,a,SCALE))
   best.append(max(bounds))
  b=sum(best);maxcor=max(maxcor,b);L=u
  print('interval',u,'correction upper',float(b))
 print('N',N,'zmin',zmin,'base upper',float(base),'max correction',float(maxcor),'combined',float(base+maxcor))
 return base+maxcor<Q(2,7)

if __name__=='__main__':
 import sys
 check_ratios();n=int(sys.argv[1]) if len(sys.argv)>1 else N
 assert n>=14
 assert tail(n),'tail bound too weak'
 print('PASS: 42 exact ratio inequalities and 7*21 term ceilings, disjoint-cardinality maxima')
