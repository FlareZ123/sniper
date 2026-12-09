"""Exact certificates for exclusion at s=6,7,8. Requires Python and SymPy.
Uses integer arithmetic except for exact Fraction bounds. Factor discovery is
not a primality assumption: every chosen witness is verified recursively.
"""
from math import comb,isqrt,gcd,factorial,prod
from functools import lru_cache
from fractions import Fraction as F
import sympy as sp

def V(M,r):return sum(comb(M,i) for i in range(r%2,r+1,2))
def P(M,s,u):
 a,b=1,u
 for j in range(1,s):a,b=b,u*b-j*(M-j-1)*a
 return b

def roots(M,s):return [u for u in range(M%2,min(M,2*isqrt(s*M)+2)+1,2) if P(M,s,u)==0]

@lru_cache(None)
def prime(p):
 if p==2:return True
 if p<2 or p%2==0:return False
 f={int(q):int(e) for q,e in sp.factorint(p-1).items()}
 assert prod(q**e for q,e in f.items())==p-1 and all(prime(q) for q in f)
 return any(pow(a,p-1,p)==1 and all(pow(a,(p-1)//q,p)!=1 for q in f) for a in range(2,p))

@lru_cache(None)
def fall(s):return [[factorial(n-1)//factorial(n-j) for j in range(1,n+1)] for n in range(1,s+1)]
def major(s,M,r,d,u):
 U=[0]+[M if j%d==0 else (u if 2*j%d==0 else r) for j in range(1,s+1)]
 A=[1];ff=fall(s)
 for n in range(1,s+1):A.append(sum((U[j]+2*(j%2==0))*ff[n-1][j-1]*A[n-j] for j in range(1,n+1)))
 return A[s]

def local_reject(s,M,N,u):
 r=isqrt(M-3)
 ds=[d for d in range(3,2*s+1) if N%d==0]+[2*s+1]
 return all(major(s,M,r,d,u)<2*r**s for d in ds)

def zeros(s,M,p,b):
 c=[(-1)**(j-1)*V(M,s-j)%p for j in range(1,s+1)];z=[]
 for k in range(1,b+1):
  if sum(c)%p==0:z.append(k)
  c=[(j*x)%p for j,x in enumerate(c,1)]
 return z

def scan(s,r,L,K,expected):
 a,b=F(1),L
 for j in range(1,s):
  a,b=b,L*b-j*a
  assert b>0
 assert L*L*(1+F(3,r*r))<=K*K
 assert all(major(s,r*r+3,r,d,K*r)<2*r**s for d in range(3,2*s+2))
 left=[];pc=fc=lc=0
 for M in range(2*s+3,r*r+3):
  N=V(M,s);rr=roots(M,s) if N%2==0 else [0]
  if not rr:pc+=1;continue
  if N&(N-1) and local_reject(s,M,N,max(rr)):lc+=1;continue
  for p in sorted(map(int,sp.factorint(N)),reverse=True):
   if p<=s:continue
   if p>M+1:
    z=zeros(s,M,p,M);reject=not z or (p-1)%gcd(*z)!=0
   elif p<=50000:
    reject=not zeros(s,M,p,p-2) and (s%2==0 or M%p!=0)
   else:reject=False
   if reject:
    assert N%p==0 and prime(p)
    fc+=1;break
  else:left.append(M)
 assert (pc,lc,fc,left)==expected,(s,pc,lc,fc,left)
 print(s,pc,lc,fc,left,flush=True)

def fiber_matrix(n,s):
 p=len(n);xs=[x for x,v in enumerate(n) if v];cols=[]
 for x in xs:
  m=n[:];m[x]-=1;D=[[0]*p for _ in range(s)];D[0][0]=1
  for z,c in enumerate(m):
   if not c:continue
   for j in range(s-1,0,-1):
    for k in range(1,min(c,j)+1):
     for y,v in enumerate(D[j-k]):D[j][(y+k*z)%p]+=comb(c,k)*v
  cols.append([sum(D[j][(y-x)%p] for j in range((s-1)%2,s,2)) for y in range(p)])
 return xs,[[c[y]-c[0] for c in cols] for y in range(1,p)]

def rank(A,p):
 A=[[v%p for v in r] for r in A];n=len(A[0]);i=0
 for j in range(n):
  k=next((k for k in range(i,len(A)) if A[k][j]),None)
  if k is None:continue
  A[i],A[k]=A[k],A[i];v=pow(A[i][j],-1,p);A[i]=[x*v%p for x in A[i]]
  for k in range(i+1,len(A)):
   v=A[k][j];A[k]=[(x-v*y)%p for x,y in zip(A[k],A[i])]
  i+=1
 return i

if __name__=='__main__':
 scan(6,65,F(333,100),F(7,2),(3155,936,122,[]))
 scan(7,105,F(94,25),F(4),(4127,5678,1205,[22]))
 scan(8,159,F(83,20),F(9,2),(12632,11835,798,[]))
 assert V(22,7)==198440==2**3*5*11**2*41
 assert zeros(7,22,41,22)==[20]
 n=[2]+[int(pow(x,20,41)==1) for x in range(1,41)]
 xs,A=fiber_matrix(n,7)
 assert len(xs)==21 and rank(A,5)==21
 print('all exclusions verified')
