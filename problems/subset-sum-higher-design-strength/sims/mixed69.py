from math import comb,gcd,isqrt
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def divisors(n):
 return sorted({x for d in range(1,isqrt(n)+1) if n%d==0 for x in (d,n//d)})
def coeff(n,q,d):
 if d<0:return 0
 m=n//q
 return d+1 if m==1 else min(q,d+1)*C(m-2,d//q)
@lru_cache(None)
def factor(n):
 r=[];p=2
 while p*p<=n:
  if n%p==0:
   a=0
   while n%p==0:n//=p;a+=1
   r.append((p,a))
  p+=1
 if n>1:r.append((n,1))
 return tuple(r)
@lru_cache(None)
def parts(n,m):
 if n==0:return ((),)
 return tuple((i,)+t for i in range(1,min(n,m)+1) for t in parts(n-i,i))
@lru_cache(None)
def structures(n):
 if n==1:return ((),)
 p,a=factor(n)[0]
 return tuple(tuple(p**j for j in v)+tail for v in parts(a,a) for tail in structures(n//p**a))

def large_s(h,s):return h>=192 and s>=9
def gen():
 for h in range(5,2048,2):
  n=3*h
  if len(factor(n))<2:continue
  for k in range(6,(n-3)//2+1):
   if large_s(h,k//3):continue
   yield h,k

def scalar(h,k):
 n=3*h; Elist=[q for q in divisors(n) if q>=15 and q%3==0]
 K=max(sum(coeff(n,q,k-i) for i in range(1,min(q-1,k)+1) if gcd(i,q)==1) for q in Elist)
 Q=[q for q in divisors(n) if q>=9 and q%3==0 and q//3<=k]
 J=(n-1)*max((coeff(n,q,k-q//3) for q in Q),default=0)
 return J,K

def exact_bounds(n,k,G):
 E=1
 for z in G:E=E*z//gcd(E,z)
 K=sum(coeff(n,E,k-i) for i in range(1,min(E-1,k)+1) if gcd(i,E)==1)
 X=[z for z in G if z%3==0];Y=[z for z in G if z%3!=0]
 E3=max(X)
 f=E//E3
 A={}
 for d in divisors(f):
  m=1
  for z in Y:m*=gcd(d,z)
  A[d]=m-sum(v for e,v in A.items() if d%e==0)
 J=0
 q3=3
 while q3<=E3:
  R=1
  for z in X:R*=gcd(q3//3,z)
  for d,t in A.items():
   q=q3*d
   if q>3 and t:
    J+=R*t*(coeff(n,q,k-q//3)+coeff(n,q,k-2*q//3))
  q3*=3
 return J,K
