#!/usr/bin/env python3
"""Exact small-prime diagnostics for the cyclotomic description of LPP transfer."""
from math import gcd,isqrt
import sympy as S
from collections import Counter

def mul(a,b,p,m):
 c=[0]*m
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):
    if y:c[(i+j)%m]=(c[(i+j)%m]+x*y)%p
 return c

def ap(a,b,p):return [(x+y)%p for x,y in zip(a,b)]
def sp(a,k,p):return [k*x%p for x in a]
def invlin(a,b,p,m):
 d=(pow(a,m,p)-pow(-b,m,p))%p
 return [pow(-b,i,p)*pow(a,m-1-i,p)*pow(d,-1,p)%p for i in range(m)]
def power(a,k,p,m):
 b=[1]+[0]*(m-1)
 while k:
  if k&1:b=mul(a,b,p,m)
  k//=2
  if k:a=mul(a,a,p,m)
 return b

def diag(p):
 h=(p-1)//2;m=p-2;e=(-1)**h;Z=S.Symbol('Z')
 D=S.Poly(1-Z+2*e*Z**(h+1),Z,modulus=p)
 P,rem=S.div(D,S.Poly((1+Z)**2,Z,modulus=p));assert rem.is_zero
 # The determinant via the original diagonal + rank-one formula, using no cyclotomic parametrization.
 fac=[S.Poly(1+j*j*Z,Z,modulus=p) for j in range(2,h+1)]
 G=S.Poly(1,Z,modulus=p)
 for f in fac:G*=f
 R=G
 for j,f in zip(range(2,h+1),fac):R+=S.Poly(2*j*j*Z,Z,modulus=p)*G.exquo(f)
 assert R==P
 # Frobenius orbits on nontrivial inverse pairs.
 seen=set();sizes=[]
 for a in range(1,(m+1)//2):
  if a in seen:continue
  cur=a;n=0
  while cur not in seen:
   seen.add(cur);n+=1;cur=2*cur%m;cur=min(cur,m-cur)
  assert cur==a;sizes.append(n)
 assert len(seen)==h-1
 actual=Counter()
 for f,k in S.factor_list(P)[1]:assert k==1;actual[f.degree()]+=1
 assert actual==Counter(sizes)
 d=1
 while pow(2,d,m) not in (1,m-1):d+=1
 sign=1 if pow(2,d,m)==1 else -1
 Q=p**d;H=(Q-1)//(2*m) if sign==1 else (Q-1)//2
 assert H>0
 one=[1]+[0]*(m-1);t=[0,1]+[0]*(m-2)
 u=mul(ap(t,sp(one,-1,p),p),invlin(1,1,p,m),p,m)
 lam=sp(mul(u,u,p,m),-1,p)
 # lambda+4 inverse = (1+t)^2 / ((3t+1)(t+3)).
 den=mul(invlin(1,3,p,m),invlin(3,1,p,m),p,m)
 den=mul(den,mul(ap(one,t,p),ap(one,t,p),p,m),p,m)
 assert mul(ap(lam,sp(one,4,p),p),den,p,m)==one
 wt=mul(mul(lam,ap(lam,one,p),p,m),den,p,m)
 v=[1]+[0]*(h-2);w=wt
 for k in range(3*h+5):
  assert sum(v)%p==(-w[0])%p,(p,k)
  s=sum(v)%p;v=[-j*j*(x+2*s)%p for j,x in zip(range(2,h+1),v)]
  w=mul(w,lam,p,m)
 # common multiplier period in the group ring. lambda(1)=0, projector onto other roots.
 if p<=61:
  proj=ap(one,sp([1]*m,-pow(m,-1,p),p),p)
  assert power(lam,H,p,m)==sp(proj,sign*((-1)**H),p)
 print(p,'degrees',sorted(sizes),'split',d,sign,'bound digits',len(str(H)))
 return P,d,sign,H

def pmul(a,b,p,P):
 n=len(P)-1;c=[0]*(2*n-1)
 for i,x in enumerate(a):
  for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%p
 for i in range(2*n-2,n-1,-1):
  z=c[i]
  for j in range(n):c[i-n+j]=(c[i-n+j]-z*P[j])%p
 return c[:n]
def ppow(a,k,p,P):
 n=len(P)-1;b=[1]+[0]*(n-1)
 while k:
  if k&1:b=pmul(a,b,p,P)
  k//=2
  if k:a=pmul(a,a,p,P)
 return b

def prime_cycle(p):
 P,d,sg,H=diag(p);n=P.degree()
 assert d==n
 char=[int(x)%p for x in P.all_coeffs()];assert char[-1]==1
 x=[0,1]+[0]*(n-2);one=[1]+[0]*(n-1)
 Q=p**d;period=(Q-1)//(p-1);f=S.factorint(period)
 assert ppow(x,period,p,char)[1:]==[0]*(n-1)
 for l in f:assert any(ppow(x,period//l,p,char)[1:])
 print('minimal projective period',p,period,'factors',f)
 print('zero count per projective period',(p**(d-1)-1)//(p-1))

if __name__=='__main__':
 for p in list(S.primerange(7,150)):diag(p)
 for p in (7,13,31):prime_cycle(p)
