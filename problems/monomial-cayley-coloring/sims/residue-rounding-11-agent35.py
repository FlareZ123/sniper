#!/usr/bin/env python3
"""Exact conditional spectra and embedding identity for mod 11."""
from fractions import Fraction as Q
from math import gcd,factorial
from pathlib import Path
import runpy
A0=runpy.run_path(str(Path(__file__).with_name("residue-rounding-agent35.py")))
g0=[1,6,1,8,1,6,1];z=A0['power'](37,g0,11)
u=A0['rem'](A0['mul'](z,z,11),g0,11)
u=A0['sub'](u,[(-5*t)%11 for t in z],11)
u=A0['sub'](u,[-1],11);assert u==[]
p=11;q=1331;N=q-1;g=[3,0,1];V=[];v=(1,0,0)
for i in range(N):
 V.append(v);last=v[-1];v=tuple(((v[i-1] if i else 0)-last*g[i])%p for i in range(3))
assert v==(1,0,0) and len(set(V))==N and (0,0,0) not in V
logs={v:i for i,v in enumerate(V)};tr=[3,-g[2]%p,(g[2]**2-2*g[1])%p];T=[sum(x*y for x,y in zip(v,tr))%p for v in V];S=range(0,N,5)
def arctan_bounds(x,n):
 a=sum(((-1)**k*x**(2*k+1)/Q(2*k+1) for k in range(n)),Q(0));b=a+(-1)**n*x**(2*n+1)/Q(2*n+1)
 return min(a,b),max(a,b)
l5,u5=arctan_bounds(Q(1,5),40);l239,u239=arctan_bounds(Q(1,239),20)
L=16*l5-4*u239;U=16*u5-4*l239
pi0=Q(314159265358979323846,10**20);pi1=Q(314159265358979323847,10**20)
assert pi0<L<U<pi1
C=[1000000,841254,415416,-142314,-654860,-959492]
for j,c in enumerate(C):
 lo=sum(((-1)**k*(2*pi1*j/11)**(2*k)/factorial(2*k) for k in range(12)),Q(0));hi=sum(((-1)**k*(2*pi0*j/11)**(2*k)/factorial(2*k) for k in range(13)),Q(0))
 assert Q(c-(j!=0),10**6)<=lo<=hi<=Q(c,10**6)
CU=C+C[:0:-1];CL=[c-(j!=0) for j,c in enumerate(CU)]
K={};mx=0;arg=None
for A in range(-1,5):
 X=[0 if A==-1 else T[(A+s)%N] for s in S]
 for B in range(-1,N):
  if A==B==-1:K[A,B]=(266000000,266000000);continue
  hist=[0]*p
  for x,s in zip(X,S):hist[(x+(0 if B==-1 else T[(B-s)%N]))%p]+=1
  assert hist[1:6]==hist[:5:-1]
  lo=sum(x*y for x,y in zip(hist,CL));hi=sum(x*y for x,y in zip(hist,CU));K[A,B]=lo,hi
  t=max(abs(lo),abs(hi))
  if t>mx:mx=t;arg=A,B
print('nondegenerate exact max abs numerator',mx,'/',266000000,'arg',arg)
assert mx==59642916 and 3*mx<266000000
def mul(a,b):
 u,v=a;x,y=b;return ((u*x-v*y)%p,(u*y+v*x-5*v*y)%p)
W=[(1,0)]
for j in range(12):W.append(mul(W[-1],(0,1)))
assert W[-1]==(1,0) and len(set(W[:12]))==12
delta=tuple((a-b)%p for a,b in zip(W[1],W[11]));R=[]
for j in range(6):
 r=mul(delta,tuple((a-b)%p for a,b in zip(W[j],W[(-j)%12])));assert r[1]==0;R.append(r[0])
assert R==[0,10,5,9,5,10]
def ev(A,B):
 if A==-1:return K[A,B]
 a=A%5;d=A-a
 return K[a,-1 if B==-1 else (B+d)%N]
mx2=0;arg2=None
for A in range(-1,5):
 for B in range(-1,N):
  if A==B==-1:continue
  lo=hi=266000000
  for r in R[1:]:
   t=logs[(r,0,0)];a,b=ev(-1 if A==-1 else (A+t)%N,-1 if B==-1 else (B+t)%N);lo+=a;hi+=b
  t=max(abs(lo),abs(hi))
  if t>mx2:mx2=t;arg2=A,B
print('degenerate exact max abs numerator',mx2,'/',6*266000000,'arg',arg2)
assert mx2==451590388 and 3*mx2<6*266000000
assert 37%12==1 and 444==37*12 and 354312==37*9576 and 9576==12*798
assert 9576//2%12==0 and gcd(1596,1330)==266 and gcd(1596,1332)==12
