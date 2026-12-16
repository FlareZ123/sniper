from itertools import product
from collections import defaultdict
from fractions import Fraction
import random

def mul(A,B):
 C=defaultdict(int)
 for (i,j),a in A.items():
  for (k,l),b in B.items(): C[i+k,j+l]+=a*b
 return {k:v for k,v in C.items() if v}
def add(A,B):
 C=defaultdict(int,A)
 for k,v in B.items(): C[k]+=v
 return {k:v for k,v in C.items() if v}
def numerator(par):
 M=sum(m for n,m in par)
 groups=defaultdict(list)
 for n,m in par: groups[n+m].append((n,m))
 factors={a:{(0,0):1,(-2*(a-M),1):-1} for a in groups}
 P={(0,0):1,(2*M,1):-1}
 for f in factors.values(): P=mul(P,f)
 for a,items in groups.items():
  c={}
  for n,m in items:
   c=add(c,{(0,0):1,(2*n,0):-1,(2*m,0):-1,(2*(n+m),0):1} if n!=m else {(0,0):1,(2*n,0):-2,(2*(n+m),0):1})
  p=mul(c,{(-2*(a-M),1):1})
  for b,f in factors.items():
   if b!=a:p=mul(p,f)
  P=add(P,p)
 return P

def expected(par):
 M=sum(m for n,m in par)
 A=max(n+m for n,m in par)
 top=[(n,m) for n,m in par if n+m==A]
 if len(top)>1:return Fraction(A-M),{0:1,1:len(top)-1},False
 n,m=top[0];t=min(n,m);d=A-max(a+b for a,b in par if a+b<A); f=min(Fraction(t),Fraction(d,2))
 H={0:1}
 if f==t:H[1]=-(1+(n==m))
 h2=sum(a+b==A-d for a,b in par)
 if 2*f==d:H[2]=-h2
 critical=(H=={0:1,2:-1} and t-f==Fraction(1,2))
 return A-M-f,H,critical

def check(par):
 P=numerator(par)
 beta,H,critical=expected(par)
 actual=max(Fraction(-i,2*j) for i,j in P if j)
 assert beta==actual,(par,beta,actual,P)
 gaps={(i+int(2*beta*j),j):a for (i,j),a in P.items()}
 assert {j:a for (i,j),a in gaps.items() if i==0}==H,(par,H,gaps)
 if H=={0:1,2:-1}:
  if critical:assert sum(a for (i,j),a in gaps.items() if i==1)<0
  else:assert all(i==0 or i>=2 for i,j in gaps)
 return H

for par in product(product(range(1,5),repeat=2),repeat=3):check(par)
rng=random.Random(52)
for _ in range(500):check([tuple(rng.randint(1,10) for _ in range(2)) for _ in range(rng.randint(2,7))])
print('4596 parameter tuples, exact Newton faces and critical gaps: PASS')

def coeffs(par,k,q):
 w=lambda n,b: q**(n*b)-q**(n*(b-1)) if b else 1
 M=sum(m for n,m in par);N=sum(n for n,m in par)
 exact=sum(Fraction(__import__('math').prod(w(n,b) for (n,m),b in zip(par,hs)),q**sum(m*max(hs[:i]+hs[i+1:]) for i,(n,m) in enumerate(par))) for hs in product(range(k+1),repeat=len(par)))
 power=lambda a: Fraction(q)**a
 K=[Fraction(1)]+[( -power(-M) if j==1 else 0)+sum((1-power(-n))*(1-power(-m))*power((n+m-M)*j) for n,m in par) for j in range(1,k+1)]
 model=sum(K[j]*sum(power((N-M)*i) for i in range(k-j+1)) for j in range(k+1))
 assert exact==model,(par,k,q,exact,model)
for _ in range(60):
 par=[tuple(rng.randint(1,4) for _ in range(2)) for _ in range(rng.randint(2,5))]
 for k in range(4):coeffs(par,k,rng.choice([2,3,5]))
print('240 literal max-height coefficient comparisons: PASS')
