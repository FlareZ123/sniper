#!/usr/bin/env python3
from fractions import Fraction as F
from math import gcd, factorial, comb
from subprocess import Popen,PIPE
from collections import Counter
import sys

def mul(p,q):
 r=[0]*(len(p)+len(q)-1)
 for i,a in enumerate(p):
  for j,b in enumerate(q):r[i+j]+=a*b
 return tuple(r)
def powpoly(p,n):
 r=(1,)
 for _ in range(n):r=mul(r,p)
 return r
def sub(p,q):return tuple((p[i] if i<len(p) else 0)-(q[i] if i<len(q) else 0) for i in range(max(len(p),len(q))))
def clique(n):return tuple(factorial(n)//(factorial(n-2*j)*2**j*factorial(j)) for j in range(n//2+1))
def threshold(d):
 q=sub(mul(clique(d),clique(d-2)),powpoly(clique(d-1),2));assert q[0]==0
 q=q[1:];assert q[-1]<0 and all(x>0 for x in q[:-1]);return q

def certify(P,d,n):
 g=gcd(d+1,n);f=sub(powpoly(P,(d+1)//g),powpoly(clique(d+1),n//g));assert all(x==0 for x in f[:3]);f=f[3:]
 if all(x>=0 for x in f):return 'coeff'
 if d%2==1:
  q=threshold(d);h=len(q)-1;r=list(map(F,f));t=[F(0)]*max(0,len(r)-h)
  for j in range(len(r)-1,h-1,-1):
   if r[j]<0:
    a=r[j]/q[-1];t[j-h]=a;r[j]=0
    for i,b in enumerate(q[:-1]):r[j-h+i]-=a*b
  if all(a>=0 for a in r+t):
   p=mul(q,t) if t else (0,)
   assert all((r[i] if i<len(r) else 0)+(p[i] if i<len(p) else 0)==f[i] for i in range(len(f)))
   return 'q'
  return ('FAIL_Q',P,f,r)
 # Try decomposition into positive shifts and bounded intervals, if needed.
 # First check all z>=1 by shift and z<=1 by replacing negative z^j with z^(j-1).
 while f and f[-1]==0:f=f[:-1]
 if not f:return 'coeff'
 deg=len(f)-1
 shift=[sum(f[j]*comb(j,i) for j in range(i,deg+1)) for i in range(deg+1)]
 r=list(f)
 for j in range(deg,0,-1):
  if r[j]<0:r[j-1]+=r[j];r[j]=0
 if all(x>=0 for x in shift) and all(x>=0 for x in r):return 'split'
 return ('FAIL_EVEN',P,f)

def check(n,d,exe):
 p=Popen([exe,str(n),str(d)],stdout=PIPE,text=True)
 nn,dd,ng,np=map(int,p.stdout.readline().split());assert (nn,dd)==(n,d)
 A=[];total=distinct=0;prev=None
 for l in p.stdout:
  *P,m=map(int,l.split());P=tuple(P)
  assert (prev is None or prev<P) and m>0 and P[0]==1 and P[1]==n*d//2
  prev=P;total+=m;distinct+=1
  if any(all(a<=b for a,b in zip(Q,P)) for Q in A):continue
  A.append(P)
 assert p.wait()==0 and (total,distinct)==(ng,np)
 res=[certify(P,d,n) for P in A];fail=[r for r in res if isinstance(r,tuple)]
 print(n,d,ng,np,len(A),dict(Counter(r if isinstance(r,str) else r[0] for r in res)),flush=True)
 if fail:print(' FAIL',repr(fail),flush=True)
 return fail

if __name__=='__main__':
 exe=sys.argv[1];failed=[]
 for n in range(4,14):
  for d in range(3,n):
   if n*d%2 or d==n-1 or (d==5 and n%2==0):continue
   failed.extend(check(n,d,exe))
 print('COMPLETE',len(failed),flush=True)
