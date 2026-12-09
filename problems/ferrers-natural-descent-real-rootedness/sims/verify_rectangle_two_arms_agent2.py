"""Exact rectangular two-arm quotient formula and one-short-arm recurrence."""
from fractions import Fraction as Q
from math import comb,factorial
from itertools import product
from functools import reduce

def rising(x,k):return reduce(lambda a,j:a*(x+j),range(k),1)
def binom(n,k):return comb(n,k) if 0<=k<=n else 0
def det(A):
 n=len(A);prev=1;sgn=1
 for i in range(n-1):
  if A[i][i]==0:
   p=next((j for j in range(i+1,n) if A[j][i]),None)
   if p is None:return 0
   A[i],A[p]=A[p],A[i];sgn=-sgn
  v=A[i][i]
  for j in range(i+1,n):
   for l in range(i+1,n):A[j][l]=(v*A[j][l]-A[j][i]*A[i][l])//prev
   A[j][i]=0
  prev=v
 return sgn*A[-1][-1]
def order(l,m):
 return det([[binom(m+b-1,b-i+j) for j in range(len(l))] for i,b in enumerate(l)])
def rect(b,r,m):return reduce(lambda a,ij:a*Q(m+sum(ij),1+sum(ij)),product(range(b),range(r)),Q(1))
def ratio(b,r,k,t,m):
 C=b+r-1
 return Q(factorial(k),rising(C+1,k))*sum(binom(m-1,j)*binom(C+k,k-j)*binom(r+j-1,j)*sum((-1)**(t-q)*binom(b-1,t-q)*Q(rising(m+C,q)*rising(b,q),factorial(q)*rising(C,q))*Q(C+j,C+j+q) for q in range(t+1)) for j in range(k+1))
def check():
 c1=c2=c3=0
 for b,r,k,t,m in product(range(1,7),range(1,7),range(0,7),range(0,7),range(1,8)):
  a=ratio(b,r,k,t,m)
  assert a*rect(b,r,m)==order([b+k]+[b]*(r-1)+[1]*t,m)
  assert a==ratio(r,b,t,k,m)
  c1+=1;c2+=1
  if t==1:
   C=b+r-1
   assert a==(1+Q(b*m,C))*ratio(b,r,k,0,m)-Q(b*(m+C),C*(C+1))*ratio(b+1,r,k,0,m)
   c3+=1
 print('PASS: determinant comparisons',c1,'transpose symmetry',c2,'one-short recurrence',c3)
if __name__=='__main__':check()
