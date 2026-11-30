"""Exact certificate for s=5. SymPy supplies factors; Lucas witnesses verify them."""
from math import comb,isqrt,gcd,factorial,prod
from functools import lru_cache
from fractions import Fraction as F
from itertools import combinations_with_replacement
import sympy as sp

s=5

def V(M,r):return sum(comb(M,i) for i in range(r%2,r+1,2))
def P(M,u):
 a,b=1,u
 for j in range(1,s):a,b=b,u*b-j*(M-j-1)*a
 return b

def roots(M):return [u for u in range(M%2,min(M,2*isqrt(s*M)+2)+1,2) if P(M,u)==0]

def zeros(M,p,b):
 c=[(-1)**(j-1)*V(M,s-j)%p for j in range(1,s+1)];z=[]
 for k in range(1,b+1):
  if sum(c)%p==0:z.append(k)
  c=[(j*x)%p for j,x in enumerate(c,1)]
 return z

@lru_cache(None)
def prime(p):
 if p==2:return True
 if p<2 or p%2==0:return False
 f={int(q):int(e) for q,e in sp.factorint(p-1).items()}
 assert prod(q**e for q,e in f.items())==p-1 and all(prime(q) for q in f)
 return any(pow(a,p-1,p)==1 and all(pow(a,(p-1)//q,p)!=1 for q in f)
            for a in range(2,p))

def bound(r,d,K):
 B=[F(0),F(1)]+[F(r*r+3,r**j) if j%d==0 else (K/r**(j-1) if 2*j%d==0 else F(1,r**(j-1))) for j in range(2,s+1)]
 A=[F(1)]
 for n in range(1,s+1):A.append(sum((B[j]+(F(2,r**j) if j%2==0 else 0))*A[n-j] for j in range(1,n+1))/n)
 return A[s]*factorial(s)


def uniform(n):
 p=len(n);M=sum(n);N=V(M,s)
 dp=[[0]*p for _ in range(s+1)];dp[0][0]=1
 for x,v in enumerate(n):
  if not v:continue
  for j in range(s,0,-1):
   for k in range(1,min(v,j)+1):
    z=comb(v,k); shift=x*k%p
    for y,c in enumerate(dp[j-k]):dp[j][(y+shift)%p]+=z*c
 return all(sum(dp[j][x] for j in range(s%2,s+1,2))==N//p for x in range(p))


def moments(M,p):
 b=p-2
 D=[[0]*(b+1) for _ in range(s+1)]
 for n in range(1,s+1):
  for k in range(1,b+1):D[n][k]=sum((-1)**(j-1)*pow(j,k-1,p)*V(M,n-j) for j in range(1,n+1))%p
 pw=[[(-1)**(j-1)*pow(j,k,p)%p for k in range(b+1)] for j in range(s+1)]
 inv=[0]+[pow(i,-1,p) for i in range(1,s+1)]
 A=[[0]*(b+1) for _ in range(s+1)]
 for n in range(s+1):A[n][0]=V(M,n)%p
 a=[0]*(b+1)
 def rec(k,nz):
  if k>b:
   fac=1;P=[]
   for j in range(1,b+1):
    fac=fac*j%p
    if a[j]:P.append((j,a[j]*fac%p))
   yield P
   return
  base=[0]*(s+1)
  for n in range(1,s+1):
   v=0
   for j in range(1,n+1):
    v+=((-1)**(j-1)*M+2*(j%2==0))*base[n-j]
    for l in nz:v+=a[l]*pw[j][l]*A[n-j][k-l]
   base[n]=v*inv[n]%p
  if D[s][k]:vals=[-base[s]*pow(D[s][k],-1,p)%p]
  elif base[s]==0:vals=range(p)
  else:return
  for v in vals:
   a[k]=v
   for n in range(1,s+1):A[n][k]=(base[n]+v*D[n][k])%p
   yield from rec(k+1,nz+([k] if v else []))
  a[k]=0
 yield from rec(1,[])


def quotient(M,p):
 mo=0;tested=0;good=[]
 xp=[[pow(x,(-k)%(p-1),p) for k in range(p-1)] for x in range(1,p)]
 for P in moments(M,p):
  mo+=1
  base0=[-sum(v*row[k] for k,v in P)%p for row in xp]
  for c in range(p):
   base=[0]+[(v+c)%p for v in base0]
   if sum(base)>=M:continue
   for e in range((M-sum(base)-1)//p+1):
    for ids in combinations_with_replacement(range(1,p),e):
     n=base[:]
     for i in ids:n[i]+=p
     n[0]=M-sum(n);tested+=1
     if uniform(n):good.append(n)
 return mo,tested,good


def main():
 assert all(bound(37,d,F(31,10))<2 for d in range(3,12))
 left=[];pc=fc=0
 for M in range(13,1372):
  N=V(M,s)
  if N%2==0 and not roots(M):pc+=1;continue
  for p in sorted(map(int,sp.factorint(N)),reverse=True):
   if p<=M+1:continue
   z=zeros(M,p,M)
   if not z or (p-1)%gcd(*z):
    assert N%p==0 and prime(p)
    fc+=1;break
  else:left.append(M)
 assert (pc,fc,left)==(337,1013,[14,17,23,69,151,268,291,388,908])
 for M,p in [(151,109),(268,83),(291,157),(908,83)]:
  assert prime(p) and V(M,s)%p==0 and M%p!=0 and zeros(M,p,p-2)==[]
 assert quotient(14,17)==(289,1,[])
 assert quotient(17,17)==(17,2,[[1]*17])
 assert quotient(23,23)==(23,2,[[1]*23])
 assert quotient(69,29)==(841,465,[])
 assert V(17,s)==17*81*5 and V(23,s)==23*23*67
 assert len({pow(3,i,17) for i in range(16)})==16 and pow(3,5,17)==5
 assert len({pow(5,i,23) for i in range(22)})==22 and pow(5,16,23)==3
 x=sp.symbols('x')
 assert sp.gcd(sp.Poly(1+x+x**5,x,modulus=3),sp.Poly(x**16-1,x,modulus=3))==sp.Poly(x-1,x,modulus=3)
 assert sp.gcd(sp.Poly(1+x+x**16,x,modulus=67),sp.Poly(x**22-1,x,modulus=67))==sp.Poly(1,x,modulus=67)
 M=388;N=V(M,s)
 assert roots(M)==[0] and N%3 and N%5 and N&(N-1)
 assert all(bound(19,d,F(0))<2 for d in [4,8,11])
 print('s=5: cutoff 1372; parity',pc,'prime',fc,'nine residual sizes excluded')

if __name__=='__main__':main()
