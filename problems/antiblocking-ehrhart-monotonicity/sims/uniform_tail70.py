"""Exact rank/corank phase certificate for finitely many h, all dimensions/t.
No sampling, no floating point. See uniform-tail-phase-agent70.md.
"""
from fractions import Fraction as Q
from math import comb, prod
import sys

def unrestricted(d,h,t,e,j=0):
 s=h*(t-1)-e-j*t
 return comb(s+d,d) if s>=0 else 0

def count(d,h,t,e):
 return sum((-1)**j*comb(d,j)*unrestricted(d,h,t,e,j) for j in range(h))

def large_ok(d,h,e):
 if d<=5*h:return False
 M=h+1;m=d-h-e
 error=Q(0)
 for j in range(1,h):
  q=M*(h-j);p=M*h
  rat=Q(prod(range(q+1,p+1)),prod(range(m+q+1,m+p+1)))
  a=Q(h-j,h)
  error+=comb(d,j)*a**(h+e-1)*rat
 if error*Q(d-h,d-5*h)>=1:return False
 for t in range(2,M):
  A=unrestricted(d,h,t,e);B=unrestricted(d,h,t,e,1)
  if (A-d*B)*(t+1)**d<=unrestricted(d,h,t+1,e)*t**d:return False
 return True

def cutoff(h,e):
 lo=5*h;hi=6*h
 while not large_ok(hi,h,e):hi*=2
 while hi-lo>1:
  mid=(lo+hi)//2
  if large_ok(mid,h,e):hi=mid
  else:lo=mid
 assert large_ok(hi,h,e)
 return hi

def deriv(d,h,e):
 es=[1]
 for c in range(1-h-e,d-h-e+1):
  es=es+[0]
  for i in range(len(es)-1,0,-1):es[i]+=c*es[i-1]
 co=[(-1)**j*comb(d,j) for j in range(h)]
 return [i*es[i]*sum(co[j]*(h-j)**(d-i) for j in range(h)) for i in range(1,d+1)]

def signcert(p,M):
 while p and p[0]==0:p=p[1:]
 while p and p[-1]==0:p=p[:-1]
 if not p or p[0]<0:return False
 D=len(p)-1;scaled=[v*M**(D-i) for i,v in enumerate(p)]
 if scaled[0]+sum(min(v,0) for v in scaled[1:])>0:return True
 for k in range(D+1):
  v=sum(scaled[i]*comb(D-i,k-i) for i in range(k+1))
  if v<0:return False
 return True

def finite(d,h,e):
 sign=-1 if e==1 and d==2*h+1 else 1
 p=[sign*v for v in deriv(d,h,e)]; M=h+1
 while not signcert(p,M):
  M*=2
  if M>10000:raise RuntimeError(('no sign certificate',d,h,e))
 for t in range(2,M):
  a=count(d,h,t,e);b=count(d,h,t+1,e)
  assert sign*(a*(t+1)**d-b*t**d)>0,(d,h,e,t)
 return M

def main(H):
 total=0;steps=0;maxM=0
 for h in range(2,H+1):
  for e in [0,1]:
   D=cutoff(h,e);ms=[]
   for d in range(2*h+e,D):ms.append(finite(d,h,e))
   total+=len(ms);steps+=sum(m-2 for m in ms);maxM=max([maxM]+ms)
   print('h',h,'epsilon',e,'D',D,'finite dimensions',len(ms),'max t cutoff',max(ms,default=0),'steps',sum(m-2 for m in ms),flush=True)
 print('PASS',total,'dimension/rank cases;',steps,'integer steps; maximum cutoff',maxM,flush=True)
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 12)
