from math import comb, factorial
from fractions import Fraction
from functools import lru_cache

@lru_cache(None)
def mixed(k,l,j):
 return sum(Fraction(comb(k,t)*comb(l,t)*factorial(t)*factorial(j),factorial(j+t)) for t in range(min(k,l)+1))
cnt=0
for j in range(1,13):
 for n in range(31):
  for k in range(n+1):
   assert mixed(k,n-k,j)==Fraction(factorial(n+j)*factorial(j),factorial(k+j)*factorial(n-k+j));cnt+=1
print('disk mixed moments',cnt)
for m in range(1,201):
 assert sum(Fraction((-1)**l*comb(m,l)*comb(m+l,l),l+1) for l in range(m+1))==0
print('uniform disk cancellations: 200')
@lru_cache(None)
def H(n,k,d):
 a=1
 for t in range(min(k,n-k)):a=a*comb(n-t+d-1,d)//comb(t+d,d)
 return a
def det(A):
 A=[a[:] for a in A];n=len(A);prev=1
 for k in range(n-1):
  p=A[k][k]
  if p==0:return 0
  for i in range(k+1,n):
   for j in range(k+1,n):A[i][j]=(p*A[i][j]-A[i][k]*A[k][j])//prev
  prev=p
 return A[-1][-1]
checks=0
for d in range(2,16):
 A=[1]+[sum(H(n,k,d) for k in range(n+1)) for n in range(80)]
 for m in range(1,16):
  for r in (0,1):
   for shift in (0,1):
    assert det([[A[2*(i+j+shift)+r] for j in range(m)] for i in range(m)])>0
    checks+=1
print('parity leading Hankel determinants:',checks)
