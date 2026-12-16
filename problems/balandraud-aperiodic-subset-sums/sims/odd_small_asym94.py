from functools import lru_cache
from math import comb, isqrt
from fractions import Fraction
import sys

def F(m): return 1+(m+1)**2//4
def cap(M,h,m):return isqrt(4*min(h-1,(F(m)-1)//(M//h))-1)-1
def count(M,m,p):
 R=1
 while M%(p*R)==0 and (p!=3 or p*R*(m*m-M)<=M*(m-1)):R*=p
 return (R-1)//(p-1)
@lru_cache(None)
def hyp(N,b,k,t):
 if t<0:return Fraction(0)
 if N==0:return Fraction(1)
 lo=max(0,k-(N-b));hi=min(b,k,t)
 if hi<lo:return Fraction(0)
 return Fraction(sum(comb(b,x)*comb(N-b,k-x) for x in range(lo,hi+1)),comb(N,k))
@lru_cache(None)
def worst(m,P,S,O,T):
 N=m-2*P;k=S-P
 ans=Fraction(0)
 for j in range(min(P,T-1)+1):
  b=max(0,O-2*j)
  if b>N:continue
  ans=max(ans,hyp(N,b,k,T-j-1))
 return ans

def single(m,P,S,O,T,V):
 N=m-2*P;k=S-P
 for j in range(P+1):
  b=max(0,O-2*j)
  if b>N:continue
  lo=max(0,k-(N-b),T-j);hi=min(k,b,b+j-V)
  if lo>hi:return False
 return True

def check(M,m,skew,targets):
 S=m//2-skew;R=m-S
 active=[(p,T,V,count(M,m,p),m-cap(M,M//p,m)) for p,T,V in targets]
 for P in range(S+1):
  if len(active)==1 and active[0][3]==1:
   p,T,V,c,O=active[0]
   if single(m,P,S,O,T,V):continue
  if sum(c*(worst(m,P,S,O,T)+worst(m,P,R,O,V)) for p,T,V,c,O in active)>=1:return False
 return True
if __name__=='__main__':
 b=[];nt=0
 for line in open(sys.argv[1]):
  _,M,m,sk,*t=line.split();M,m,sk=map(int,(M,m,sk));targets=[tuple(map(int,z.split(':'))) for z in t];nt+=1
  if not check(M,m,sk,targets):b.append((M,m,sk,targets))
 print('rows',nt,'split bad',len(b),'max',max(b,default=None),'orders',len(set(x[0] for x in b)))
 print(*b,sep='\n')
 assert nt==2747 and not b
