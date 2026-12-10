from math import comb
from functools import lru_cache

def K(n):
 if n<=14:return [0,1,3,6,12,20,33,49,74,105,151,209,303,421,605][n]
 if n%3==0:return (121*3**((n-6)//3)+66*((n-6)//3)-9)//4
 if n%3==1:return (529*3**((n-10)//3)+66*((n-10)//3)+31)//4
 return (253*3**((n-8)//3)+66*((n-8)//3)+11)//4
@lru_cache(None)
def prod(k,p):
 if p<k:return 0
 if k==0:return 1
 q,r=divmod(p,k);return q**(k-r)*(q+1)**r

def comps(n,k):
 if k==1:
  if n>=1:yield (n,)
 else:
  for i in range(1,n-k+2):
   for w in comps(n-i,k-1):yield (i,)+w

def cap(w,s):
 d=len(w);z=1+(s-d+1)+comb(s-d+1,2)
 for j in range(1,d+1):
  b=s-max(0,d-j-1);p=1
  for a in w[:j]:p*=a
  z+=p*prod(j+2,b+2)
  for i in range(1,min(j,d-j)+1):
   p=1
   for a in w[:i]:p*=comb(a,2)
   for a in w[i:j]:p*=a
   # Equal arms determined up to reversal by unordered pairs; unequal anchored by next singleton.
   z+=p*prod(i+j+2,b+2)
 return z

def compatible(x,y,r):
 # Include endpoint singleton in every ball.
 return all(2+sum(x[:t])+sum(y[:len(y)-1-t])<=r for t in range(len(x)))

def maxd(n,r):
 s=n-r;g=K(n)-K(n-1)
 for d in range(r-1,0,-1):
  w=[v for v in comps(r-1,d) if cap(v,s)>=g]
  # test unordered pairs of endpoint width profiles; both actual endpoints can have the same profile.
  if any(compatible(x,y,r) for i,x in enumerate(w) for y in w[i:]):return d
 return 0
if __name__=='__main__':
 import sys
 start=int(sys.argv[1]) if len(sys.argv)>1 else 15; end=int(sys.argv[2]) if len(sys.argv)>2 else 32
 for n in range(start,end+1):
  ds=[maxd(n,r) for r in range(1,n//2+1)]
  print(n,','.join(map(str,ds)),flush=True)
