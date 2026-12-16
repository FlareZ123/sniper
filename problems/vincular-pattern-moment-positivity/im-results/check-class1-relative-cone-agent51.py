#!/usr/bin/env python3
from fractions import Fraction as F
from math import comb
from itertools import product
import random
# Exact rational Euler-product upper envelope, and finite c_h recursion.
t=F(343,500);L=30
W=F(1)
for j in range(1,L+1):W/=1-t**j
W/=1-t**(L+1)/(1-t)
U=W/(1-t);c=[F(0),F(1)]
for n in range(2,32):
 r=t**(n-2)*((n-1)*c[n-1]+U*sum(c[1:n-1]));c.append(min(F(n),1+r))
S=sum(c[1:]);C=F(3,2)
r32=t**30*(31*c[31]+U*sum(c[1:31]));r33=t**31*(32*C+U*S)
def R(n):return t**(n-2)*(C*(n-1)+U*(S+C*(n-33)))
def tau(n):return U*(C*t**(n-1)+(S+C*(n-32))*t**n)
assert r32<C-1 and r33<C-1
assert t*(C+U*C+32*C+U*S)<32*C+U*S
assert t*(C+t*(S+C))<C+t*S
assert tau(32)<1 and tau(34)<1
margin=(1-tau(32))*(1-tau(34))-t*(1+r33)**2
assert margin>F(1,100)
print('W upper',float(W),'c32 upper',float(1+r32),'r33 upper',float(r33),'tau32',float(tau(32)),'tau34',float(tau(34)),'margin',float(margin))
# Exact pairwise compensation obstruction, including both E terms.
a=[0]*8+[8]*17;b=[0]*8+[8,0,0,0,0,13,0,0,0,0,0,0,0,21,0,0,24]
assert len(a)==len(b)==25
for d in (a,b):assert all(0<=x<=i for i,x in enumerate(d)) and all(not (d[i] and d[i+1]) or d[i]>=d[i+1] for i in range(24))
E=lambda d,k:int(k==0)+sum(comb(x,k) for x in d)
D=[E(a,k)-E(b,k) for k in range(5)]
val=sum(D[k]*D[4-k] for k in range(5))+sum(comb(i+1+x,4)-comb(2*x,4)+comb(i+1+y,4)-comb(2*y,4) for i,(x,y) in enumerate(zip(a,b)))+E(a,4)+E(b,4)
print('pair coefficient including E:',val)
assert val==-34240
def C0(N,k):return comb(N,k) if N>=k>=0 else 0
rng=random.Random(501658);count=0
for _ in range(10000):
 D=rng.randrange(1,200);k=rng.randrange(D+1);B=rng.randrange(1,7);hs=[rng.randrange(1,12) for _ in range(B)];d=rng.randrange(D+10)
 if k<B:continue
 lhs=sum((-1)**sum(e)*C0(D-d-sum(h*z for h,z in zip(hs,e)),k) for e in product((0,1),repeat=B))
 rhs=C0(D-d-B,k-B)
 assert lhs>=rhs>=0
 assert lhs*comb(D,B)>=C0(D-d,k)*comb(k,B)
 count+=1
print('finite-difference model checks',count)
count=0
for n in range(2,8):
 for e in product(*(range(i) for i in range(1,n+1))):
  deficit=lambda z:sum((i-1 if z[i]>z[i-1] else z[i-1]) for i in range(1,len(z)))
  assert deficit(e[:-1]+(0,))<=deficit(e)
  count+=1
print('final-rank map checks',count)
