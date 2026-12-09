from math import factorial,comb
from fractions import Fraction
from functools import lru_cache
@lru_cache(None)
def h(v,n):
 if n<0:return 0
 a=[1]+[0]*n
 for t in v:
  for i in range(1,n+1):a[i]+=t*a[i-1]
 return a[n]
def det(M):
 M=[list(map(Fraction,row)) for row in M];n=len(M);d=1
 for i in range(n):
  j=next((j for j in range(i,n) if M[j][i]),None)
  if j is None:return 0
  if j!=i:M[i],M[j]=M[j],M[i];d=-d
  p=M[i][i];d*=p
  for j in range(i+1,n):
   c=M[j][i]/p
   for k in range(i+1,n):M[j][k]-=c*M[i][k]
 return int(d)
@lru_cache(None)
def schur(v,shape):
 return det([[h(v,a-i+j) for j in range(len(shape))] for i,a in enumerate(shape)])
def formula(p,q,r):
 k=p+q+1; v=tuple(range(1,k+1)); s=q+1
 return (q+r+1)*schur(v,(r,)*p+(r-1,))-2*factorial(p)*schur(v+(s,),(r-1,)*(p+1))
@lru_cache(None)
def row(k,i):
 if i<0:return ()
 c=[comb(i,j)*k**(i-j) for j in range(i+1)]
 for l in range(1,k+1):
  d=[0]*(len(c)+1)
  for j,b in enumerate(c):d[j]+=l*b;d[j+1]+=b
  c=d
 return tuple(c)
def entry(k,i,j):
 c=row(k,i);return c[j] if 0<=j<len(c) else 0
def direct(p,q,r):
 k=p+q+1;J=range(q,q+r)
 M=[[entry(k,i,j) for j in J] for i in range(r)]
 V=[[(j+2)*entry(k,i,j+1)-(i+1)*entry(k,i-1,j)-2*entry(p,i,0)*entry(q,0,j) for j in J] for i in range(r)]
 return sum(det([V[j] if j==i else M[j] for j in range(r)]) for i in range(r))
for p in range(4):
 for q in range(4):
  for r in range(1,9):assert direct(p,q,r)==formula(p,q,r),(p,q,r)
print('128 direct Schur tangent identities PASS')
for p,q in [(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),(1,6),(2,0)]:
 r=next(r for r in range(1,500) if formula(p,q,r)<0)
 print(p,q,r,formula(p,q,r))
assert formula(1,1,28)==-579343207214783006
