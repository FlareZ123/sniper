"""All-size digit exclusion, largest prime 11. Integer/rational arithmetic only."""
from math import comb, prod
from fractions import Fraction
from collections import Counter
from functools import lru_cache
from itertools import combinations
P=(3,5,7,11)
L=289
@lru_cache(None)
def bc(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def powers(p,F):
 a=1;out=[]
 while a<=F:out.append(a);a*=p
 assert out[-1]==F
 return tuple(out)
@lru_cache(None)
def divs(n):return tuple(d for d in range(1,n+1) if n%d==0)
@lru_cache(None)
def primes(n):return tuple(p for p in P if n%p==0)
@lru_cache(None)
def rad(n):return prod(primes(n))
@lru_cache(None)
def phi(n):return prod((p-1) for p in primes(n))*n//rad(n)
@lru_cache(None)
def M(D):return D*prod(p+1 for p in primes(D))//rad(D)
@lru_cache(None)
def mu(D):return (-1)**len(primes(D)) if rad(D)==D else 0
@lru_cache(None)
def ram(D,x):return sum(mu(D//f)*f for f in divs(D) if x%f==0)
@lru_cache(None)
def allH(ds,lim):
 h=[1]
 for p in ds:
  pp=[];v=p
  while v<lim:pp.append(v);v*=p
  h=[a*b for a in h for b in pp if a*b<lim]
 return tuple(sorted(h))
@lru_cache(None)
def errors(p,F,H,s,c):
 m=F*H;J=Fraction(0)
 for f in powers(p,F):
  for D in divs(H):
   a=f*D
   if a==1:continue
   weight=1 if m==a else bc(m//a-2,s//a)
   J+=min(Fraction((p-1)*f,p),Fraction(p*s+c,p*D))*M(D)*weight
 K=prod(Fraction(z+1,z-1) for z in primes(p*H))*Fraction(p*s+c,p)
 return J,K

def bracket(p,c,ell):
 return abs(p*sum(min(j,2*c-j) for j in range(1,2*c) if (j-2*ell-1)%p==0)-c*c)

def bound(p,F,H,s,c,ell=None):
 m=F*H;A=bc(m-2,s);B=bc(m-2,s-1);J,K=errors(p,F,H,s,c)
 if c<p:return Fraction((A+B)*(1 if ell is None else bracket(p,c,ell)),2*p*p)>J
 return Fraction(A*(1 if ell is None else abs((p-1)//2-ell)),p)>J+K
@lru_cache(None)
def residues(p,period):
 a=p%period;out=[];seen=set()
 while a not in seen:out.append(a);seen.add(a);a=a*p%period
 assert all(r>0 and r%2 and r%p==0 for r in out)
 return tuple(out)

# Terms of the floor formula: coefficient is sum w * ram(D,j'-T) * count.
# On each residue class h=r mod period, count is affine, so evaluate its
# constant and slope in one pass. No bound on exponent of h is imposed.
@lru_cache(maxsize=32768)
def terms(p,F,H,s,c,ell,z,C,eps):
 m=F*H;T0=2*ell+1+2*p*z;out=[];period=4*p*m
 for f in powers(p,F):
  for D in divs(H):
   a=f*D
   for L0 in range(s//a+1):
    B=p*s+c-p*a*L0
    if B<=0:continue
    w=(-1)**L0*(1 if m==a else bc(m//a-2,L0))*f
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
      den=2*p*mul;assert period%den==0
      out.append((D,A,pow(2,-1,D) if D>1 else 0,low,high,1+mul*v0,den,w,(high-low)*(period//den)))
 return tuple(out)

def coefficient(p,F,H,s,c,ell,z,T,r,C,eps):
 v=0;d=0
 for D,A,iv,lo,hi,off,den,w,sl in terms(p,F,H,s,c,ell,z,C,eps):
  wt=w*ram(D,((A*r-1)*iv-T)%D)
  if wt:
   v+=wt*((hi*r-off)//den-(lo*r-off)//den);d+=wt*sl
 return v,d

def cmp(p,F,H,s,c,ell,z,T,r):
 T0=2*ell+1+2*p*z;B=p*s+c;v=d=0;period=4*p*F*H
 for A in range(T0%(2*F),2*B,2*F):
  if A<=0:continue
  j=(A*r-1)//2;K=B*r-1-j
  ct=sum(mu(D)*(K//D) for D in divs(p*rad(H)))
  w=(p-1 if A%(2*p*F)==T0%(2*p*F) else -1)*ram(H,(j-T)%H)
  v+=ct*w;d+=w*sum(mu(D)*((2*B-A)*period//(2*D)) for D in divs(p*rad(H)))
 return v,d

def affine_root(v,d,n):
 if not d:return n if not v else -1
 if (-v)%d:return -1
 t=-v//d
 return t if t>=0 and (n is None or t==n) else -1

def power(n,p):
 if n<1:return False
 while n%p==0:n//=p
 return n==1

def solve(args,r,period,kmin,nmin=540):
 p,F,H,s,c,ell,z,T=args;ap=args+(r,);root=None
 if c<p:
  v,d=coefficient(*ap,p,1)
  for C in range(1,2*p,2):
   if C==p:continue
   w,e=coefficient(*ap,C,1);root=affine_root(w-v,e-d,root)
   if root==-1:return None
 else:
  a,b=coefficient(*ap,0,0);v,d=coefficient(*ap,2,0);w,e=cmp(*ap)
  root=affine_root((a-v)*(p-1)*phi(H)-w,(b-d)*(p-1)*phi(H)-e,None)
  if root==-1:return None
 if root is None:return 'all'
 h=r+root*period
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

SUPPORTS=tuple(ds+(11,) for j in range(1,4) for ds in combinations(P[:-1],j))
def audit():
 import random
 rng=random.Random(6011);ct=0
 for _ in range(300):
  ps=rng.choice(SUPPORTS);p=rng.choice(ps);ds=tuple(d for d in ps if d!=p)
  F=p**rng.randrange(2);H=rng.choice(allH(ds,max(250,prod(ds)+1)));m=F*H
  s=rng.randrange(0,min(9,(m-1)//2+1));c=rng.randrange(1,p+1)
  if 2*(p*s+c)>=p*m:continue
  h=p**rng.randrange(1,3);ell=rng.randrange(p);z=rng.randrange(F);T=rng.randrange(H)
  C,eps=rng.choice([(0,0),(2,0)]+[(C,1) for C in range(1,2*p,2)])
  args=(p,F,H,s,c,ell,z,T,h,C,eps);v,d=coefficient(*args)
  assert v==direct(*args),args
  period=4*p*m
  assert coefficient(*args[:-3],h+period,C,eps)[0]==v+d,args
  a,b=cmp(*args[:-2]);assert cmp(*args[:-3],h+period)[0]==a+b,args
  ct+=1
 print('direct floor checks',ct,'PASS',flush=True)

def test_geometry(p,F,H,s,c,ell,T_values,ctr,roots,families,kmin=78):
 if bound(p,F,H,s,c,ell):ctr['ell_bound']+=1;return
 m=F*H;period=4*p*m;rs=residues(p,period)
 for z in range(F):
  for T in T_values:
   ctr['geometry']+=1
   for r in rs:
    ctr['affine']+=1;args=(p,F,H,s,c,ell,z,T)
    h=solve(args,r,period,kmin)
    if h=='all':families.append(args+(r,period))
    elif h is not None:roots.append(args+(h,))

def large_quotient(ps):
 ctr=Counter();roots=[];families=[]
 for p in ps:
  ds=tuple(d for d in ps if d!=p);F=1
  while F*prod(ds)<L:
   for H in allH(ds,(L-1)//F+1):
    m=F*H
    for s in range(2,(m-1)//2+1):
     for c in range(1,p+1):
      if 2*(p*s+c)>=p*m or (p*s+c)%rad(H):continue
      ctr['types']+=1
      if bound(p,F,H,s,c):ctr['bound']+=1;continue
      ctr['exact_types']+=1
      for ell in range(p):
       if c==p and ell==(p-1)//2:continue
       test_geometry(p,F,H,s,c,ell,range((rad(H)-1)//2,H,rad(H)),ctr,roots,families)
   F*=p
 print('large quotient',ps,dict(ctr),'roots',roots,'families',families,flush=True)
 assert not roots and not families
 return ctr

def terminal(ps):
 ctr=Counter();roots=[];families=[]
 for p in ps:
  ds=tuple(d for d in ps if d!=p)
  for H in allH(ds,2*p+1):
   theta=sum(Fraction(M(D),D) for D in divs(H))
   for c in range(1,p):
    if (p+c)%H:continue
    f0=0
    # For F=p^f, J/q <= (1+c/p)((f+1)Theta(H)-1).
    # The lhs grows by >=p and the rhs by <=2 once f>=1.
    while True:
     lhs=Fraction(H*p**f0-1,2*p*p)
     rhs=Fraction(p+c,p)*((f0+1)*theta-1)
     if f0>=1 and lhs>rhs:break
     f0+=1
    assert f0>=1
    print('terminal cutoff',ps,p,H,c,'f0',f0,flush=True)
    for f in range(f0):
     F=p**f;s=1;ctr['types']+=1
     if bound(p,F,H,s,c):ctr['bound']+=1;continue
     ctr['exact_types']+=1
     for ell in range(p):
      test_geometry(p,F,H,s,c,ell,[(H-1)//2],ctr,roots,families)
 print('terminal',ps,dict(ctr),'roots',roots,'families',families,flush=True)
 assert not roots and not families
 return ctr
if __name__=='__main__':
 import sys
 if len(sys.argv)>1 and sys.argv[1]=='audit':audit();sys.exit()
 for ps in SUPPORTS:
  if len(sys.argv)>1 and sys.argv[1]!=','.join(map(str,ps)):continue
  large_quotient(ps);terminal(ps)
