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
@lru_cache(None)
def divs(n):return tuple(d for d in range(1,n+1) if n%d==0)
@lru_cache(None)
def primes(n):return tuple(p for p in (3,5,7) if n%p==0)
@lru_cache(None)
def rad(n):
 x=1
 for p in primes(n):x*=p
 return x
@lru_cache(None)
def phi(n):
 x=n
 for p in primes(n):x=x//p*(p-1)
 return x
@lru_cache(None)
def M(D):
 x=D
 for p in primes(D):x=x//p*(p+1)
 return x
@lru_cache(None)
def mu(D):return (-1)**len(primes(D)) if rad(D)==D else 0
@lru_cache(None)
def ram(D,x):
 return sum(mu(D//f)*f for f in divs(D) if x%f==0)
@lru_cache(None)
def allH(ds,lim):
 h=[1]
 for p in ds:
  pp=[];v=p
  while v<lim:pp.append(v);v*=p
  h=[a*b for a in h for b in pp if a*b<lim]
 return tuple(sorted(h))
def bound(p,F,H,s,c):
 m=F*H;A=bc(m-2,s);B=bc(m-2,s-1);J=Fraction(0)
 for f in powers(p,F):
  for D in divs(H):
   a=f*D
   if a==1:continue
   weight=1 if m==a else bc(m//a-2,s//a)
   J+=min(Fraction((p-1)*f,p),Fraction(p*s+c,p*D))*M(D)*weight
 K=Fraction(4 if len(primes(H))==2 else 3)*Fraction(p*s+c,p)
 if c<p:return Fraction(A+B,2*p*p)>J
 return Fraction(A,p)>J+K
@lru_cache(None)
def residues(p,period):
 a=p%period;out=[];seen=set()
 while a not in seen:out.append(a);seen.add(a);a=a*p%period
 assert all(r>0 and r%2 for r in out)
 return tuple(out)

def coefficient(p,F,H,s,c,ell,z,T,h,C,eps):
 m=F*H;T0=2*ell+1+2*p*z;total=0
 for f in powers(p,F):
  for D in divs(H):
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
      total+=w*cnt*ram(D,(jH-T)%D)
 return total

def cmp(p,F,H,s,c,ell,z,T,h):
 T0=2*ell+1+2*p*z;B=p*s+c;ans=0
 for A in range(T0%(2*F),2*B,2*F):
  if A<=0:continue
  j=(A*h-1)//2;K=B*h-1-j
  ct=sum(mu(D)*(K//D) for D in divs(p*rad(H)))
  w=p-1 if A%(2*p*F)==T0%(2*p*F) else -1
  ans+=ct*w*ram(H,(j-T)%H)
 return ans

def diffs(p,F,H,s,c,ell,z,T,h):
 args=(p,F,H,s,c,ell,z,T,h)
 if c<p:
  val=coefficient(*args,p,1)
  return tuple(coefficient(*args,C,1)-val for C in range(1,2*p,2) if C!=p)
 return ((coefficient(*args,0,0)-coefficient(*args,2,0))*(p-1)*phi(H)-cmp(*args),)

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

def solve(args,r,period,kmin,nmin=1029):
 a=diffs(*args,r);b=diffs(*args,r+period)
 w=affine_root(a,b)
 if w=='all':return 'all'
 if w=='none':return None
 p,F,H,s,c,ell,z,T=args;h=r+w*period
 return h if h>=p and power(h,p) and (p*s+c)*h-1>=kmin and p*h*F*H>=nmin else None

def direct(p,F,H,s,c,ell,z,T,h,C,eps):
 m=F*H;q=p*h;k=(p*s+c)*h-1;tP=((2*ell+1+2*p*z)*h-1)//2
 E=(C*h+eps)//2;ans=0
 for f in powers(p,F):
  for D in divs(H):
   a=f*D;Q=q*a
   for v in range(1,q):
    if v%p==0 or a*v>k:continue
    i=a*v;L,w=divmod(k-i,Q)
    weight=(-1)**L*(1 if m==a else bc(m//a-2,L))*f
    for j in range((tP-i*E)%(f*q),w+1,f*q):ans+=weight*ram(D,(j-T)%D)
 return ans

def audit():
 import random
 rng=random.Random(6007);ct=0
 for _ in range(1000):
  ps=rng.choice(((3,7),(5,7),(3,5,7)));p=rng.choice(ps);ds=tuple(d for d in ps if d!=p)
  F=p**rng.randrange(2);H=rng.choice(allH(ds,250));m=F*H
  s=rng.randrange(0,(m-1)//2+1);c=rng.randrange(1,p+1)
  if 2*(p*s+c)>=p*m:continue
  h=p**rng.randrange(1,3);ell=rng.randrange(p);z=rng.randrange(F);T=rng.randrange(H)
  C,eps=rng.choice([(0,0),(2,0)]+[(C,1) for C in range(1,2*p,2)])
  args=(p,F,H,s,c,ell,z,T,h,C,eps)
  assert coefficient(*args)==direct(*args),args
  ct+=1
 assert ct==947
 print('direct floor checks',ct,'PASS')

def large_quotient(ps,kmin):
 ctr=Counter();roots=[];families=[]
 for p in ps:
  ds=tuple(d for d in ps if d!=p);F=1
  while F*min(allH(ds,243))<243:
   for H in allH(ds,(242//F)+1):
    m=F*H;period=4*p*m;rs=residues(p,period)
    for s in range(2,(m-1)//2+1):
     for c in range(1,p+1):
      if 2*(p*s+c)>=p*m or (p*s+c)%rad(H):continue
      ctr['types']+=1
      if bound(p,F,H,s,c):ctr['bound']+=1;continue
      ctr['exact_types']+=1
      for ell in range(p):
       if c==p and ell==(p-1)//2:continue
       for z in range(F):
        for T in range((rad(H)-1)//2,H,rad(H)):
         ctr['geometry']+=1
         for r in rs:
          ctr['affine']+=1;args=(p,F,H,s,c,ell,z,T)
          h=solve(args,r,period,kmin)
          if h=='all':families.append(args+(r,period))
          elif h is not None:roots.append(args+(h,))
   F*=p
 print('large quotient',ps,dict(ctr),'roots',roots,'families',families,flush=True)
 assert not roots and not families
 expected={(3,7):(694,679,15,574,5880),(5,7):(332,326,6,180,828),(3,5,7):(209,206,3,35,308)}
 assert tuple(ctr[k] for k in ('types','bound','exact_types','geometry','affine'))==expected[ps]
 return ctr

def terminal(ps,kmin):
 ctr=Counter();roots=[];families=[]
 opts=[(7,3,2,[1,7,49,343]),(7,3,5,[1,7,49,343]),(7,9,2,[1,7,49,343])] if ps==(3,7) else [(5,7,2,[1,5,25]),(7,5,3,[1,7,49])]
 for p,H,c,fs in opts:
  for F in fs:
   m=F*H;period=4*p*m;s=1
   ctr['types']+=1
   if bound(p,F,H,s,c):ctr['bound']+=1;continue
   ctr['exact_types']+=1
   for ell in range(p):
    for z in range(F):
     T=(H-1)//2;args=(p,F,H,s,c,ell,z,T);ctr['geometry']+=1
     for r in residues(p,period):
      ctr['affine']+=1;h=solve(args,r,period,kmin)
      if h=='all':families.append(args+(r,period))
      elif h is not None:roots.append(args+(h,))
 print('terminal',ps,dict(ctr),'roots',roots,'families',families,flush=True)
 assert not roots and not families
 expected={(3,7):(12,1,11,5999,30205),(5,7):(6,0,6,554,3536)}
 assert tuple(ctr[k] for k in ('types','bound','exact_types','geometry','affine'))==expected[ps]
 return ctr
if __name__=='__main__':
 import sys
 audit()
 for ps,kmin in [((3,7),62),((5,7),69),((3,5,7),104)]:
  if len(sys.argv)>1 and sys.argv[1]!=''.join(map(str,ps)):continue
  large_quotient(ps,kmin)
  if len(ps)==2:terminal(ps,kmin)
