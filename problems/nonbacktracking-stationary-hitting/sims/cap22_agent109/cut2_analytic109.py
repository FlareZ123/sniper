"""Root-independent two-port transport: degree-only coefficient bounds."""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from cap22_profiles109 import profiles,target3,up,down,floor
from local_bound109 import Local

def ports(S):return tuple(i for i,b in enumerate(S.b) for _ in range(b))

@lru_cache(None)
def local(S):
 return Local(tuple(8-b for b in S.bs),S.flags,S.t,generic=True)

def negell(L):
 mus=[]
 for i in range(L.m):
  known,pool=L.knownpool(i)
  mu=sum(L.upper(i,j) for j in known)+sum(sorted((L.upper(i,j) for j in pool),reverse=True)[:L.d[i]-len(known)])
  if L.flags[i]:mu+=L.upper(i,L.m)
  mus.append(mu)
 if L.k:mus.append(sum(L.upper(i,L.m) for i in range(L.m) if L.flags[i]))
 neg=sum(max(F(0),mu/2-1) for mu in mus)
 ell=min(floor(a,b) for i,a in enumerate(L.D) for b in L.D[i+1:])
 return neg,ell

@lru_cache(None)
def terms(S):
 L=local(S);a,b=ports(S);R0=F(0);R1=F(0);bridge=False
 if a!=b:
  R0=floor(L.D[a],L.D[b]);x=[F(int(i==a)-int(i==b)) for i in range(L.n)]
  h=x[-1] if S.k else 0
  xx=tuple(x[i]+F(h*S.flags[i],S.t) if S.k else x[i] for i in range(S.m))
  R1=up((F(h*h,S.t) if S.k else 0)+S.ordinary_energy(xx))
  if S.k and S.t==1 and S.m in (a,b):
   v=b if a==S.m else a;u=S.flags.index(1)
   R0=F(1)+(floor(L.d[u],L.d[v]) if u!=v else 0)
   R1=F(1)+S.ordinary_energy(tuple(F(int(i==u)-int(i==v)) for i in range(S.m)))
   L=Local(tuple(L.d),generic=True);bridge=True
  assert R0<=R1
 neg,ell=negell(L)
 return L.bound()+int(bridge),R0,R1,neg,ell,bridge

def cap_target(n,k):return (n-1)*F(1674427,8769900)-F(k,2)*F(4172173,26309700)

def special(A,B):
 # Articulation pieces are genuine caps of order <=14 (A97).
 if A.b0==2:
  assert A.k in (4,6) and max(A.bs)==0 and max(B.bs)==1
  assert 10<=A.s<=14 and 10<=B.s+1<=14
  return 'root-articulation',cap_target(A.s,A.k-2)+cap_target(B.s+1,2)
 if A.k==2 and A.b0==1 and A.flags[A.bs.index(1)] and max(B.bs)==2:
  assert 10<=A.m<=14 and 10<=B.s<=14
  return 'triangle-articulation',cap_target(A.m,6)+cap_target(B.s,6)+F(10,9)
 return None

def pair(A,B):
 assert special(A,B) is None
 x,a0,a1,na,la,ba=terms(A);y,b0,b1,nb,lb,bbg=terms(B)
 # R intervals subdivided, exact rational endpoint bound on symmetric correction.
 # A2 <= R^2(1+R); A1 >= ell R/2 + (1-neg)R^2/4.
 best=None
 for i,j in product(range(8),repeat=2):
  a=a0+(a1-a0)*F(i,8);aa=a0+(a1-a0)*F(i+1,8)
  b=b0+(b1-b0)*F(j,8);bb=b0+(b1-b0)*F(j+1,8)
  def l(r,s,n,e):
   return e*r/2+((1-n)*r*r/4 if n<=1 else (1-n)*s*s/4)
  D=2+a+b;DD=2+aa+bb
  if ba:
   # Cancel the exact bridge contribution to A1 and A2 before interval arithmetic.
   c,cc=a-1,aa-1
   t=l(c,cc,na,la)+l(b,bb,nb,lb)
   z=1+bb**3+2*bb*bb-2*b*c+cc**3+2*cc*cc
   c=z/(D*D)-2*t/(DD if t>=0 else D)
  else:
   t=l(a,aa,na,la)+l(b,bb,nb,lb)
   z=aa**3+F(3,2)*aa*aa-a*b+bb**3+F(3,2)*bb*bb
   c=F(1,2)+z/(D*D)-2*t/(DD if t>=0 else D)
  best=c if best is None else max(best,c)
 return x+y+best

