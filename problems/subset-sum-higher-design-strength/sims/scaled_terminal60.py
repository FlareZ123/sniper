"""Exact diagnostics for the centered scaled-line quotient-one proof.
No finite range in this file is a hypothesis of the analytic theorem.
"""
from fractions import Fraction
from math import gcd
from random import Random

def weights(W):
 return [(a,W-abs(a)) for a in range(1-W,W)]

def J(W,M,X):
 return sum(v for a,v in weights(W) if (X-a)%M==0)

def count_residue(R,parity,M,b):
 # 1<=r<R, r=b mod M, r=parity mod2. M is odd.
 z=b%M
 if z%2!=parity:z+=M
 if not z:z=2*M
 return max(0,1+(R-1-z)//(2*M))

def V(L,M,W,X,Y):
 g=gcd(Y,M);m=M//g;ans=0
 for a,v in weights(W):
  if (X-a)%g:continue
  b=((X-a)//g*pow(Y//g,-1,m))%m if m>1 else 0
  ans+=count_residue(v*L,(W-1-a)%2,m,b)
 return ans

def raw(n,k,x,y):
 # Independent direct original triangle count. 2 invertible mod n.
 ans=0
 for r in range(1,k+1):
  # i+j=k-r, i-j=x-r*y mod n, hence 2i=k-r+x-r*y.
  i=((k-r+x-r*y)*pow(2,-1,n))%n
  ans+=i<=k-r
 return ans

def vp(a,p,j):
 for v in range(j):
  if a%p:return v
  a//=p
 return j

def unit_mean(L,p,j,W,X):
 M=p**j;ans=Fraction(0)
 for a,v in weights(W):
  z=vp(X-a,p,j);R=v*L;par=(W-1-a)%2
  if z==j:ans+=count_residue(R,par,M,0)
  else:
   # All r of the same valuation give exactly 1/phi(p^(j-z)) of unit Y.
   num=count_residue(R,par,p**z,0)-count_residue(R,par,p**(z+1),0)
   ans+=Fraction(num,(p-1)*p**(j-z-1))
 return ans

def total(L,p,j,W,X):
 M=p**j;ans=0
 for a,v in weights(W):
  z=vp(X-a,p,j);R=v*L;par=(W-1-a)%2
  for d in range(z+1):
   num=count_residue(R,par,p**d,0)
   if d<j:num-=count_residue(R,par,p**(d+1),0)
   ans+=p**d*num
 return ans

def necessary(p,e,lam,H,c,X):
 h=p**lam;F=p**e;M=p*F;w=(p+c)//H;L=h*H
 # Exact comparison of Y=0 with unit average and of total sum with Y=0.
 a=V(L,M,w,X,0)-unit_mean(L,p,e+1,w,X)
 b=V(h,p,c,H*X,0)-unit_mean(h,p,1,c,H*X)
 if a!=b:return False
 return total(L,p,e+1,w,X)-F*total(h,p,1,c,H*X)==M*(V(L,M,w,X,0)-V(h,p,c,H*X,0))

if __name__=='__main__':
 rng=Random(6013);direct=0;averages=0;divisibility=0;profiles=0
 for _ in range(1000):
  p=rng.choice([3,5,7,11,13,17,19]);e=rng.randrange(3);lam=rng.randrange(1,4);M=p**(e+1)
  h=p**lam;H=rng.choice([H for H in range(3,2*p,2) if H%p]);cs=[c for c in range(1,p) if (p+c)%H==0]
  if not cs:continue
  c=rng.choice(cs);w=(p+c)//H;L=H*h;X=rng.randrange(M);Y=rng.randrange(M)
  n=M*L;k=w*L-1
  if k<=100000:
   assert V(L,M,w,X,Y)==raw(n,k,L*X,L*Y)
   assert V(h,p,c,H*X,H*Y)==raw(p*h,c*h-1,L*X,L*Y)
   direct+=2
  if M<=1000:
   vals=[V(L,M,w,X,Y0) for Y0 in range(M)]
   assert sum(vals)==total(L,p,e+1,w,X)
   assert Fraction(sum(v for Y0,v in enumerate(vals) if Y0%p),(p-1)*p**e)==unit_mean(L,p,e+1,w,X)
   averages+=2
  if lam>=e+1:
   assert V(L,M,w,X,0)-unit_mean(L,p,e+1,w,X)==Fraction(L,2)*(J(w,M,X)-Fraction(w*w,M))
   assert V(h,p,c,H*X,0)-unit_mean(h,p,1,c,H*X)==Fraction(h,2)*(J(c,p,H*X)-Fraction(c*c,p))
   divisibility+=2
  else:
   rhs=H*p**(lam-1)*(p-1)//2*sum(J(w,p**v,X) for v in range(lam))
   assert (total(L,p,e+1,w,X)-rhs)%h==0
   divisibility+=1
  assert not necessary(p,e,lam,H,c,X)
 # Exhaustive finite illustration over moderate parameters, not used as a proof.
 for p in (3,5,7,11,13,17,19):
  for H in range(3,2*p,2):
   if H%p==0:continue
   for c in range(1,p):
    if (p+c)%H:continue
    for e in range(3):
     for lam in range(1,4):
      for X in range(p**(e+1)):
       profiles+=1;assert not necessary(p,e,lam,H,c,X),(p,e,lam,H,c,X)
 print('PASS direct',direct,'mean/total',averages,'scaled identities',divisibility,'finite illustrations',profiles)
