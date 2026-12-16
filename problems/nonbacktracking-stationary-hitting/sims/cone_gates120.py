#!/usr/bin/env python3
"""Exact scalar gates; prime factoring is only a witness search, with exact primality checks."""
from fractions import Fraction as F
from collections import Counter
from functools import lru_cache
from math import isqrt, gcd
from pathlib import Path
import sys
from sympy import factorint
# Nonnegative radial vectors. Values chosen numerically, all proofs use integer sums only.
TRIALS=[
 [100000,57735], [100000,74536,33333], [100000,81650,50000,20412],
 [100000,85385,59359,33333,13013], [100000,87620,65159,41828,22395,8520],
 [100000,89078,69022,47686,29206,15180,5681],
 [100000,90088,71739,51899,34262,20350,10369,3837],
 [100000,90822,73730,55033,38108,24400,14186,7127,2616],
 [100000,91373,75236,57432,41099,27614,17298,9902,4922,1796],
 [100000,91799,76407,59312,43469,30200,19851,12234,6921,3413,1239],
 [10000000,9114399,7462753,5651057,4003915,2661414,1652471,946514,487355,213581,69459,9620],
 [10000000,9159578,7585888,5846209,4245345,2917998,1896647,1158516,656107,335616,146946,48243,7107],
 [10000000,9205681,7712361,6048739,4499601,3193601,2165890,1400649,858472,492888,259471,120147,44589,9981],
 [10000000,9252786,7842418,6259141,4767527,3489552,2462168,1675660,1098073,689925,412412,231438,119092,53700,19141,3886],
]
def sums(a):
 c=[1]+[3*2**(j-1) for j in range(1,len(a))]
 N=sum(i*j*j for i,j in zip(c,a));S=sum(i*j for i,j in zip(c,a));E=3*N-2*sum(c[j]*a[j-1]*a[j] for j in range(1,len(a)))
 return N,S,E
T=[sums(a) for a in TRIALS]
assert T[10]==(2359416571524685,1201558327,585138707440395)
N,S,E=T[10]; assert 27*N>100*E and 7511*(27*N-100*E)>27*S*S
@lru_cache(None)
def ub(X):return min(F(E*X,3*(N*X-S*S)) for N,S,E in T if N*X>S*S)
@lru_cache(None)
def isprime(p):
 if p<2:return False
 if p%2==0:return p==2
 return all(p%i for i in range(3,isqrt(p)+1,2))
@lru_cache(200000)
def factors(n):return tuple(map(int,factorint(n)))
def val(f,p):
 if f==0:return float('inf')
 a,b=f.numerator,f.denominator; v=0
 while a%p==0:a//=p;v+=1
 while b%p==0:b//=p;v-=1
 return v

def scalars(X,b,a,Y,g,v0):
 assert X%2==0 and X>4 and 0<b<=X and 0<a<=Y and v0>0 and g==Y-1-v0 and g>0 and X*a==b*Y and (X-4)*v0==(a+1)*(b+1)
 u=X-4;t=F(1,X+Y);h=F(X,X+Y);w=F(1,u+a+1);v=F(1,v0+b+1);eta=1/(h/w+(1-h)/v)
 Gi=1/(1-t-w);Go=1/(1-t-v);ci=1/(1-2*w);co=1/(1-2*v);c=1/(1-w-v)
 L=Gi+X*ci+a*c;Lam=L-3*ci;D=(1-t-w)*(w+t-2*t*eta/(1+eta));U=(1-2*t)*t/(1+eta)+(w-t)**2;W=(1-2*t)*t/(1+eta)+(v-t)**2;Cc=(1-2*t)*t/(1+eta)+(w-t)*(v-t)
 Q=(1-t-w)*(h+(1-h)*w/(1-t));A=Q-X*U;ds=1/L-A;s0=D-U-A-3*ci/L**2
 K=c*c/((Go+b*c+2*v0*co)*L**2)
 H=F(a,1)+max(0,2*a-Y)-F(2*a*b,X)
 Bc=s0-(1-F(2,X))*ds-K*H
 go=Go+b*c+v0*co;gi=Lam-ci
 return locals()

def gate(X,b,a,Y,g,v0):
 s=scalars(X,b,a,Y,g,v0)
 ds,s0,Bc,K=s['ds'],s['s0'],s['Bc'],s['K']
 if ds<=0:return ('strict-margin-input-failure',0)
 if s0<=0 or 3*Bc<s0:return ('trace-or-row',0)
 if X*s0<(X-1)*ds+K*a*(X-b):return ('trace',0)
 upper=ub(X)
 if ds>upper*s0 and ds>2*upper*Bc:return ('cover',0)
 ci,c,L,Lam=s['ci'],s['c'],s['L'],s['Lam'];D,U,Q,W,Cc=s['D'],s['U'],s['Q'],s['W'],s['Cc'];Go,co,go,gi=s['Go'],s['co'],s['go'],s['gi'];A=s['A']
 zmax=s0+ci/L**2;C0=Lam*(D-U)-ci*(D-U-A)-1;eps=L*ds
 if Y*3<X and abs(C0)>6*ci*zmax:return ('rank',0)
 ro=(Go+b*c)*Cc-b*c*U
 if ro>3*c*zmax and (4*b-3*X)*C0+(b-3)*eps>6*b*ci*zmax:return ('cross-deficit',0)
 def sign_gate(theta,kappa):
  x=(1-theta/X)*ds+max(F(0),K*a*(1-theta*F(b,X)),K*(Y-a)*(1-theta*F(X-b,X)))
  return x>(1-kappa)*s0
 if sign_gate(F(39,10),F(23,40)):return ('signed-star',0)
 if X>10 and all(sign_gate(t,k) for k,t in [(F(2,3),F(27,5)),(F(2,3),F(36,5)),(F(28,41),F(9)),(F(280,397),F(3721,397))]):return ('signed-local',0)
 ps=set(factors(Go.denominator))|set(factors(c.denominator))|set(factors(co.denominator))|set(factors(co.numerator))
 for p in sorted(ps):
  assert isprime(p)
  z,r=val(go,p),val(co,p)
  if z>=r:continue
  gam,al,la=val(c,p),val(ci,p),val(Lam,p);m=min(val(D,p),val(U,p),val(Q,p));ex=2*gam-z;C=max(al+(p==2),la)
  if val(gi,p)<min(al,ex) and val(D,p)<-val(gi,p):return ('diagonal-pole',p)
  if ex>C:
   j=m+al-C
   if val(W,p)<-2*z+min(r,2*gam+j):return ('W-pole',p)
   if X>10 and val(L*U/ci-Q,p)<ex+j-al:return ('far-pole',p)
  if X>6 and min(la,ex)>al and val(W,p)<-2*z+min(r,2*gam+m) and sign_gate(F(50,9),F(8,9)):return ('twin',p)
 return ('survive',0)

if __name__=='__main__':
 cnt=Counter();seen=set();res=[]
 for path in sys.argv[1:]:
  ct=Counter()
  for line in open(path):
   x=tuple(map(int,line.split())); assert len(x)==7 and x[1:] not in seen;seen.add(x[1:]);s,p=gate(*x[1:]);ct[s]+=1;cnt[s]+=1
   print(*x,s,p)
   if s in ('survive','strict-margin-input-failure'):res.append(x)
  print(Path(path).name,dict(ct),file=sys.stderr)
 print('total',dict(cnt),'residual',res,file=sys.stderr)
