#!/usr/bin/env python3
"""Exact replay of fixed-lower-rank pair and fixed-offset group identities."""
from functools import lru_cache
from itertools import permutations
from math import prod
from random import Random
@lru_cache(None)
def G(n,k,q):
 if not 0<=k<=n:return 0
 if k in (0,n):return 1
 return G(n-1,k-1,q)+q**k*G(n-1,k,q)
def T(l,k,q):return q**(k*(k-1)//2)*G(l,k,q) if 0<=k<=l else 0
def I(k,q):return k if q==1 else (q**k-1)//(q-1)
def add(a,b,sgn=1):
 out=dict(a)
 for k,v in b.items():out[k]=out.get(k,0)+sgn*v
 return {k:v for k,v in out.items() if v}
def mul(a,b):
 out={}
 for (x,y),v in a.items():
  for (u,w),z in b.items():
   k=(x+u,y+w);out[k]=out.get(k,0)+v*z
 return {k:v for k,v in out.items() if v}
@lru_cache(None)
def tail(n,l,q):
 f={(0,0):1}
 for j in range(l,n):f=mul(f,{(0,0):1,(1,0):I(j,q)})
 return f
@lru_cache(None)
def F(n,p,k,q):
 if not (0<=p<=n and 0<=k<=n):return {}
 out={}
 for l in range(max(p,k),n+1):
  w=G(n,l,q)*q**(n*l+l*(l-1)//2)*T(l,p,q)*T(l,k,q)
  out=add(out,mul({(0,l):w},tail(n,l,q)))
 return out
def intersection(n,p,k,q):
 out={}
 for i in range(min(p,k)+1):
  h=p+k-i
  if h>n:continue
  w=G(n,p,q)*G(p,i,q)*G(n-p,k-i,q)*q**(p*(p-1)//2+k*(k-1)//2+(p-i)*(k-i)+n*h+h*(h-1)//2)
  f={(0,h):w}
  for j in range(h,n):f=mul(f,{(0,0):1,(0,1):q**(n+j)})
  out=add(out,f)
 return out
def pair(n,m,U,V,q,lengths=None):
 a,b=U;c,d=V;out={};mass=0
 if lengths is None:lengths=((l,k) for l in range(n+1) for k in range(m+1))
 for l,k in lengths:
  u1=T(l,a-n,q)*T(k,b-m,q);u2=T(l,b-n,q)*T(k,a-m,q)
  v1=T(l,c-n,q)*T(k,d-m,q);v2=T(l,d-n,q)*T(k,c-m,q)
  if not (u1+u2)*(v1+v2):continue
  w=G(n,l,q)*G(m,k,q)*q**(n*l+l*(l-1)//2+m*k+k*(k-1)//2)
  f=mul({(0,l+k):w},mul(tail(n,l,q),tail(m,k,q)))
  out=add(out,{j:z*(u1-u2)*(v1-v2) for j,z in f.items()})
  mass+=sum(f.values())*(u1+u2)*(v1+v2)
 return out,mass
def factor(n,m,U,V,q):
 a,b=U;c,d=V
 return q**(n*(n-1)//2+m*(m-1)//2)*prod(I(j,q) for j in range(n+1,a+1))*prod(I(j,q) for j in range(m+1,b+1))*prod(I(j,q) for j in range(1,c+1))*prod(I(j,q) for j in range(1,d+1))
def digits(z,bits):
 base=1<<bits;mask=base-1
 while z:
  d=z&mask
  if d>=base//2:d-=base
  assert d>=0,'negative coefficient'
  z=(z-d)>>bits
def packed(n,m,U,V,lengths=None,minimal=False):
 _,mass=pair(n,m,U,V,2,lengths);bound=mass*factor(n,m,U,V,2)
 if not bound:return False
 bits=bound.bit_length()+2;q=(1<<bits)+1
 out,_=pair(n,m,U,V,q,lengths);s=factor(n,m,U,V,q)
 for (x,y),v in out.items():
  if not minimal or x==0:digits(v*s,bits)
 return bool(out)
def fixed_p(n,p,v,q):
 out={};N=n-p
 for j in range(N+1):
  k=v-n-j
  if not 0<=k<=p:continue
  w=G(n,p,q)*q**(n*p+p*(p-1))*G(N,j,q)*q**((n+2*p)*j+j*(j-1))*T(p,k,q)
  f={(0,p+j):w}
  for h in range(p+j,n):f=mul(f,{(0,0):1,(0,1):q**(n+h)})
  out=add(out,f)
 return out
def minor(ns,p,vs,q):
 out={};mass=0
 for perm in permutations(vs):
  f={(0,0):1}
  for n,v in zip(ns,perm):f=mul(f,{j:z for j,z in F(n,p,v-n,q).items() if j[0]==0})
  inv=sum(perm[i]>perm[j] for i in range(len(perm)) for j in range(i+1,len(perm)))
  out=add(out,f,(-1)**inv);mass+=sum(f.values())
 return out,mass
def main():
 rng=Random(35031203);counts=[0]*6
 for q in (1,2,3):
  for n in range(9):
   for p in range(n+1):
    for k in range(n+1):
     assert {j:z for j,z in F(n,p,k,q).items() if j[0]==0}==intersection(n,p,k,q)
     assert {j:z for j,z in F(n,p,k,q).items() if j[0]==0}==fixed_p(n,p,n+k,q)
     counts[0]+=1
 for _ in range(200):
  n=rng.randrange(1,6);m=n+rng.randrange(1,4);a=m-n
  p=rng.randrange(min(a,n+1));b=rng.randrange(m+1)
  U=(n+p,m+b);V=tuple(sorted(rng.sample(range(n,2*m+1),2)))
  if V[1]<m:continue
  if packed(n,m,U,V,minimal=(p>b)):counts[1 if p>b else 2]+=1
 for _ in range(90):
  a=rng.randrange(1,3);S=rng.randrange(1,3);h=rng.randrange(1,3);t=rng.randrange(0,2)
  L=S+a+h;n=L+t;m=n+a;x=S+a;y=S+h
  p=rng.randrange(a);b=rng.randrange(p,S+1) if p<=S else -1
  if b<0:continue
  c,e=sorted(rng.sample(range(S+1),2));U=(n+p,m+b);V=(m+c,m+e)
  if packed(n,m,U,V,((L,S),(x,y))):counts[3]+=1
 for order in (2,3,4):
  for _ in range(35):
   p=rng.randrange(0,3);ns=tuple(sorted(rng.sample(range(max(1,p),9),order)))
   if any(y-x<=p for x,y in zip(ns,ns[1:])):continue
   vs=tuple(sorted(rng.sample(range(ns[0],2*ns[-1]+1),order)))
   _,mass=minor(ns,p,vs,1)
   if not mass:continue
   bits=mass.bit_length()+2;out,_=minor(ns,p,vs,1<<bits)
   for z in out.values():digits(z,bits)
   if out:counts[4]+=1
 n,m=29,37;U=(36,37);V=(37,38);out,_=pair(n,m,U,V,1)
 assert all(v>=0 for v in out.values()) and out[(0,15)]>0
 counts[5]=1
 print('PASS intersection + fixed-offset identities, minimal pairs p>b / full pairs p<=b, complete nested pairs, fixed-offset minors, former obstruction:',counts)
if __name__=='__main__':main()
