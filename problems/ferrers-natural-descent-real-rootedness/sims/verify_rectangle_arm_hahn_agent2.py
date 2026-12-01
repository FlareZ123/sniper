"""Exact replay of rectangular arm factorization and Hahn identity."""
from fractions import Fraction as Q
from math import comb, factorial
from functools import reduce
from itertools import product

def rising(x,k):
 return reduce(lambda a,j:a*(x+j),range(k),1)
def fall(x,k):
 return reduce(lambda a,j:a*(x-j),range(k),1)
def binom(n,k):return comb(n,k) if 0<=k<=n else 0
def det(A):
 A=[list(map(Q,a)) for a in A];n=len(A);ans=Q(1)
 for i in range(n):
  p=next((j for j in range(i,n) if A[j][i]),None)
  if p is None:return 0
  if p!=i:A[i],A[p]=A[p],A[i];ans=-ans
  v=A[i][i];ans*=v
  for j in range(i+1,n):
   t=A[j][i]/v
   for l in range(i+1,n):A[j][l]-=t*A[i][l]
   A[j][i]=0
 return ans
def order(l,m):
 return det([[binom(m+b-1,b-i+j) for j in range(len(l))] for i,b in enumerate(l)])
def rect(b,r,m):
 return reduce(lambda a,ij:a*Q(m+sum(ij),1+sum(ij)),product(range(b),range(r)),Q(1))
def ratio(b,r,k,m):
 return Q(factorial(k),rising(b+r,k))*sum(binom(m-1,j)*binom(b+r+k-1,k-j)*binom(r+j-1,j) for j in range(k+1))
def hahn(n,beta,N,x):
 return sum(Q(rising(-n,j)*rising(n+beta+1,j)*rising(-x,j),factorial(j)**2*rising(-N,j)) for j in range(n+1))
def check():
 c1=c2=c3=c4=0
 for b,r,k in product(range(1,8),range(1,8),range(0,9)):
  N=b+k-1;beta=r-k-1
  for m in range(1,8):
   R=ratio(b,r,k,m)
   assert R==Q(rising(b,k),rising(b+r,k))*hahn(k,beta,N,-m)
   assert order([b+k]+[b]*(r-1),m)==rect(b,r,m)*R
   c1+=1
  for x in range(-2,N+3):
   f=hahn(k,beta,N,x)
   assert (x+1)*(x-N)*(hahn(k,beta,N,x+1)-f)+x*(x-beta-N-1)*(hahn(k,beta,N,x-1)-f)==k*r*f
   c2+=1
   if beta<0:
    q=-beta
    assert f==Q(fall(N-x,q),fall(N,q))*hahn(r-1,q,N-q,x)
    c3+=1
  if beta<0:n,B,M=r-1,-beta,N+beta
  else:n,B,M=k,beta,N
  values=[hahn(n,B,M,x)*binom(M-x+B,M-x) for x in range(M+1)]
  for j in range(n):
   assert sum(v*x**j for x,v in enumerate(values))==0
   c4+=1
 print('PASS: determinant and hypergeometric identities',c1,'difference equations',c2,'negative-parameter factorizations',c3,'orthogonality moments',c4)
if __name__=='__main__':check()
