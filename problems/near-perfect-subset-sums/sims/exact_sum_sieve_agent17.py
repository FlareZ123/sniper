"""Exact arithmetic character-order and quotient tests for unique exact-r sums."""
from math import comb,isqrt,gcd,factorial,prod
from itertools import product,combinations,combinations_with_replacement
from functools import lru_cache
import sympy as sp
Q=1000

@lru_cache(None)
def factors(N):
 f={int(p):int(e) for p,e in sp.factorint(N).items()}
 assert prod(p**e for p,e in f.items())==N
 assert all(p>=2 and all(p%d for d in range(2,isqrt(p)+1)) for p in f)
 return f

def divisors(f):return sorted(prod(p**e for p,e in zip(f,es)) for es in product(*(range(v+1) for v in f.values())))
def P(m,r,u):
 a,b=1,u
 for j in range(1,r):a,b=b,u*b-j*(m-j+1)*a
 return b

def roots(m,r):return [u for u in range(m%2,min(m,2*isqrt(r*m)+2)+1,2) if P(m,r,u)==0]

@lru_cache(None)
def ff(r):return [[factorial(n-1)//factorial(n-j) for j in range(1,n+1)] for n in range(1,r+1)]
def major(r,U):
 A=[1]
 for n in range(1,r+1):A.append(sum(U[j]*ff(r)[n-1][j-1]*A[n-j] for j in range(1,n+1)))
 return A[r]

def basic_major(r,m,x,d,u):
 return major(r,[0]+[m if j%d==0 else (u if 2*j%d==0 else x) for j in range(1,r+1)])

def local_reject(r,m,N,u):
 x=isqrt(m-3);ds=[d for d in range(3,2*r+1) if N%d==0]+[2*r+1]
 return all(basic_major(r,m,x,d,u)<2*x**r for d in ds)

def comps(m,p):
 if p==1:yield (m,);return
 for n in range(m+1):
  for c in comps(m-n,p-1):yield (n,)+c

def subset_counts(n,r):
 p=len(n);D=[[0]*p for _ in range(r+1)];D[0][0]=1
 for z,c in enumerate(n):
  for j in range(r,0,-1):
   for k in range(1,min(c,j)+1):
    for y,v in enumerate(D[j-k]):D[j][(y+k*z)%p]+=comb(c,k)*v
 return D[r]

def uniform(n,r):return len(set(subset_counts(n,r)))==1
@lru_cache(None)
def patterns(m,p,r):return [n for n in comps(m,p) if n[0]==max(n) and uniform(n,r)]
def parts(e,low=1):
 if not e:yield ();return
 for x in range(low,e+1):
  for p in parts(e-x,x):yield (x,)+p

def groups(f):
 for pps in product(*[list(parts(e)) for e in f.values()]):
  yield tuple(p**e for p,pp in zip(f,pps) for e in pp)

def zeros(m,p,r):
 co=[(-1)**(j-1)*comb(m,r-j)%p for j in range(1,r+1)];z=[]
 for k in range(1,p-1):
  if sum(co)%p==0:z.append(k)
  co=[x*j%p for j,x in enumerate(co,1)]
 return z

def bound(m,r,N,rr,fac,patternlim=100000):
 ds=divisors(fac);U={1:m*Q,2:max(rr)*Q}
 for d in ds:
  if d<=2:continue
  if d<=r+2 and comb(m+d-1,d-1)<=patternlim:
   poss=patterns(m,d,r)
   if not poss:U[d]=-1;continue
   if d==3:U[d]=isqrt(max(sum(x*x for x in n)-sum(n[i]*n[(i+1)%3] for i in range(3)) for n in poss)*Q*Q)+1
   elif d==4:U[d]=isqrt(max((n[0]-n[2])**2+(n[1]-n[3])**2 for n in poss)*Q*Q)+1
   else:U[d]=max(m-d*min(n) for n in poss)*Q
   continue
  if d in fac and d>r:
   p=d;z=zeros(m,p,r)
   if not z:
    assert m%p==0
    U[d]=0;continue
   if z==[1] and m%p and comb(p,r)>N//p:
    U[d]=(m%p)*Q;continue
  J=[d//gcd(d,j) for j in range(1,r+1)]
  if any(e<d and U[e]<0 for e in J):U[d]=-1;continue
  lo=0;hi=m*Q+1
  while hi-lo>1:
   x=(lo+hi)//2
   B=[0]+[(x if e==d else U[e])*Q**(j-1) for j,e in enumerate(J,1)]
   if major(r,B)<=2*x**r:hi=x
   else:lo=x
  U[d]=hi
 return U,ds

def possible(m,N,fac,U,ds):
 out=[]
 for g in groups(fac):
  c={}
  for d in ds:c[d]=prod(gcd(x,d) for x in g)-sum(n for e,n in c.items() if d%e==0)
  if any(n and U[d]<0 for d,n in c.items()):continue
  if sum(n*U[d]**2 for d,n in c.items() if n)>=N*m*Q**2:out.append(g)
 return out

def moments(m,p,r):
 b=p-2
 D=[[0]*(b+1) for _ in range(r+1)]
 for n in range(1,r+1):
  for k in range(1,b+1):D[n][k]=sum((-1)**(j-1)*pow(j,k-1,p)*comb(m,n-j) for j in range(1,n+1))%p
 pw=[[(-1)**(j-1)*pow(j,k,p)%p for k in range(b+1)] for j in range(r+1)]
 inv=[0]+[pow(i,-1,p) for i in range(1,r+1)]
 A=[[0]*(b+1) for _ in range(r+1)]
 for n in range(r+1):A[n][0]=comb(m,n)%p
 a=[0]*(b+1)
 def rec(k,nz):
  if k>b:
   fac=1;P=[]
   for j in range(1,b+1):
    fac=fac*j%p
    if a[j]:P.append((j,a[j]*fac%p))
   yield P
   return
  base=[0]*(r+1)
  for n in range(1,r+1):
   v=0
   for j in range(1,n+1):
    v+=(-1)**(j-1)*m*base[n-j]
    for l in nz:v+=a[l]*pw[j][l]*A[n-j][k-l]
   base[n]=v*inv[n]%p
  if D[r][k]:vals=[-base[r]*pow(D[r][k],-1,p)%p]
  elif base[r]==0:vals=[0] if k==1 and m%p else range(p)
  else:return
  for v in vals:
   a[k]=v
   for n in range(1,r+1):A[n][k]=(base[n]+v*D[n][k])%p
   yield from rec(k+1,nz+([k] if v else []))
  a[k]=0
 yield from rec(1,[])

def quotient(m,p,r):
 mo=0;tested=0;good=[];N=comb(m,r)
 maxn=max(n for n in range(m+1) if comb(n,r)<=N//p)
 xp=[[pow(x,(-k)%(p-1),p) for k in range(p-1)] for x in range(1,p)]
 for P in moments(m,p,r):
  mo+=1
  base0=[-sum(v*row[k] for k,v in P)%p for row in xp]
  for c in range(p):
   base=[(m-sum((v+c)%p for v in base0))%p]+[(v+c)%p for v in base0]
   if max(base)>maxn or sum(base)>m:continue
   e=(m-sum(base))//p
   if sum(base)+e*p!=m:continue
   elig=[i for i in range(p) if base[i]+p<=maxn]
   for ids in combinations_with_replacement(elig,e):
    n=base[:]
    for i in ids:n[i]+=p
    if max(n)>maxn:continue
    tested+=1
    if uniform(n,r):good.append(n)
 return mo,tested,good

def matrix(n,r):
 p=len(n);xs=[x for x,v in enumerate(n) if v];cols=[]
 for x in xs:
  m=n[:];m[x]-=1;D=subset_counts(m,r-1)
  cols.append([D[(y-x)%p] for y in range(p)])
 return xs,[[c[y]-c[0] for c in cols] for y in range(1,p)]

def expr(A,q,e):
 M=q**e;A=[[v%M for v in r] for r in A];n=len(A[0]);i=0;piv=[]
 for j in range(n):
  k=next((k for k in range(i,len(A)) if A[k][j]%q),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i];v=pow(A[i][j],-1,M);A[i]=[x*v%M for x in A[i]]
  for k in range(len(A)):
   if k==i:continue
   v=A[k][j];A[k]=[(x-v*y)%M for x,y in zip(A[k],A[i])]
  i+=1;piv.append(j)
 free=[j for j in range(n) if j not in piv];E=[]
 for j in range(n):
  if j in piv:E.append(tuple(-A[piv.index(j)][k]%M for k in free))
  else:E.append(tuple(int(j==k) for k in free))
 return M,E

def collide(n,r):
 p=len(n);N=comb(sum(n),r);K=N//p
 assert N%p==0 and K%p
 xs,A=matrix(n,r);es=[expr(A,q,e) for q,e in factors(K).items()]
 avail=[i for i,x in enumerate(xs) if n[x]<=r];seen={}
 for j in range(1,r+1):
  for ids in combinations(avail,j):
   k=sum(n[xs[i]] for i in ids)
   if k>r:continue
   key=(k,sum(xs[i]*n[xs[i]] for i in ids)%p,tuple(tuple(sum(E[i][t] for i in ids)%M for t in range(len(E[0]))) for M,E in es))
   if key in seen:return tuple(xs[i] for i in seen[key]),tuple(xs[i] for i in ids)
   seen[key]=ids
 return None

def canonical(n):
 p=len(n);return min(tuple(n[(x*a)%p] for x in range(p)) for a in range(1,p))
