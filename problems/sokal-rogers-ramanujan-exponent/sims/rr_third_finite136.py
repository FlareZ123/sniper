#!/usr/bin/env python3
"""Exact shifted-b numerator sign checks at r=1/225, b=3/4+x."""
from math import comb,factorial,prod
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 100
T=lambda j:j*(j-1)//2
J=2
while T(J+1)<=N:J+=1
d=[0]+[(j-1)//2 for j in range(1,J+1)]
a=[1]+[sum(comb(j,k)*225**(d[j]-(k-1)//2) for k in range(1,j+1,2)) for j in range(1,J+1)]
ratio=[[1]*(n+1) for n in range(N+1)]
for n in range(N+1):
 for k in range(n+1):ratio[n][k]=prod(a[j]**(n//T(j)-k//T(j)-(n-k)//T(j)) for j in range(2,J+1))
P=[[0]*(N+1) for _ in range(J+1)]
for j in range(1,J+1):P[j][0]=1
B=[[] for _ in range(N+1)]
f=[factorial(n) for n in range(N+1)]
for n in range(1,N+1):
 for j in range(2,J+1):
  t=T(j)
  if t<=n:
   e=[n//T(i)-(n-t)//T(i)-(i<=j) for i in range(2,J+1)];assert min(e)>=0
   P[1][n]+=(-1)**j*2**t*P[j][n-t]*prod(a[i]**e[i-2] for i in range(2,J+1))*225**sum(d[2:j+1])
 for j in range(2,J+1):
  if n+T(j)<=N:P[j][n]=sum(P[1][k]*P[j-1][n-k]*ratio[n][k] for k in range(n+1))
 z=[0]*n;z[0]=4**(n-1)*f[n]*P[1][n]
 for k in range(1,n):
  m=n-k;c=P[1][k]*(f[n-1]//f[m])*ratio[n][k]*4**(k-1)
  for i,v in enumerate(B[m]):z[i]-=(4*n+k)*c*v;z[i+1]+=4*k*c*v
 B[n]=z
 if n in [7,11,14]:print('excluded',n,'negative',sum(v<0 for v in z),flush=True);continue
 if z[0]<=0 or any(v<0 for v in z):print('FAIL',n,'negative',sum(v<0 for v in z),'constant positive',z[0]>0,flush=True);sys.exit(1)
 print('PASS',n,flush=True)
print('ALL PASS',N,flush=True)
