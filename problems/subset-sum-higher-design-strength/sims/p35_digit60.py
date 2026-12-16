from math import comb
from fractions import Fraction
from collections import Counter
from functools import lru_cache

def bc(n,k):return comb(n,k) if 0<=k<=n else 0
def powers(p,F):
 a=1;out=[]
 while a<=F:out.append(a);a*=p
 assert out[-1]==F
 return out
def ram(d,D,x):
 if D==1:return 1
 return D-D//d if x%D==0 else -D//d if x%(D//d)==0 else 0
def M(d,D):return 1 if D==1 else D+D//d
def bound(p,d,F,H,s,c):
 m=F*H;A=bc(m-2,s);B=bc(m-2,s-1);J=Fraction(0)
 for f in powers(p,F):
  for D in powers(d,H):
   a=f*D
   if a==1:continue
   weight=1 if m==a else bc(m//a-2,s//a)
   J+=min(Fraction((p-1)*f,p),Fraction(p*s+c,p*D))*M(d,D)*weight
 K=Fraction(3*(p*s+c),p)
 if c<p:return Fraction(A+B,2*p*p)>J
 return Fraction(A,p)>J+K

@lru_cache(None)
def residues(p,period):
 a=p%period;out=[];seen=set()
 while a not in seen:out.append(a);seen.add(a);a=a*p%period
 assert all(r>0 and r%2 for r in out)
 return tuple(out)

def coefficient(p,d,F,H,s,c,ell,z,T,h,C,eps):
 m=F*H;T0=2*ell+1+2*p*z;total=0
 for f in powers(p,F):
  for D in powers(d,H):
   a=f*D
   for L in range(s//a+1):
    B=p*s+c-p*a*L
    if B<=0:continue
    w=(-1)**L*(1 if m==a else bc(m//a-2,L))*f
    if not w:continue
    lo=max(0,B-p*a)
    for v0 in range(1,2*p):
     if v0%p==0:continue
     for A in range((T0-a*C*v0)%(2*p*f),2*B+1,2*p*f):
      if eps:
       low=lo; high=min(B,p*a,A,2*B-A); mul=a
      else:
       if A==0:continue
       low=2*lo;high=min(2*B,2*p*a,2*B-A);mul=2*a
      if high<=low:continue
      cnt=(high*h-1-mul*v0)//(2*p*mul)-(low*h-1-mul*v0)//(2*p*mul)
      jH=(A*h-1)*pow(2,-1,D)%D if D>1 else 0
      total+=w*cnt*ram(d,D,jH-T)
 return total

def cmp(p,d,F,H,s,c,ell,z,T,h):
 T0=2*ell+1+2*p*z;B=p*s+c;ans=0
 for A in range(T0%(2*F),2*B,2*F):
  if A<=0:continue
  j=(A*h-1)//2;K=B*h-1-j
  ct=K-K//p-K//d+K//(p*d)
  w=p-1 if A%(2*p*F)==T0%(2*p*F) else -1
  ans+=ct*w*ram(d,H,j-T)
 return ans

def diffs(p,d,F,H,s,c,ell,z,T,h):
 args=(p,d,F,H,s,c,ell,z,T,h)
 if c<p:
  val=coefficient(*args,p,1)
  return tuple(coefficient(*args,C,1)-val for C in range(1,2*p,2) if C!=p)
 return ((coefficient(*args,0,0)-coefficient(*args,2,0))*(p-1)*(H-H//d)-cmp(*args),)

def power(n,p):
 if n<1:return False
 while n%p==0:n//=p
 return n==1
def affine_root(v,w):
 n=None
 for a,b in zip(v,w):
  delta=b-a
  if not delta:
   if a:return 'none'
  else:
   if (-a)%delta:return 'none'
   t=-a//delta
   if t<0 or (n is not None and t!=n):return 'none'
   n=t
 return 'all' if n is None else n

def direct(p,d,F,H,s,c,ell,z,T,h,C,eps):
 m=F*H;q=p*h;k=(p*s+c)*h-1;tP=((2*ell+1+2*p*z)*h-1)//2
 E=(C*h+eps)//2;ans=0
 for f in powers(p,F):
  for D in powers(d,H):
   a=f*D;Q=q*a
   for v in range(1,q):
    if v%p==0 or a*v>k:continue
    i=a*v;L,w=divmod(k-i,Q)
    weight=(-1)**L*(1 if m==a else bc(m//a-2,L))*f
    for j in range((tP-i*E)%(f*q),w+1,f*q):ans+=weight*ram(d,D,j-T)
 return ans

def audit():
 import random
 rng=random.Random(60)
 for _ in range(1000):
  p,d=rng.choice(((3,5),(5,3)));F=p**rng.randrange(2);H=d**rng.randrange(1,3);m=F*H
  s=rng.randrange(0,(m-1)//2+1);c=rng.randrange(1,p+1)
  if 2*(p*s+c)>=p*m:continue
  h=p**rng.randrange(1,3);ell=rng.randrange(p);z=rng.randrange(F);T=rng.randrange(H)
  C,eps=rng.choice([(0,0),(2,0)]+[(C,1) for C in range(1,2*p,2)])
  args=(p,d,F,H,s,c,ell,z,T,h,C,eps)
  assert coefficient(*args)==direct(*args),args
 print('1000 direct floor audit draws PASS')

def solve(args,r,period):
 a=diffs(*args,r);b=diffs(*args,r+period)
 w=affine_root(a,b)
 if w=='all':return 'all'
 if w=='none':return None
 p,d,F,H,s,c,ell,z,T=args
 h=r+w*period
 return h if h>=p and power(h,p) and (p*s+c)*h-1>=44 else None

def large_quotient():
 ctr=Counter();roots=[];families=[]
 for p,d in [(3,5),(5,3)]:
  F=1
  while F*d<135:
   H=d
   while F*H<135:
    m=F*H;period=4*p*m;rs=residues(p,period)
    for s in range(2,(m-1)//2+1):
     for c in range(1,p+1):
      if 2*(p*s+c)>=p*m or (p*s+c)%d:continue
      ctr['types']+=1
      if bound(p,d,F,H,s,c):ctr['bound']+=1;continue
      ctr['exact_types']+=1
      for ell in range(p):
       if c==p and ell==(p-1)//2:continue
       for z in range(F):
        for T in range((d-1)//2,H,d):
         ctr['geometry']+=1
         for r in rs:
          ctr['affine']+=1
          args=(p,d,F,H,s,c,ell,z,T)
          h=solve(args,r,period)
          if h=='all':families.append(args+(r,period))
          elif h is not None:roots.append(args+(h,))
    H*=d
   F*=p
 print('large quotient',dict(ctr),'roots',roots,'families',families)
 assert ctr==Counter(types=267,bound=259,exact_types=8,geometry=172,affine=1362)
 assert not roots and not families

def terminal():
 ctr=Counter();roots=[];families=[]
 for p,d,H,c,fs in [(3,5,5,2,[1,3,9,27]),(5,3,3,1,[1,5,25,125]),(5,3,3,4,[1,5,25,125]),(5,3,9,4,[1,5,25,125])]:
  for F in fs:
   m=F*H;period=4*p*m;s=1
   ctr['types']+=1
   if bound(p,d,F,H,s,c):ctr['bound']+=1;continue
   ctr['exact_types']+=1
   for ell in range(p):
    for z in range(F):
     T=(H-1)//2;args=(p,d,F,H,s,c,ell,z,T);ctr['geometry']+=1
     for r in residues(p,period):
      ctr['affine']+=1
      h=solve(args,r,period)
      if h=='all':families.append(args+(r,period))
      elif h is not None and p*h*m>=1215:roots.append(args+(h,))
 print('terminal',dict(ctr),'roots',roots,'families',families)
 assert ctr==Counter(types=16,exact_types=16,geometry=2460,affine=15036)
 assert not roots and not families

if __name__=='__main__':
 audit();large_quotient();terminal()
