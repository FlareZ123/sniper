#!/usr/bin/env python3
"""Independent exact double-star Schur tests; standard library only."""
from fractions import Fraction as F
from math import comb, factorial
from functools import lru_cache as cache
from collections import defaultdict

def K(a,b):
 return sum((F(comb(b,i)*2**i*(-1)**(b-i),a+i+1) for i in range(b+1)),F(0))

def sign_test(a,b):
 n=a+b+2
 if n%2==0:
  return -F(1,2*(n-1)) if a%2 else -F(a*b,2*(n-1)*(a+1)*(b+1))
 return F(b+2,2*n*(b+1)) if a%2 else F(a,2*n*(a+1))

def near_col_odd(a,b):
 n=a+b+2
 assert n%2
 if a%2==0:
  return (-F(a,n)+F(1,2*(b+1))-K(a+1,b)-K(b,a+1)/2)/(a+1)
 A,B=a+1,b
 return (A*(A-B)+(B+1)*(3-n*(2*K(A,B)+K(B,A))))/(2*A*n*(B+1))

@cache(None)
def partitions(n,m=None):
 if not n:return ((),)
 if m is None:m=n
 return tuple((k,)+p for k in range(min(n,m),0,-1) for p in partitions(n-k,k))

@cache(None)
def character(shape,parts):
 if not parts:return int(not shape)
 k=parts[0];B=[a+len(shape)-1-i for i,a in enumerate(shape)];ans=0
 for i,b in enumerate(B):
  c=b-k
  if c<0 or c in B:continue
  A=sorted(B[:i]+[c]+B[i+1:],reverse=True)
  mu=tuple(a-len(A)+1+j for j,a in enumerate(A));mu=tuple(x for x in mu if x)
  ans+=(-1)**sum(c<a<b for a in B)*character(mu,parts[1:])
 return ans

@cache(None)
def distribution(a,b):
 n=a+b+2;P=defaultdict(int)
 for i in range(n-1):
  P[(i+2,)+(1,)*(n-i-2)]+= (i+1)*factorial(n-2)
 for i in range(a+1):
  for j in range(b+1):
   prob=comb(a,i)*comb(b,j)*sum((F((-1)**k*comb(a-i,k)*factorial(j+i+k+1)*factorial(b-j),(i+k+1)*factorial(i+k+b+2)) for k in range(a-i+1)),F(0))
   count=prob*factorial(n);assert count.denominator==1
   p=tuple(sorted((i+1,j+1)+(1,)*(a+b-i-j),reverse=True));P[p]+=int(count)
 assert sum(P.values())==factorial(n)
 assert all(v>=0 for v in P.values())
 return P

def check(a,b,full=True):
 n=a+b+2;P=distribution(a,b);f=factorial(n)
 sign=sum(F(c*(-1)**(n-len(p)),f) for p,c in P.items());assert sign==sign_test(a,b),(a,b,sign,sign_test(a,b))
 near=sum(F(c*(-1)**(n-len(p))*(p.count(1)-1),f) for p,c in P.items())
 if n%2:assert near==near_col_odd(a,b),(a,b,near,near_col_odd(a,b))
 passes=sign>=0 and near>=0
 target=a%2==1 and b%2==0 and (a>=b-1 or (a,b)==(1,4))
 assert passes==target,(a,b,passes,target)
 if full:
  coeff={l:sum(c*character(l,p) for p,c in P.items()) for l in partitions(n)}
  assert (min(coeff.values())>=0)==target,(a,b,coeff)
 return target

def main():
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--max-order',type=int,default=18);ap.add_argument('--scalar-max',type=int,default=25);args=ap.parse_args()
 print('exception table: A B D numerator C',flush=True)
 for A,B in [(2,4),(2,6),(2,8),(2,10),(4,6),(6,8),(8,10)]:
  n=A+B+1;D=3-n*(2*K(A,B)+K(B,A));N=A*(A-B)+(B+1)*D
  print(A,B,D,N,N/(2*A*n*(B+1)),flush=True)
 for a in range(1,args.scalar_max+1):
  for b in range(1,args.scalar_max+1):
   n=a+b+2;sgn=sign_test(a,b)
   if n%2:near=near_col_odd(a,b);assert (sgn>=0 and near>=0)==(a%2==1 and b%2==0 and (a>=b-1 or (a,b)==(1,4)))
   else:assert sgn<0
 print('scalar necessary criterion verified for',args.scalar_max**2,'pairs',flush=True)
 for n in range(4,args.max_order+1):
  good=sum(check(a,n-2-a) for a in range(1,n-2));print('order',n,'positive',good,'/',n-3,flush=True)
 print('PASS exact direct-integral Schur checks through',args.max_order,flush=True)
if __name__=='__main__':main()
