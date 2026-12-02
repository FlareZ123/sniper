#!/usr/bin/env python3
"""Exact lower bound on Hellinger disagreement via scalar conditional quantiles.
SciPy proposes assignment; integer dual inequalities certify transport lower bound.
"""
from fractions import Fraction as Q
from math import factorial,isqrt
import numpy as np
from scipy.optimize import linear_sum_assignment
import sys
PI_LO=Q(314159265358979323846,10**20);PI_HI=Q(314159265358979323847,10**20)
T=1<<48;S=1<<18

def ceilq(x):return -(-x.numerator//x.denominator)
def cdiv(a,b):return -(-a//b)
def atb(x,n):
 p=sum(((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n)),Q(0));q=p+(-1)**n*x**(2*n+1)/(2*n+1)
 return min(p,q),max(p,q)
def trig(x):
 if x==0:return Q(0),Q(0),Q(1),Q(1)
 if x==1:return Q(0),Q(0),Q(-1),Q(-1)
 refl=x>Q(1,2)
 if refl:x=1-x
 t=PI_LO*x;v=PI_HI*x
 sl=sum(((-1)**j*t**(2*j+1)/factorial(2*j+1) for j in range(8)),Q(0))
 # At x=1/2, v may exceed pi/2; use exact sine/cosine values.
 if x==Q(1,2):return Q(1),Q(1),Q(0),Q(0)
 su=sum(((-1)**j*v**(2*j+1)/factorial(2*j+1) for j in range(9)),Q(0))
 cl=sum(((-1)**j*v**(2*j)/factorial(2*j) for j in range(10)),Q(0))
 cu=sum(((-1)**j*t**(2*j)/factorial(2*j) for j in range(11)),Q(0))
 return (sl,su,-cu,-cl) if refl else (sl,su,cl,cu)

def endpoints(m):
 l5,u5=atb(Q(1,5),18);l239,u239=atb(Q(1,239),6)
 assert PI_LO<16*l5-4*u239<16*u5-4*l239<PI_HI
 trigv=[trig(Q(i,m)) for i in range(m+1)]
 nl=[int(max(Q(0),s)*PI_LO*T/2) for s,u,c,d in trigv]
 nu=[ceilq(min(Q(1),u)*PI_HI*T/2) for s,u,c,d in trigv]
 # b(y)=(pi/2) sin(pi*y), monotone on each half (m even).
 blo=[min(nl[i:i+2]) for i in range(m)];bhi=[max(nu[i:i+2]) for i in range(m)]
 cl=[(c*T).numerator//(c*T).denominator for s,u,c,d in trigv]
 cu=[ceilq(d*T) for s,u,c,d in trigv]
 d0lo=[max(0,T-cu[i]) for i in range(m)];d0hi=[T-cl[i+1] for i in range(m)]
 d1lo=[max(0,T+cl[i+1]) for i in range(m)];d1hi=[T+cu[i] for i in range(m)]
 return blo,bhi,d0lo,d0hi,d1lo,d1hi

def intervals(m,L):
 assert m%2==0 and 1<=L<=8
 assert PI_HI*Q(m//2-1,m)<PI_LO/2
 assert 4*m*m*(L*S)**2 < 2**63
 blo,bhi,d0lo,d0hi,d1lo,d1hi=endpoints(m)
 low=np.zeros((m,m),dtype=np.int64);high=np.zeros_like(low)
 cap=L*S
 for i in range(m):
  for j in range(m):
   # k^2=b(y)/(1-cos(pi*s)) if y<s, and b(y)/(1+cos(pi*s)) otherwise.
   # If same bin, take union of both possible sign ranges.
   if j<i:dl,dh=d0lo[i],d0hi[i]
   elif j>i:dl,dh=d1lo[i],d1hi[i]
   else:dl,dh=min(d0lo[i],d1lo[i]),max(d0hi[i],d1hi[i])
   assert dh>0
   low[i,j]=min(cap,isqrt(S*S*blo[j]//dh))
   high[i,j]=cap if dl==0 else min(cap,isqrt(S*S*bhi[j]//dl)+1)
 assert np.all(low<=high)
 return low,high

def certify(m,L):
 lo,hi=intervals(m,L)
 rl=np.sort(lo,axis=1);ru=np.sort(hi,axis=1)
 cl=np.sort(lo,axis=0).T;cu=np.sort(hi,axis=0).T
 cost=np.empty((m,m),dtype=np.int64)
 # Each coordinate bin has uniform mass 1/m; quantile intervals are sorted endpoints.
 for i in range(m):
  gap=np.maximum(0,np.maximum(rl[i][None,:]-cu,cl-ru[i][None,:]))
  cost[i]=np.sum(gap*gap,axis=1)
 # Propose assignment, then compute exact integer dual. Only dual feasibility matters.
 ri,ci=linear_sum_assignment(cost);assert np.array_equal(ri,np.arange(m))
 d=cost-cost[ri,ci][:,None]
 v=np.zeros(m,dtype=np.int64)
 for _ in range(m):
  new=np.minimum(v,np.min(v[ci,None]+d,axis=0))
  if np.array_equal(new,v):break
  v=new
 u=np.min(cost-v[None,:],axis=1)
 assert np.all(u[:,None]+v[None,:]<=cost)
 val=Q(sum(map(int,u))+sum(map(int,v)),m*m*S*S)
 print(m,L,'H lower',float(val),'exact',val,'dual slack',sum(map(int,cost[ri,ci]))-sum(map(int,u))-sum(map(int,v)),flush=True)
 return val
if __name__=='__main__':
 m=int(sys.argv[1]) if len(sys.argv)>1 else 800;L=int(sys.argv[2]) if len(sys.argv)>2 else 4
 val=certify(m,L)
 if m==800 and L==4:assert val>Q(1,20)
