"""Exact simultaneous index-3/5/7 split for the finite odd-order reduction."""
from math import isqrt, comb
from fractions import Fraction
from functools import lru_cache
def F(m): return 1+(m+1)**2//4
@lru_cache(None)
def divs(M):return tuple(i for i in range(1,isqrt(M)+1) if M%i==0)+tuple(M//i for i in range(isqrt(M),0,-1) if M%i==0 and i*i!=M)
@lru_cache(None)
def primes(M):return tuple(i for i in divs(M) if i>1 and len(divs(i))==2)
def cap(M,h,m):return isqrt(4*min(h-1,(F(m)-1)//(M//h))-1)-1
def mrange(M):return range(next(m for m in range(1,2*isqrt(M)+3) if 2*F(m)>M+1),isqrt(4*M-5)+1)
def mixed(M):return M%3==0 and len(primes(M))>1
def prob(n,t):
 if n<2*(t+1):return Fraction(1)
 return max((Fraction(sum(comb(n-2*j,i) for i in range(min(n-2*j,t-j)+1)),2**(n-2*j)) for j in range(min(t,n//2)+1)),default=Fraction(0))
def count(M,m,p):
 R=1
 while M%(p*R)==0 and (p!=3 or p*R*(m*m-M)<=M*(m-1)):R*=p
 return (R-1)//(p-1)
def check(M,m,targets):
 d=1 if m%2 else 2
 active=[(p,t,m-cap(M,M//p,m)-d,count(M,m,p)) for p,t in targets if M%p==0 and M//p>1]
 if all(c==1 for p,t,n,c in active):
  r=len(active)
  if all((n-(2**(r-1) if r else 0))//2>=t for p,t,n,c in active):return True
 return 2*sum(c*prob(n,t-1) for p,t,n,c in active)<1
if __name__=='__main__':
 targets=[(3,6),(5,8),(7,10)]
 bad=[]; rows=0
 for M in range(57,10000,6):
  if not mixed(M):continue
  for m in mrange(M):
   rows+=1
   if not check(M,m,targets):bad.append((M,m))
 print('split',rows,'residual',len(bad),'max',max(bad,default=None))
 assert rows==66586 and len(bad)==617 and max(bad)[0]==1125
