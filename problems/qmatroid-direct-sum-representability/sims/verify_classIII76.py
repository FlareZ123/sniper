#!/usr/bin/env python3
# Literal verifier for the ternary class-III/class-IV witness.
from itertools import product
q=3; Q=q**3; K=Q**3

def dg(a,b,n): return [(a//b**i)%b for i in range(n)]
def enc(xs,b): return sum(x*b**i for i,x in enumerate(xs))
def add(a,b): return enc([(x+y)%3 for x,y in zip(dg(a,3,9),dg(b,3,9))],3)
def neg(a):return enc([(-x)%3 for x in dg(a,3,9)],3)
def eadd(a,b):return enc([(x+y)%3 for x,y in zip(dg(a,3,3),dg(b,3,3))],3)
def emul(a,b):
 c=[0]*5
 for i,x in enumerate(dg(a,3,3)):
  for j,y in enumerate(dg(b,3,3)):c[i+j]=(c[i+j]+x*y)%3
 for i in (4,3):
  c[i-3]=(c[i-3]+c[i])%3;c[i-1]=(c[i-1]+2*c[i])%3
 return enc(c[:3],3)
def mul(a,b):
 c=[0]*5
 for i,x in enumerate(dg(a,Q,3)):
  for j,y in enumerate(dg(b,Q,3)):c[i+j]=eadd(c[i+j],emul(x,y))
 for i in (4,3):
  c[i-3]=eadd(c[i-3],c[i]);c[i-1]=eadd(c[i-1],emul(6,c[i]))
 return enc(c[:3],Q)
def power(a,n):
 z=1
 while n:
  if n&1:z=mul(z,a)
  a=mul(a,a);n>>=1
 return z

def trace(x):return add(x,add(power(x,3),power(x,9)))
def proj(a):
 assert a
 c=next(x for x in dg(a,3,9) if x)
 return a if c==1 else neg(a)
def span(bs):
 vs=[]
 for cs in product(range(3),repeat=len(bs)):
  v=0
  for c,b in zip(cs,bs):v=add(v,mul(c,b))
  vs.append(v)
 assert len(set(vs))==3**len(bs)
 return set(vs)
# Check both cubics irreducible by complete root tests.
for x in range(3):assert x**3%3!=(1+2*x*x)%3
for x in range(Q):assert emul(emul(x,x),x)!=eadd(1,emul(6,emul(x,x)))
H={x for x in range(Q) if trace(x)==0};assert len(H)==9
h1=min(H-{0});h2=min(H-span([h1]));assert span([h1,h2])==H
th,k,u,v=1611,1,1005,6972
A=[h1,h2,u,v];B=[add(power(x,3),mul(th,x)) for x in (1,3,9)]+[add(mul(th,th),k)]
AA,BB=span(A)-{0},span(B)-{0};PA,PB={proj(a) for a in AA},{proj(b) for b in BB};assert len(PA)==len(PB)==40
products={proj(mul(a,b)) for a in PA for b in PB};assert len(products)==1600
# Class-III: unique E-line weight 2, E-span three; class-IV: all weight 1.
# Group by x^(Q-1), whose fibers are E-multiplicative cosets.
def weights(S):
 D={}
 for a in S:
  c=power(a,Q-1);D[c]=D.get(c,0)+1
 return sorted(D.values())
assert weights(AA)==[2]*36+[8]
assert weights(BB)==[2]*40
u1,u2=dg(u,Q,3)[1:];v1,v2=dg(v,Q,3)[1:]
assert emul(u1,v2)!=emul(u2,v1)
print('PASS: ternary A basis',A,'B basis',B,'all 1600 projective products distinct; A unique weight-2 E-line, E-span 3; B E-scattered')
