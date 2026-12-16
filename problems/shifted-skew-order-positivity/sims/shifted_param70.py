"""Exact all-top-row positivity certificate for bounded second part.
See shifted-integral-agent70.md for the analytic formula and scope.
"""
from functools import lru_cache
from math import comb
import sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def inner(tail,prev):
 yield ()
 if len(tail)<=1:return
 for x in range(1,min(prev-1,tail[0])+1):
  for v in inner(tail[1:],x):yield (x,)+v

def ell(lam,mu):
 r=len(lam);s=len(mu);e=[0]*r
 for j in range(r-2,-1,-1):
  val=0 if j<s else (-1)**j
  for i in range(j+2,r):
   if j<s:
    x=lam[i]-mu[j];D=C(x+i-j-1,i-j-1) if x>=0 else 0
   else:D=C(lam[i]+i-j-2,lam[i]-1)
   val-=e[i]*D
  e[j+1]=val
 return e

@lru_cache(None)
def denominators(B):
 out=[]
 for j in range(B):
  p=[1]
  for k in range(B):
   if k==j:continue
   a=B+k+2;p=[a*p[0]]+[p[i-1]+a*p[i] for i in range(1,len(p))]+[p[-1]]
  out.append(p)
 return out

@lru_cache(None)
def basis(B,s,i,b):
 J=[(-1)**(s+j)*C(s+j,j)*C(b+i-1,b-1-j) for j in range(B)]+[0]
 K=[2*(j+s+1)*J[j]-(j+1)*J[j+1] for j in range(B)]
 den=denominators(B)
 return tuple(sum(K[j]*den[j][k] for j in range(B)) for k in range(B))

def numerator(tail,mu):
 B=tail[0];lam=(B+1,)+tail;s=len(mu);e=ell(lam,mu);p=[0]*B
 for i in range(1,len(lam)):
  if e[i]:
   q=basis(B,s,i,lam[i]);p=[x+e[i]*y for x,y in zip(p,q)]
 return p

def main(Bmax):
 tot=0
 for B in range(1,Bmax+1):
  cnt=0;maxdeg=0
  for mask in range(1<<(B-1)):
   tail=(B,)+tuple(i for i in range(B-1,0,-1) if mask>>(i-1)&1)
   for mu in inner(tail,B+1):
    p=numerator(tail,mu)
    assert min(p)>=0 and p[0]>0,(tail,mu,p)
    cnt+=1;maxdeg=max(maxdeg,max(j for j,v in enumerate(p) if v))
  tot+=cnt;print('B',B,'lower patterns',cnt,'max numerator degree',maxdeg,flush=True)
 print('PASS',tot,'patterns; all top parts unbounded',flush=True)
if __name__=='__main__':main(int(sys.argv[1]) if len(sys.argv)>1 else 12)
