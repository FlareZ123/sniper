from math import comb
from functools import lru_cache
from collections import Counter
from fractions import Fraction
from scaled_digits60 import mu

def prime(p):return p>1 and all(p%d for d in range(2,int(p**.5)+1))
@lru_cache(None)
def div(n):return tuple(d for d in range(1,n+1,2) if n%d==0)
@lru_cache(None)
def factors(n):
 out=[];p=3
 while p*p<=n:
  if n%p==0:
   a=0
   while n%p==0:n//=p;a+=1
   out.append((p,a))
  p+=2
 if n>1:out.append((n,1))
 return out
@lru_cache(None)
def mass(n):
 r=n
 for p,a in factors(n):r=r//p*(p+1)
 return r
@lru_cache(None)
def theta_R(H):
 T=R=Fraction(1)
 for p,a in factors(H):
  T*=1+a*Fraction(p+1,p);R*=Fraction(p+1,p-1)
 return T,R
@lru_cache(None)
def b(n,s):return (-1)**s*comb(n-1,s)

def J(W,m,X):
 q,r=divmod(W,m);a=X%m
 return q*q*m+2*q*r+max(0,r-a)+max(0,r-(m-a))
def mean(p,H,U,X):
 s=(U-1)//p
 return sum(b(H//D,s//D)*sum(mu(D//d)*d*(p*J(U,d*p,X)-J(U,d,X)) for d in div(D)) for D in div(H))
def vec(p,H,U,X,r):
 s=(U-1)//p;v=0
 for D in div(H):
  B=b(H//D,s//D)
  for d in div(D):
   md=d*p;A=(X-H*r)%md
   i=((A+U-1)*pow(2,-1,md))%md
   v+=B*mu(D//d)*d*max(0,1+(U-1-i)//md)
 return v

def size_remainder():
 ctr=Counter();surv=[]
 for H in range(3,25,2):
  for p in range(3,H,2):
   if H%p==0 or not prime(p):continue
   for U in range(2*p+1,(p*H-1)//2+1):
    if U%p==0:continue
    for X in range(p*H):
     ctr['profiles']+=1
     if mean(p,H,U,X):continue
     ctr['mean_zero']+=1
     if any(vec(p,H,U,X,r)!=vec(p,H,U,X,-r) for r in range(1,(p+1)//2)):continue
     surv.append((p,H,U,X));ctr['survive']+=1
 print('small size remainder',ctr,'survivors',surv[:100],flush=True)
 assert surv==[(3,7,7,6),(3,7,7,15),(3,11,11,0)]
 return surv

def finite_margin():
 ctr=Counter();mean_fails=[];outer_fails=[]
 for H in range(25,1000,2):
  T,R=theta_R(H)
  ds=div(H)
  for s in range(2,(H-1)//2+1):
   B=b(H,s);ctr['margin']+=1
   J0=sum(abs(b(H//D,s//D))*mass(D) for D in ds[1:]);assert abs(B)>J0,(H,s)
   if s>=3:
    E=sum(abs(b(H//D,s//D)-1)*mass(D) for D in ds[1:] if D<=s)
    if abs(B-1)<=H*(s+1)*(H+E):mean_fails.append((H,s))
   A=comb(H-2,s);U0=comb(H//3,s//3)
   if A>U0*(s+1)*(H*(T-1)+(H+1)*R):continue
   ctr['outer_coarse_fail']+=1
   for p in range(3,H,2):
    if H%p==0 or not prime(p):continue
    J0=0
    for d in ds[1:]:
     N=H//d;U2=comb(N-2,s//d) if N>=3 else 1
     J0+=min(Fraction(p-1,p),Fraction(s+1,d))*mass(d)*U2
    ep=(s+1)*Fraction(p+1,p-1)*R
    ctr['outer_exact']+=1
    if Fraction(A,p)<=J0+ep:outer_fails.append((p,H,s))
 print('margin',ctr,'mean fails',mean_fails,'outer fails',outer_fails,flush=True)
 for H,s in mean_fails:
  for p in range(3,H,2):
   if H%p==0 or not prime(p):continue
   for U in range(s*p+1,(s+1)*p):
    if 2*U>=p*H:continue
    for X in range(0,p*H,p):
     ctr['mean_exact']+=1
     assert mean(p,H,U,X)!=0,(p,H,U,X)
 print('mean exact',ctr['mean_exact'],'PASS')
 assert ctr['margin']==124196 and ctr['mean_exact']==64556
 assert outer_fails==[(23,25,2),(17,27,2),(19,27,2),(23,27,2),(29,33,2),(31,33,2),(31,35,2),(37,39,2),(31,45,2),(37,45,2),(41,45,2),(43,45,2)]
 return outer_fails
def outer_small23():
 H=23;T,R=theta_R(H);ct=0
 for p in range(3,H,2):
  if not prime(p):continue
  for s in range(2,(H-1)//2+1):
   A=comb(H-2,s);J0=min(Fraction(p-1,p),Fraction(s+1,H))*mass(H)
   ep=(s+1)*Fraction(p+1,p-1)*R
   assert Fraction(A,p)>J0+ep,(p,H,s)
   ct+=1
 print('H=23 outer margins',ct,'PASS')

def anti_audit():
 from random import Random
 from scaled_terminal60 import count_residue
 from scaled_digits60 import full_contrast
 def triangle(h,p,H,d,U,X,Y):
  M=p if Y%p else 1;ans=0
  for A in range(1-U,U):
   if (X-A)%d:continue
   if M==1 and (X-A)%(p*d):continue
   b=((X-A)*pow(H*Y,-1,p))%p if M>1 else 0
   ans+=count_residue(h*(U-abs(A)),(U-1-A)%2,M,b)
  return ans
 def full_anti(h,p,H,U,X,Y):
  val=H*(triangle(h,p,H,H,U,X,Y)-triangle(h,p,H,H,U,X,-Y))
  for D in div(H):
   for l in range(1,(U-1)//(p*D)+1):
    Up=U-p*D*l
    val+=(-1)**l*comb(H//D,l)*sum(mu(D//d)*d*(triangle(h,p,H,d,Up,X,Y)-triangle(h,p,H,d,Up,X,-Y)) for d in div(D))
  return val
 rng=Random(6015);ct=0
 for _ in range(400):
  p=rng.choice([3,5,7,11,13,17,19,23]);H=rng.choice([H for H in range(3,60,2) if H%p]);h=p**rng.randrange(1,4)
  U=rng.randrange(1,min(100,(p*H-1)//2)+1);X=rng.randrange(p*H);Y=rng.randrange(1,p)
  assert full_contrast(p,1,0,H,U,X,0)==mean(p,H,U,X)
  pred=sum(vec(p,H,U,X,r)*(-1)**((r*pow(Y,-1,p))%p) for r in range(1,p))
  assert full_anti(h,p,H,U,X,Y)==pred,(p,H,U,X,Y)
  ct+=1
 print('raw mean/antisymmetry audits',ct,'PASS')

if __name__=='__main__':
 anti_audit();size_remainder();finite_margin();outer_small23()
