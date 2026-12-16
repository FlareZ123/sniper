#!/usr/bin/env python3
# Exact rational root-filter tail with individual angular terms and coupled n,v.
from fractions import Fraction as Q
from math import comb,factorial,lcm,log,exp,cos,pi,sin
from functools import lru_cache
import sys
k=int(sys.argv[1]);M=max(512,2*k*k)
pl,pu=Q(157,50),Q(22,7)
def coslo(x):return sum((-1)**i*x**(2*i)/factorial(2*i) for i in range(8))
def coshi(x):return sum((-1)**i*x**(2*i)/factorial(2*i) for i in range(9))
def sinhi(x):return x-x**3/6+x**5/120
D=10**7
c0=Q((D*coslo(pu/k)).__floor__(),D)
s0=Q((D*sinhi(pu/k)).__ceil__(),D)
def cosup(a,m):
 if m==a:return Q(-1)
 if 2*m==a:return Q(0)
 if 3*m==a:return Q(1,2)
 return Q((D*coshi(pl*m/a)).__ceil__(),D)
angles={a:[(m,1 if m==a else 2,cosup(a,m)) for m in range(1,a+1,2)] for a in range(1,k+1)}
U=[Q(1,2**i) for i in range(16,0,-1)]+[Q(5,8),Q(3,4),Q(7,8),Q(1)]
def mul(p,q):
 r=[Q(0)]*(len(p)+len(q)-1)
 for i,x in enumerate(p):
  if x:
   for j,y in enumerate(q):
    if y:r[i+j]+=x*y
 return r
def sub(p,q):
 r=p+[Q(0)]*max(0,len(q)-len(p))
 for i,y in enumerate(q):r[i]-=y
 return r
@lru_cache(None)
def btab(d):return [[comb(i,j) if i>=j else 0 for j in range(d+1)] for i in range(d+1)]
def bern_positive(p,u):
 d=len(p)-1
 q=[(j,p[j]*u**j/Q(comb(d,j))) for j in range(d+1) if p[j]]
 scale=lcm(*(x.denominator for j,x in q));q=[(j,int(x*scale)) for j,x in q]
 return all(sum(x*row[j] for j,x in q)>=0 for row in btab(d))
@lru_cache(None)
def ceil_root(x,a,D):
 lo=0;hi=D
 while Q(hi,D)**a<x:hi*=2
 while lo<hi:
  m=(lo+hi)//2
  if Q(m,D)**a>=x:hi=m
  else:lo=m+1
 return Q(lo,D)
def search_h(fn):
 lo,hi=0,10000
 while hi-lo>1:
  m=(lo+hi)//2
  if fn(Q(m,10000)):lo=m
  else:hi=m
 assert fn(Q(lo,10000))
 return Q(lo,10000)
def ratio(a,c,h,u):
 if a==k:
  return bern_positive(sub(mul([1,-2*c,1],[1,-2*h,h*h]),[1,-2*c0,1]),u)
 p=[Q(0)]*(2*k+1);p[0]=p[-1]=1;p[k]=-2*c
 q=[Q(0)]*(2*a+1);q[0]=1;q[a]=-2*h;q[-1]=h*h
 r=[Q(0)]*(2*a+1);r[0]=r[-1]=1;r[a]=-2*c0
 return bern_positive(sub(mul(p,q),r),ceil_root(u,a,10**7))
# Some cos upper bounds are negative, which only helps.  Exclude nearest pair for a=k.
lam=[]
for u in U:
 row={}
 for a in range(1,k+1):
  for m,mult,c in angles[a]:
   if a==k and m==1:continue
   h=search_h(lambda h:ratio(a,c,h,u));assert h>0
   row[a,m]=h
 lam.append(row)
 print('U',u,'nearest',[(a,int(row[a,1]*10000)) for a in range(1,k)],'base',[(m,int(row[k,m]*10000)) for m,mult,c in angles[k] if m>1],flush=True)
# Max of z^p (1+h*z/M)^(-M) on [lo,hi].
def maximize_z(p,h,lo,hi=None):
 z=max(lo,M*p/(h*(M-p)))
 if hi is not None:z=min(z,hi)
 return z

def term(N,u,z0,a,j,h,exact):
 p=Q(k*j,a);zcut=N*u;out=[]
 # n>=N and n>=z/u; split at z=N*u.
 if z0<=zcut:
  z=maximize_z(p,h,z0,zcut)
  if exact:
   x=Q(N)**(a*j-k*j)*z**(k*j)/(factorial(j)**a*(1+h*z/M)**(M*a));out.append(ceil_root(x,a,10**12))
  else:out.append(exp((j-float(p))*log(N)+float(p)*log(float(z))-log(factorial(j))-M*log(1+float(h*z/M))))
 z=maximize_z(Q(j),h,max(z0,zcut))
 if exact:
  x=u**(k*j-a*j)*z**(a*j)/(factorial(j)**a*(1+h*z/M)**(M*a));out.append(ceil_root(x,a,10**12))
 else:out.append(exp((float(p)-j)*log(float(u))+j*log(float(z))-log(factorial(j))-M*log(1+float(h*z/M))))
 return max(out)

def bounds(N,exact=False):
 zmin=(pl-pu**3/(6*N*N))/(s0+pu/N)
 L=Q(0);out=[]
 for u,row in zip(U,lam):
  z0=max(N*L,zmin)
  base=sum(Q(mult,k)/(1+row[k,m]*z0/M)**M if exact else mult/k*exp(-M*log(1+float(row[k,m]*z0/M))) for m,mult,c in angles[k] if m>1)
  corr=[]
  for j in range(1,k):
   vals=[]
   for s in range(j,k):
    a=k-s
    vals.append(sum(Q(mult,a)*term(N,u,z0,a,j,row[a,m],exact) if exact else mult/a*term(N,u,z0,a,j,row[a,m],False) for m,mult,c in angles[a]))
   corr.append(max(vals))
  out.append((base+sum(corr),base,sum(corr)));L=u
 return max(out),out
for N in [100,200,300,400,500,600,800,1000,1500,2000,3000,5000,10000,20000]:
 if N<2*k:continue
 v,out=bounds(N);print('approx',N,v,flush=True)
lo=2*k-1;hi=100
while bounds(hi)[0][0]>=2/k and hi<100000000:hi*=2
if hi>=100000000 and bounds(hi)[0][0]>=2/k:raise RuntimeError('angular absolute tail insufficient')
while hi-lo>1:
 mid=(hi+lo)//2
 if bounds(mid)[0][0]<2/k:hi=mid
 else:lo=mid
print('min proposed N',hi,flush=True)
N=int(sys.argv[2]) if len(sys.argv)>2 else hi+20
v,out=bounds(N,True);print('exact',N,tuple(map(float,v)),[tuple(map(float,x)) for x in out],flush=True);assert v[0]<Q(2,k)
print('PASS',k,N, 'angular ratios',sum(len(r) for r in lam),'exact angular term bounds',sum(sum(len(angles[k-s]) for s in range(j,k)) for j in range(1,k))*len(U))
