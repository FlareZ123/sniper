"""Exact small-case certificate for unique sums of exactly three elements."""
from math import comb,isqrt,gcd,prod
from itertools import product,combinations
from functools import lru_cache
Q=10000

def factors(n):
 f={};p=2
 while p*p<=n:
  while n%p==0:f[p]=f.get(p,0)+1;n//=p
  p+=1
 if n>1:f[n]=1
 return f

def divisors(n):return [d for d in range(1,n+1) if n%d==0]
def parts(e,low=1):
 if not e:yield ();return
 for x in range(low,e+1):
  for p in parts(e-x,x):yield (x,)+p
def groups(N):
 f=factors(N)
 for pps in product(*[list(parts(e)) for e in f.values()]):
  yield tuple(p**e for p,pp in zip(f,pps) for e in pp)

def comps(m,p):
 if p==1:yield (m,);return
 for n in range(m+1):
  for c in comps(m-n,p-1):yield (n,)+c

def uniform(n,r=3):
 p=len(n);D=[[0]*p for _ in range(r+1)];D[0][0]=1
 for z,c in enumerate(n):
  for j in range(r,0,-1):
   for k in range(1,min(c,j)+1):
    for y,v in enumerate(D[j-k]):D[j][(y+k*z)%p]+=comb(c,k)*v
 return len(set(D[r]))==1

@lru_cache(None)
def patterns(m,p):return [n for n in comps(m,p) if n[0]==max(n) and uniform(n)]

def sqrt_up(x):
 z=isqrt(x*Q*Q)
 return z+(z*z<x*Q*Q)

def bound(m,N,rr,sharp=False):
 ds=divisors(N);U={1:m*Q,2:max(rr)*Q}
 if N%3==0:
  poss=patterns(m,3)
  if not poss:return None
  U[3]=sqrt_up(max(sum(x*x for x in n)-sum(n[i]*n[(i+1)%3] for i in range(3)) for n in poss))
 if N%4==0:
  poss=patterns(m,4)
  U[4]=sqrt_up(max((n[0]-n[2])**2+(n[1]-n[3])**2 for n in poss)) if poss else -1
 if sharp:
  for p in factors(N):
   if p<5:continue
   if (m,p)==(12,11):
    assert [k for k in range(1,10) if (comb(m,2)-m*pow(2,k-1,11)+pow(3,k-1,11))%11==0]==[1]
    assert comb(11,3)>N//11
    U[p]=Q
   else:
    poss=patterns(m,p)
    if not poss:return None
    U[p]=max(m-p*min(n) for n in poss)*Q
 for d in ds:
  if d in U:continue
  e=d//gcd(d,2);f=d//gcd(d,3)
  if (e<d and U[e]<0) or (f<d and U[f]<0):U[d]=-1;continue
  # The first positive grid point at/above the positive root is an upper bound.
  lo=0;hi=m*Q+1
  while hi-lo>1:
   x=(lo+hi)//2
   V=x if e==d else U[e];W=x if f==d else U[f]
   if x**3>=3*x*V*Q+2*W*Q**2:hi=x
   else:lo=x
  U[d]=hi
 return U

def possible(m,N,U):
 if U is None:return []
 out=[]
 for g in groups(N):
  c={}
  for d in divisors(N):c[d]=prod(gcd(x,d) for x in g)-sum(n for e,n in c.items() if d%e==0)
  if any(n and U[d]<0 for d,n in c.items()):continue
  if sum(n*U[d]**2 for d,n in c.items() if n)>=N*m*Q**2:out.append(g)
 return out

def scan():
 rough=[];sharp=[]
 for m in range(6,39):
  N=comb(m,3);rr=[0]
  if N%2==0:
   z=isqrt(3*m-2)
   rr=[u for u in (0,z) if u%2==m%2 and (u==0 or u*u==3*m-2)]
  if not rr:continue
  U=bound(m,N,rr);g=possible(m,N,U)
  if g:rough.append(m)
 assert rough==[6,7,8,10,12],rough
 for m in rough:
  N=comb(m,3);z=isqrt(3*m-2)
  rr=[u for u in (0,z) if u%2==m%2 and (u==0 or u*u==3*m-2)] if N%2==0 else [0]
  g=possible(m,N,bound(m,N,rr,True))
  if g:sharp.append((m,g))
 assert sharp==[(6,[(2,2,5),(4,5)]),(7,[(5,7)]),(8,[(8,7)])],sharp
 print('Parseval survivors:',sharp)

# For m=7 and m=8 the uniform C_m projection makes A a transversal.
# The incidence matrix after translating the lift of residue 0 to identity
# has m-1 columns, and full rank modulo the remaining prime.
def fiber_rank(p,q):
 cols=[]
 for x in range(1,p):
  D=[0]*p
  for a,b in combinations([z for z in range(p) if z!=x],2):D[(a+b+x)%p]+=1
  cols.append(D)
 A=[[(c[y]-c[0])%q for c in cols] for y in range(1,p)];i=0
 for j in range(p-1):
  k=next((k for k in range(i,p-1) if A[k][j]),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i];v=pow(A[i][j],-1,q);A[i]=[x*v%q for x in A[i]]
  for k in range(i+1,p-1):
   v=A[k][j];A[k]=[(x-v*y)%q for x,y in zip(A[k],A[i])]
  i+=1
 return i

if __name__=='__main__':
 scan()
 for p,q in [(7,5),(8,7)]:
  assert patterns(p,p)==[(1,)*p]
  assert fiber_rank(p,q)==p-1
 assert sorted(sum(x)%20 for x in combinations([0,1,2,4,7,13],3))==list(range(20))
 assert sorted(sum(x)%6 for x in combinations([0,1,2,4],2))==list(range(6))
 print('All exact-two and exact-three finite certificates passed.')
