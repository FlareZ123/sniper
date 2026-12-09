#!/usr/bin/env python3
"""Exact certificate check; Python 3.8+, standard library only."""
import sys
from functools import lru_cache
from math import isqrt
from pathlib import Path
C,D,*_=map(int,Path(sys.argv[2]).read_text().split())
assert (C,D)==(86,-141)
W={}
for line in Path(sys.argv[2]).read_text().splitlines()[1:]:
 p,r,w=map(int,line.split());assert w and r not in W.setdefault(p,{})
 W[p][r]=w
assert sum(map(len,W.values()))==121

def f(x):return x**4+3*x*x+1
for p,ws in W.items():
 assert p>2 and all(p%d for d in range(2,isqrt(p)+1))
 if p==5:assert set(ws)<={1,4}
 elif p%20 in (1,9):
  assert all(0<=r<p and f(r)%p==0 and (4*r**3+6*r)%p for r in ws)
 else:assert set(ws)<={0,1}

def value(a,r,q):
 z=0
 for c in reversed(a):z=(z*r+c)%q
 return z

def uv(a):
 a0,a1,a2,a3=a
 c2=a2*a2-2*a1*a3;c3=-a3*a3
 return a0*a0-c2+3*c3,2*a0*a2-a1*a1-3*c2+8*c3

def sign(a):
 u,v=a;x=2*u+v
 if x>=0 and v>=0:return int(x>0 or v>0)
 if x<=0 and v<=0:return -int(x<0 or v<0)
 return (1 if x>0 else -1) if x*x>5*v*v else (1 if v>0 else -1)

def mul(a,b):
 x,y=a;z,t=b;return x*z+y*t,x*t+y*z+y*t

def power(a,n):
 assert n>=0
 b=(1,0)
 while n:
  if n&1:b=mul(a,b)
  n//=2
  if n:a=mul(a,a)
 return b

@lru_cache(None)
def phi_power(n):return power((0,1),n)

@lru_cache(None)
def quadratics(p):
 fs=[]
 for b in range(p):
  for c in range(p):
   if c:
    d=pow(c,-1,p);e=(-b)%p
    if (b*d+c*e)%p==0 and (c+d+b*e-3)%p==0:
     assert all((r*r+b*r+c)%p for r in range(p))
     fs.append((b,c))
 assert len(fs)==2
 return fs

def divisible(a,b,c,p):
 a0,a1,a2,a3=a
 return (a0-c*a2+b*c*a3)%p==0 and (a1-b*a2+(b*b-c)*a3)%p==0

def correction(a,n):
 out=0
 for p,ws in W.items():
  z=n;e=0
  while z%p==0:z//=p;e+=1
  if not e:continue
  if p==5:
   t=a;v=[0,0];rem=e
   while value(t,1,5)==0 and value(t,4,5)==0:
    b0,b1,b2,b3=t
    u=(-3*b0+2*b2,-3*b1+2*b3,-2*b0+3*b2,-2*b1+3*b3)
    assert all(x%5==0 for x in u)
    t=tuple(x//5 for x in u);v[0]+=1;v[1]+=1;rem-=2;assert rem>=0
   q=[value(t,r,5)==0 for r in (1,4)]
   assert sum(q)==int(rem>0)
   if rem:v[q.index(True)]+=rem
   out+=sum(ws.get(r,0)*w for r,w in zip((1,4),v))
  elif p%20 not in (1,9):
   t=a;v=0;rem=e
   while all(x%p==0 for x in t):t=tuple(x//p for x in t);v+=1;rem-=4
   assert rem>=0 and rem%2==0
   q=[divisible(t,b,c,p) for b,c in quadratics(p)]
   assert sum(q)==int(rem>0)
   out+=sum(ws.get(j,0)*(v+(rem//2 if z else 0)) for j,z in enumerate(q))
  else:
   for r0,w in ws.items():
    r=r0;q=p;v=0
    while value(a,r,q)==0:
     v+=1;assert v<=e and f(r)%q==0
     r+=(- (f(r)//q)*pow((4*r**3+6*r)%p,-1,p)%p)*q;q*=p
    out+=v*w
 return out

@lru_cache(None)
def data(a):
 u,v=uv(a);n=u*u-3*u*v+v*v;abs2=(u-v,-v)
 assert n>0 and sign(abs2)>0
 return n**(2*C),power(abs2,-D),correction(a,n)

count=0
for line in Path(sys.argv[1]).read_text().splitlines():
 z=tuple(map(int,line.split()));assert len(z)==8
 a,b=z[:4],z[4:];na,aa,wa=data(a);nb,ab,wb=data(b)
 lhs=(na*ab[0],na*ab[1]);rhs=(nb*aa[0],nb*aa[1]);m=wa-wb
 if m>=0:lhs=mul(lhs,phi_power(2*m))
 else:rhs=mul(rhs,phi_power(-2*m))
 assert sign((lhs[0]-rhs[0],lhs[1]-rhs[1]))>0,(a,b)
 count+=1
assert count==27550
print('PASS: all',count,'deletion pairs; distinct residues',data.cache_info().currsize)
