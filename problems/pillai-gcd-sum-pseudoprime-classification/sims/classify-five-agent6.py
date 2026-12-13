"""Deterministic, standard-library exhaustive certificate for squarefree gcd-sum pseudoprimes with <=5 factors."""
from math import gcd,isqrt,prod
from collections import Counter
from bisect import bisect_left,bisect_right
MAX=12_000_000
sieve=bytearray(b'\x01')*(MAX+1);sieve[:2]=b'\x00\x00'
for p in range(2,isqrt(MAX)+1):
 if sieve[p]:sieve[p*p::p]=b'\x00'*((MAX-p*p)//p+1)
P=[i for i in range(2,MAX+1) if sieve[i]]
def isprime(n):
 if n<=MAX:return n>=2 and bool(sieve[n])
 assert isqrt(n)<=MAX,n
 for p in P:
  if p*p>n:return True
  if n%p==0:return False
 return True

def divisors(n):
 assert 1<=n<=MAX*MAX,n
 ds=[1];a=n
 for p in P:
  if p*p>a:break
  if a%p:continue
  e=0
  while a%p==0:a//=p;e+=1
  ds=[d*p**j for j in range(e+1) for d in ds]
 if a>1:ds += [d*a for d in ds]
 return sorted(ds)

def solve(k):
 stats=Counter();sol=[]
 def rec(c,pr,A,B):
  m=k-len(pr);stats[m]+=1;D=(1<<m)*B-c*A
  if D<=0:return
  lo=pr[-1]+1 if pr else 2
  if m==2:
   K=4*B*B-D*(B+1)
   if K<=0 or D*lo>2*B+isqrt(K):return
   stats['pairs']+=1;stats['max_K']=max(stats['max_K'],K)
   for d in divisors(K):
    if d*d>=K:break
    p,r=divmod(d+2*B,D);q,t=divmod(K//d+2*B,D)
    if r or t or p<lo or q<=p or not isprime(p) or not isprime(q):continue
    ps=pr+(p,q);n=prod(ps)
    assert 1+prod(2*x-1 for x in ps)==c*n
    sol.append((n,c,ps))
   return
  hi=(m*(1<<(m-1))*B-1)//D
  if hi<lo:return
  assert hi<=MAX
  for p in P[bisect_left(P,lo):bisect_right(P,hi)]:
   if B*(2*p-1)**m>=c*A*p**m:break
   if not pr and p!=2 and c%4!=2:continue
   if gcd(A,2*p-1)>1 or B%p==0:continue
   rec(c,pr+(p,),A*p,B*(2*p-1))
 for c in range(2,1<<k,2):rec(c,(),1,1)
 print(k,sorted(sol),dict(stats),flush=True)
 return sol
if __name__=='__main__':
 for k in (2,3,4):assert solve(k)==[]
 assert solve(5)==[(23492890653051,26,(3,37,43,42307,116341))]
 print('PASS: no solutions with 2,3,4 factors; unique solution with 5 factors.')
