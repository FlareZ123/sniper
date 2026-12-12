from math import isqrt
from functools import lru_cache
F=lambda a: 1+(a+1)**2//4
def Q(c,b):
 c=max(c,0); t,r=divmod(c,b)
 return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)
def prime(p):return p>=2 and all(p%d for d in range(2,isqrt(p)+1))
@lru_cache(None)
def primes(h):return [p for p in range(3,h+1,2) if h%p==0 and prime(p)]
def ceildiv(x,y):return -(-x//y)
def greedy(N,b,t):
 t=min(t,N); q,r=divmod(N,b);v=0
 for d in [q+1]*r+[q]*(b-r):
  a=min(t,d);v+=a*a//4;t-=a
  if not t:return v
 return v

def try_row(c,n,m):
 j=(c-1)//n; h=3*n
 q=max(3,ceildiv(max(1127,F(m-1)+1,(c+2)**2),h));q+=q%2==0
 if q*h>2*F(m)-2:return 'noorder'
 a=min((n-1)//2,isqrt(4*min(h-1,(F(m)-1)//q)-1)-2)
 if a<0:return 'noorigin'
 if c>a+j*n:return 'Jinjectivity'
 if n%3==0:return 'nine'
 for l in primes(n):
  b=3*j*n//l;bfull=b+(3*n//l+1)//2
  if m>=8*(l-1):return 'dedup'
  if c-a>b*isqrt(4*l-5) or c+1>bfull*isqrt(4*l-5):return 'primecap'
  if greedy(c-a,b,m//4)>=l-1:return 'outsidegreedy'
  if greedy(c+1,bfull,m//4)>=l-1:return 'allgreedy'
 return (c,n,m,j,q,a,[(l,greedy(c-a,3*j*n//l,m//4),greedy(c+1,3*j*n//l+(3*n//l+1)//2,m//4)) for l in primes(n)])
def zbound(h,m,c,a):
 c=max(c,0)
 b=2 if h==5 and a==2 else min(h//3+1 if p==3 else h//p*isqrt(4*p-5) for p in primes(h))
 z=Q(c,b)
 for l in primes(h):
  if l!=3 and m<8*(l-1):continue
  e=min(c,0 if h==3 and a else 1) if l==3 else min(c,l-2)
  z=max(z,Q(c-e,h//l)+e,Q(c,h//l+e))
 return z

from math import gcd
from collections import Counter

def testfulluniform(c,n,m,l,t):
 lower=max(1127,F(m-1)+1,(c+2)**2)
 upper=2*F(m)-2
 rows=0;bad=[];nonfull=0
 for h in range(l,upper//3+1,2*l):
  period=3*n//gcd(h,3*n)
  qbase=ceildiv(max(3,ceildiv(lower,h)),period)
  qbase+=qbase%2==0
  qbase*=period
  if qbase>upper//h:continue
  for a in range(isqrt(4*min(h-1,(F(m)-1)//qbase)-1)):
   z=zbound(h,m,m-a-t,a)
   lo=max(3,ceildiv(lower,h),z+1)
   q=ceildiv(lo,period)
   q+=q%2==0
   q*=period
   hi=min(upper//h,(F(m)-1)//F(a))
   rows+=1
   if q>hi:continue
   nonfull+=1
   if q*F(a)+(h-F(a))*z<F(m):bad.append((h,a,z,q,hi))
 return not bad,(rows,nonfull,bad[:10])

bad=[];good=Counter();examples=[];Nrows=0;Nnonfull=0;counts=Counter()
for c in range(21,52):
 for n in range(3,c,2):
  for m in range(2*c+1,2*c+6):
   r=try_row(c,n,m)
   if not isinstance(r,tuple):counts[r]+=1;continue
   _,_,_,j,q,a,_=r
   found=False;fail=[]
   for l in primes(n):
    b=3*j*n//l;bfull=b+(3*n//l+1)//2
    for N,bb,origin in [(c-a,b,True),(c+1,bfull,False)]:
     for t in range(2,N+1):
      W=greedy(N,bb,t)
      if W>=l-1:
       ok,why=testfulluniform(c,n,m,l,t)
       Nrows+=why[0];Nnonfull+=why[1]
       if ok:found=True;examples.append((c,n,m,a,l,t,origin));break
       fail.append((l,t,origin,why));break
     if found:break
    if found:break
   if not found:bad.append((r,fail))
print('initial',counts);print('resolved',len(examples),'bad',len(bad),'rows',Nrows,'nonfull',Nnonfull)
print('bad sample',bad[:20]);print('max cost',max((t/m for c,n,m,a,l,t,o in examples),default=0))
assert sum(counts.values())==2490
assert len(examples)==105 and not bad
assert Nrows==25218 and Nnonfull==471
