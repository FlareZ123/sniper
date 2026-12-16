#!/usr/bin/env python3
"""Exact diagnostics for primitive dyadic deficit identities.
Independent literal indexed central DP versus the rational residue formula.
No external dependencies. This is diagnostic evidence, not the proof.
"""
from fractions import Fraction as F
from math import comb
from random import Random

def C(n,k): return comb(n,k) if 0<=k<=n else 0

def bm(a,b):
    return [sum((-1)**i*C(a,i)*C(b,j-i) for i in range(a+1)) for j in range(a+b+1)]

def check_half():
    count=0
    for a in range(1,32,2):
      for b in range(1,32,2):
        k=(a+b)//2; p=bm(a,b); s=sum(p[:k+1]); assert s
        for l in range((a-1)//2+1):
          z=sum(p[j]*C(k-j+l,2*l) for j in range(k+1)); v=F(1)
          for i in range(1,l+1):v*=F(-(k-i+1),2*(a-2*i))
          assert F(z,s)==v
          if l: assert sum(p[j]*C(k-j+l-1,2*l-1) for j in range(k+1))==0
          count+=1
        for d in range(1,a,2):assert sum(p[j]*(k-j)**d for j in range(k+1))==0
        assert F(sum((-1)**j*p[j] for j in range(k+1)),s)==F((-1)**(k-1)*a,b)
    return count

class Field:
  def __init__(self,h):self.h=h;self.zero=(F(0),)*h;self.one=self.scalar(1)
  def scalar(self,x):return (F(x),)+(F(0),)*(self.h-1)
  def zeta(self,t):
    h=self.h;t%=2*h;a=[F(0)]*h;a[t%h]=1 if t<h else -1;return tuple(a)
  def add(self,a,b):return tuple(x+y for x,y in zip(a,b))
  def scale(self,a,s):return tuple(s*x for x in a)
  def mul(self,a,b):
    h=self.h;r=[F(0)]*h
    for i,x in enumerate(a):
      if x:
        for j,y in enumerate(b):
          if y:r[(i+j)%h]+=x*y*(1 if i+j<h else -1)
    return tuple(r)
  def inv_one_minus(self,t):
    h=self.h;o=2*h//__import__('math').gcd(t,2*h);r=self.zero
    for j in range(o):r=self.add(r,self.scale(self.zeta(t*j),F(o-1-j,o)))
    assert self.mul(r,self.add(self.one,self.scale(self.zeta(t),-1)))==self.one
    return r
  def cot(self,t):return self.mul(self.add(self.one,self.zeta(t)),self.inv_one_minus(t))
  def literal(self,n,r):
    # Integer indexed DP in Z[zeta], with literal cyclic shifts.
    h=self.h;p=[[0]*h for _ in range(r+1)];p[0][0]=1;s=0
    for t,c in enumerate(n):
      for _ in range(c):
        s+=1
        for j in range(min(s,r),0,-1):
          for u,v in enumerate(p[j-1]):
            v0=(u+t)%(2*h);p[j][v0%h]+=v if v0<h else -v
    return tuple(map(F,p[r]))

def pmul(a,b,d):
    p=[0]*d
    for i,x in enumerate(a):
      for j,y in enumerate(b[:d-i]):p[i+j]+=x*y
    return p

def ppow(a,e,d):
    p=[1]+[0]*(d-1)
    while e:
      if e&1:p=pmul(p,a,d)
      a=pmul(a,a,d);e//=2
    return p

def single(h,a,b,d,extras):
    # Deficient phase is 0; extras list excludes 0.
    k=(a+b)//2;r=h*k+h-1;field=Field(h)
    n=[a if t%2==0 else b for t in range(2*h)];n[0]-=d
    A=field.one;ec=[field.one]+[field.zero]*(d-1)
    for t in extras:
      n[t]+=1;A=field.mul(A,field.add(field.one,field.scale(field.zeta(t),-1)))
      c=field.cot(t)
      for i in range(d-1,0,-1):ec[i]=field.add(ec[i],field.mul(c,ec[i-1]))
    p=bm(a,b);s=sum(p[:k+1]);assert s
    # S/S0 computed by its exact central-binomial expansion.
    ratio=[1]+[2]*(d-1);y=ppow(ratio,h,d)
    yin=ppow([(-1)**i*v for i,v in enumerate(ratio)],h,d)
    z=[x+y for x,y in zip(y,yin)];z[0]-=2
    T=[F(1)]+[F(0)]*(d-1);v=F(1)
    for l in range(1,(d-1)//2+1):
      v*=F(-(k-l+1),2*(a-2*l));T=[x+v*y for x,y in zip(T,ppow(z,l,d))]
    K=pmul(T,[C(h+i//2-1,i//2) if i%2==0 else 0 for i in range(d)],d)
    assert all(x.denominator%2 for x in K)
    for i,x in enumerate(K):assert x.numerator%2==(i%(2*h)==0)
    w=field.zero
    for i,c in enumerate(K):w=field.add(w,field.scale(ec[d-1-i],c))
    pred=field.scale(field.mul(A,w),F((-1)**r*s,2**(d-1)))
    assert pred==field.literal(n,r),(h,a,b,d,extras,pred,field.literal(n,r))
    if pred==field.zero:
      e=extras.count(h)
      assert C(e,d-1)%2==0 and (d==1 or C(e,d-2)%2==0)
    return pred==field.zero

def diagnostics():
    rng=Random(101);count=zero=two=0
    for h in (2,4,8,16):
      for _ in range(120):
        a=rng.randrange(1,10,2);b=rng.randrange(1,8,2);d=rng.randrange(1,a+1)
        even=[rng.randrange(2,2*h,2) for _ in range(h-1+d)]
        odd=[rng.randrange(1,2*h,2) for _ in range(h-1)]
        zero+=single(h,a,b,d,even+odd);count+=1
      # Two distinct simple deficits, any parity, with exact budget.
      for _ in range(120):
        a=rng.randrange(1,10,2);b=rng.randrange(1,8,2);k=(a+b)//2;r=h*k+h-1
        s=rng.randrange(1,2*h);n=[a if t%2==0 else b for t in range(2*h)];n[0]-=1;n[s]-=1
        ok=True
        for p in (0,1):
          pool=[i for i in range(p,2*h,2) if i not in (0,s)];num=h-1+(p==0)+(s%2==p)
          if not pool:ok=False;break
          for j in range(num):n[rng.choice(pool)]+=1
        if ok:assert Field(h).literal(n,r)!=Field(h).zero;two+=1
    print('PASS half-sum ratios:',check_half())
    print('PASS concentrated residue identities:',count,'zero cases:',zero)
    print('PASS two distinct simple deficit diagnostics:',two)
if __name__=='__main__':diagnostics()
