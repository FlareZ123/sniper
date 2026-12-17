"""General complement-moment greedy bounds for two-color repair.
Only exact integers/Fractions; no optimizer involved in deriving cuts.
"""
from functools import lru_cache as cache
from math import comb,gcd
from fractions import Fraction as F

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@cache(None)
def unionprob(x,L,p,q):
 return F(C(L,p),C(x,p))+F(C(L,q),C(x,q))-F(C(L,p+q),C(x,p+q))
@cache(None)
def moment(M,x,b):
 if x<=1:return x
 for L in range(1,x+1):
  if all((M-x)*unionprob(x,L,p,q)+x*unionprob(x,L-1,p,q)>=6-p-q-b
         for p in range(1,min(4,x-1)+1) for q in range(p,min(5-p,x-p)+1)
         if 6-p-q>b):return L
 raise AssertionError((M,x,b))

@cache(None)
def residual(n,d,lam,r,b,x,usemom=True):
 M=n-r-b
 if M<=0:return 0
 def z(t):
  if t<=0:return 0
  L=max(1,(t*max(1,min(M,d+1-b))+M-1)//M)
  if t>=2 and lam>b:L=max(L,2)
  if usemom:L=max(L,moment(M,t,b))
  return max(0,t-L)
 return max(z(t) for t in range(min(M,x)+1))

@cache(None)
def can(n,A,d,lam,r,b,x,y,usemom=True):
 M=n-r-b
 if x+y==0 or M<=0:return True
 if r+b>=A:return False
 if x+y<=A-r-b:return True
 if x and can(n,A,d,lam,r+1,b,residual(n,d,lam,r,b,x,usemom),min(y,M-1),usemom):return True
 if y and can(n,A,d,lam,r,b+1,min(x,M-1),residual(n,d,lam,b,r,y,usemom),usemom):return True
 return False

@cache(None)
def cuts(n,A,d,lam,r,b,usemom=True):
 M=n-r-b
 bad=[(x,y) for x in range(M+1) for y in range(M+1) if not can(n,A,d,lam,r,b,x,y,usemom)]
 if not bad:return [(0,0,1)] # all possible partial colorings can be repaired
 out=set()
 # all supporting lines with small slope; retain facet slopes and axes, equal weights.
 for a in range(0,9):
  for z in range(0,9):
   if gcd(a,z)!=1:continue
   c=min(a*x+z*y for x,y in bad)
   if c<=0:continue
   tight={(x,y) for x,y in bad if a*x+z*y==c}
   if len(tight)>=2 or a==0 or z==0 or a==z:out.add((a,z,c))
 return sorted(out)

if __name__=='__main__':
 for n in (21,22):
  A=(n-1)//2
  for d in (3,4,5,6,7,8):
   print(n,d,[(r,b,cuts(n,A,d,1,r,b)) for r,b in [(1,1),(1,2),(2,2),(1,3),(2,3),(3,3),(1,4),(2,4),(3,4)]],flush=True)
