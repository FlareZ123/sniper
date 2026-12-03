#!/usr/bin/env python3
"""Check balanced mechanical defect arithmetic and automatic spread."""
from math import gcd
from random import Random
from defect_stripe_agent50 import theory, primal
R=Random(5012690);cnt=good=0
for _ in range(30000):
 r=R.randrange(3,120,2);k=R.randrange(1,r+1,2);s=R.randrange(r+2,300,2)
 if gcd(r,s)>1:continue
 K=2*R.randrange((r+s+r-1)//(2*r)+1, (r+s+r-1)//(2*r)+80)
 n=2*r*K+1
 t=s%(2*r);L,Rm=divmod(k*t,r)
 if L%2 or Rm<k:continue
 a=(r-1)//2
 eta=[((k*u+a)//r)%2 for u in range(-a,a+1)]
 res,f=theory(n,r,s,eta)
 Q=(s+k*t-L*r)//2;J=pow(t,-1,r);C=(n+k-2*Q*J)//r
 assert res is not None and res[1]==Q and res[2]==C%(2*Q),(n,r,s,k,L,Rm,res,Q,C)
 cnt+=1
 g=gcd(2*Q,C)
 if g==k+1 and gcd(r,g)==1:
  assert res[-1] and res[0]==1,(n,r,s,k,L,Rm,res)
  if good%10==0:assert primal(n,r,s,f)==1
  good+=1
print(cnt,'balanced arithmetic identities;',good,'spread certificates PASS')
