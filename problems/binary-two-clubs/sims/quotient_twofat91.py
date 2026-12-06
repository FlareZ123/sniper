#!/usr/bin/env python3
"""Exact quotient-ring check: no irreducibility or ambient field enumeration."""
import itertools
def polybits(es):return sum(1<<i for i in es)
def divmod2(a,b):
 assert b
 q=0
 while a and a.bit_length()>=b.bit_length():
  k=a.bit_length()-b.bit_length();q^=1<<k;a^=b<<k
 return q,a
def mul2(a,b):
 c=0
 while b:
  if b&1:c^=a
  b>>=1;a<<=1
 return c
class GF:
 def __init__(self,mod):self.mod=mod
 def mul(self,a,b):return divmod2(mul2(a,b),self.mod)[1]
 def pow(self,a,n):
  b=1
  while n:
   if n&1:b=self.mul(a,b)
   a=self.mul(a,a);n>>=1
  return b
 def inv(self,a):
  u,v=self.mod,a;z,w=0,1
  while v:
   q,r=divmod2(u,v);u,v=v,r;z,w=w,z^mul2(q,w)
  assert u==1,('not unit',a,u)
  ans=divmod2(z,self.mod)[1];assert self.mul(a,ans)==1
  return ans
 def div(self,a,b):return self.mul(a,self.inv(b))
 def poly(self,a,es):
  v=0
  for e in es:v^=self.pow(a,e)
  return v
class Quad:
 def __init__(self,K,r,s):self.K=K;self.r=r;self.s=s
 def add(self,a,b):return (a[0]^b[0],a[1]^b[1])
 def mul(self,a,b):
  K=self.K;x=K.mul(a[1],b[1]);return (K.mul(a[0],b[0])^K.mul(self.s,x),K.mul(a[0],b[1])^K.mul(a[1],b[0])^K.mul(self.r,x))
 def pow(self,a,n):
  b=(1,0)
  while n:
   if n&1:b=self.mul(a,b)
   a=self.mul(a,a);n>>=1
  return b
 def scale(self,a,k):return self.mul(a,(k,0))
 def det(self,d,e,inds):
  z=(0,0)
  for p in itertools.permutations(inds):
   t=(1,0)
   for i,j in zip(inds,p):
    if i==j:t=(0,0);break
    t=self.mul(t,self.pow(d[j-i] if i<j else e[i-j],2**min(i,j)))
   z=self.add(z,t)
  return z
def hlist(K,l,s,r,N):
 z=r^K.mul(l,s);c=l^s;h=[1,0,0,1]
 for k in range(4,N+1):
  v=z if k==4 else 0
  for j,x in [(2,l),(3,1),(4,z),(5,c)]:
   if j<=k:v^=K.mul(x,h[k-j])
  h.append(v)
 return h
K=GF(polybits([30,27,24,21,18,12,9,6,0]));s=2;d0=K.poly(s,[26,23,17,8,5,2]);l=K.poly(s,[28,25,19,10]);r=d0^K.pow(s,2);h=hlist(K,l,s,r,31)
G=h[9];H=h[11];T=h[13];F=K.div(H^K.mul(r,T),s);M=h[17];N=h[19];R=h[25];J=K.div(N^K.mul(F,R),G)
A=Quad(K,r,s);a=(0,1);b=(r,1);v=A.scale(A.add((T,0),A.scale(a,F)),K.inv(r));w=A.add(v,(F,0));x=A.scale(A.add((R,0),A.scale(v,J)),K.inv(F));y=A.add(x,(J,0))
D=[(0,0),(1,0),a,v,x];E=[(0,0),(1,0),b,w,y]
assert J==0 and A.det(D,E,range(5))==(0,0)
print('nonzero: r,G,F,J',r,G,F,J,'det',A.det(D,E,range(5)),'h31',h[31],'inverse',K.inv(h[31]))
K=GF(polybits([15,6,0]));l=2;s=0;r=K.inv(l);h=hlist(K,l,s,r,31);w=K.poly(l,[3,0]);x=K.div(h[25],w);y=K.mul(K.pow(l,5),h[21]);A=Quad(K,0,0);D=[(0,0),(1,0),(r,0),(0,0),(x,0)];E=[(0,0),(1,0),(0,0),(w,0),(y,0)];det=A.det(D,E,range(5))
assert x==y and det==(0,0)
print('zero: w,x,y',w,x,y,'det',det,'h31',h[31],'inverse',K.inv(h[31]))
