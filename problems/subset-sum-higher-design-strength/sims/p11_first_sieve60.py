from math import comb
from collections import Counter,defaultdict
from functools import lru_cache
P=(3,5,7,11)
L=11022

def orders(primes,lim):
 out=[(1,())]
 for p in primes:
  pp=[(1,0)];a=p;e=1
  while a<lim:pp.append((a,e));a*=p;e+=1
  out=[(n*a,es+(e,)) for n,es in out for a,e in pp if n*a<lim]
 return sorted(out)
@lru_cache(None)
def bc(n,k):return comb(n,k) if 0<=k<=n else 0

def scalar_num(p,m,s,a):
 return (m-2)*(a*(a-1)//2*(m-1-s)+(p-a)*(p-a-1)//2*s)-p*(p-1)*s*(m-1-s)

fail=[];zeros=[];N=0
for n,es in orders(P,L):
 if not es[-1] or sum(e>0 for e in es)<2 or n<159:continue
 for k in range(80 if es[0] else 78,(n-3)//2+1,3 if es[0] else 1):
  # A69 forces k=2 mod 3 whenever 3 divides n.
  for p,e in zip(P,es):
   if not e or p==3:continue
   m=n//p;s,r=divmod(k,p);a=r+1
   B=bc(m-3,s-1);U=bc(m//3,s//3);J=(n-1+k+1)*k*U
   C=scalar_num(p,m,s,a);den=s*(m-1-s)
   N+=1
   if C==0:zeros.append((n,k,p,a))
   if B<=2*J or (C and B*abs(C)<=den*J):fail.append((n,k,p,a,B<=2*J,C and B*abs(C)<=den*J))
print('tests',N,'fail',len(fail),'zeros',len(zeros),'maxn',max(x[0] for x in fail))
print('by n',Counter(x[0] for x in fail))
print('zeros',zeros[:100])
assert N==103687 and len(fail)==154 and not zeros and max(x[0] for x in fail)==539
