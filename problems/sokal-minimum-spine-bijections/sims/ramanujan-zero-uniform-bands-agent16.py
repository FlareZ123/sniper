from math import comb,factorial,prod
from fractions import Fraction as Q
from itertools import permutations
from functools import lru_cache

# Exact generating-function coefficients for weighted path matchings.
E=[[1],[1]]
for j in range(2,31):
 c=E[-1]+[0]*(j//2+1-len(E[-1]))
 for k,v in enumerate(E[-2]): c[k+1]+=j*v
 E.append(c)
checks=0
for j in range(31):
 for k,c in enumerate(E[j]):
  integ=sum(Q(comb(k,l)*factorial(l)*factorial(j-k),factorial(j-k+l+1)) for l in range(k+1))
  assert Q(c,factorial(j+1))==integ/(factorial(j-2*k)*2**k*factorial(k))
  checks+=1
print('integral coefficients',checks,flush=True)

# Direct rows of Q0=Delta (I-L_g)^(-1), g_i=i+1, a=1,z=0.
U=[[1]];fac=[factorial(i) for i in range(150)]
for n in range(1,130):
 old=U[-1];w=[0]*(n+1)
 for i,v in enumerate(old):
  for j in range(i+2): w[j]+=v*(fac[i+2]//fac[j+1])
 U.append(w)
m=[w[0] for w in U]
count=0
for j in range(31):
 for n in range((j+1)//2,61):
  value=sum((-1)**k*v*m[n-k] for k,v in enumerate(E[j]))
  assert value%fac[j+1]==0
  assert value//fac[j+1]==(U[n][j] if j<=n else 0),(n,j)
  count+=1
print('multiplier row identities',count,flush=True)

def det(A):
 A=[list(v) for v in A];n=len(A);prev=1;sgn=1
 for k in range(n-1):
  if A[k][k]==0:
   i=next((i for i in range(k+1,n) if A[i][k]),None)
   if i is None:return 0
   A[k],A[i]=A[i],A[k];sgn=-sgn
  for i in range(k+1,n):
   for j in range(k+1,n):
    v=A[k][k]*A[i][j]-A[i][k]*A[k][j];assert v%prev==0
    A[i][j]=v//prev
  prev=A[k][k]
 return sgn*A[-1][-1]
@lru_cache(None)
def retreat(I,J,k):
 if not k:return det([[m[i+j] for j in J] for i in I])
 return sum(retreat(I,J[:l]+(j-1,)+J[l+1:],k-1) for l,j in enumerate(J) if j>0 and (l==0 or J[l-1]<j-1))
count=0
for r in range(2,7):
 for s in range(1,9):
  for gap in (1,2,3):
   I=tuple(range(r));J=tuple(s+gap*j for j in range(r));D=retreat(I,J,0);assert D>0
   for k in range(1,min(s,4)+1):
    assert retreat(I,J,k)*prod(2*s-2*j-1 for j in range(k))<=D*r**k
    count+=1
print('inverse-power inequalities',count,flush=True)

def mul(A,B,d):
 C=[0]*(d+1)
 for i,a in enumerate(A[:d+1]):
  if a:
   for j,b in enumerate(B[:d+1-i]):C[i+j]+=a*b
 return C

def coefdet(I,J,d):
 r=len(I);ans=0
 for P in permutations(range(r)):
  sign=(-1)**sum(P[i]>P[j] for i in range(r) for j in range(i+1,r));C=[1]
  for i,j in enumerate(P):C=mul(C,U[I[i]+J[j]],d)
  ans+=sign*C[d]
 return ans
count=0
for r in range(2,6):
 for d in range(2,11):
  k=d//2;s=(d+1)//2
  while r*(2*s-2*k+1)<3*d*(d-1):s+=1
  for gap in (1,2):
   I=tuple(range(r));J=tuple(s+gap*j for j in range(r));assert coefdet(I,J,d)>0,(r,s,d,gap)
   count+=1
print('uniform-band checks',count,flush=True)

# Hermite sign-region theorem at r=64, minimal admissible shift.
cert=old=0
for k in range(1,14):
 for eps in (0,1):
  d=2*k+eps;s=k+eps
  if 64*(2*s-2*k+1)>=3*d*(d-1):old+=1;continue
  D=prod(2*s-2*j-1 for j in range(k))
  assert (4*2**eps)**8*(d-1)**(8*k)*2**d < (4**k*D)**8
  cert+=1
assert (cert,old)==(21,5)
assert 4*9**14<10**14
print('Hermite sign-region exact small-case inequalities',cert,'prior',old)
