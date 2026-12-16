from math import comb, factorial, prod
from fractions import Fraction as F
import random
import sympy as sp

def H(n,k,d):
 return prod(F(factorial(n+j)*factorial(j),factorial(k+j)*factorial(n-k+j)) for j in range(d))
def up(a,i):return prod(a+j for j in range(i))
def down(a,i):return prod(a-j for j in range(i))
def check(d,n,k,p,q):
 r=q-p;l=n-k;N=l//r
 A=sorted(F(n+j+1+h,p) for j in range(d) for h in range(p))
 B=sorted(F(k+j+1+h,q) for j in range(d) for h in range(q))
 C=[F(l+j-h,r) for j in range(d) for h in range(r)]
 C.remove(N);B.remove(1)
 if not all(a>b+N-1 for a,b in zip(A,B)):return False
 assert min(C,default=N)>N-1
 scale=F(p**(d*p)*r**(d*r),q**(d*q))
 coeff=[]
 for i in range(N+1):
  pred=comb(N,i)*scale**i*prod(up(a,i) for a in A)*prod(down(c,i) for c in C)/prod(up(b,i) for b in B)
  v=H(n+i*p,k+i*q,d)/H(n,k,d)
  assert pred==v;coeff.append(v)
 x=sp.symbols('x');P=sp.Poly.from_list(list(reversed(coeff)),x)
 assert P.count_roots(-sp.oo,0)==N,(d,n,k,p,q)
 return True
rng=random.Random(1612);counts=[0,0]
for _ in range(250):
 p=rng.randint(1,7);q=rng.randint(2*p,3*p);r=q-p;k=rng.randrange(q);n=k+r*rng.randint(1,7)+rng.randrange(r)
 assert check(rng.randint(1,5),n,k,p,q);counts[0]+=1
for _ in range(500):
 p=rng.randint(2,12);q=rng.randrange(p+1,2*p);r=q-p;k=rng.randrange(q);n=k+r*rng.randint(1,7)+rng.randrange(r)
 counts[1]+=check(rng.randint(1,5),n,k,p,q)
print('exact decomposition and Sturm checks in main / additional matching range:',counts)
