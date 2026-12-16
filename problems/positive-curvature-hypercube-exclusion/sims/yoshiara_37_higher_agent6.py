#!/usr/bin/env python3
"""All-e (3,7) higher cube certificate via exact projective/Frobenius orbits.
Python standard library; companion yoshiara_cycle_spectrum_agent6.py.
Run all, or pass --orbits to omit already replayed DDF tables.
"""
from yoshiara_cycle_spectrum_agent6 import Ring,poly,check_ddf,irreducible_mod,gf_mul
from itertools import combinations
from math import lcm
from collections import Counter
import sys,time

class Field:
 def __init__(self,r,cs):
  self.R=R=Ring(r);self.r=r;self.d=d=len(cs)-1;self.e=r*d;self.p=R.sparse([(a,i) for i,a in enumerate(cs)]);self.one=R.one;self.zero=R.zero;self.Z=R.X;self.mask=(1<<d)-1;self.M=[R.scalar(self.p,i) for i in range(R.Q)]
 def add(self,a,b):return tuple(x^y for x,y in zip(a,b))
 def mod(self,a):
  a=list(a);d=self.d;M=self.M
  while 1:
   top=max(map(int.bit_length,a))-1
   if top<d:return tuple(a)
   c=sum(((x>>top)&1)<<i for i,x in enumerate(a));s=top-d
   a=[x^(y<<s) for x,y in zip(a,M[c])]
 def mul(self,a,b):return self.mod(self.R.product(a,b))
 def sq(self,a):return self.mod(self.R.square(a))
 def pow(self,a,n):
  z=self.one
  while n:
   if n&1:z=self.mul(z,a)
   n>>=1;a=self.sq(a)
  return z
 def divrem(self,a,b):
  R=self.R;d=R.deg(b);bl=R.lead(b);inv=R.pow(bl,R.Q-2)
  M=[R.scalar(b,R.mul(i,inv)) for i in range(R.Q)];q=[0]*self.r;a=list(a)
  while 1:
   top=max(map(int.bit_length,a))-1
   if top<d:return tuple(q),tuple(a)
   c=sum(((x>>top)&1)<<i for i,x in enumerate(a));s=top-d
   a=[x^(y<<s) for x,y in zip(a,M[c])]
   cc=R.mul(c,inv)
   for i in range(self.r):
    if cc>>i&1:q[i]^=1<<s
 def inv(self,a):
  assert any(a);R=self.R;r0,r1=self.p,a;s0,s1=self.zero,self.one
  while any(r1):
   q,r=self.divrem(r0,r1);r0,r1=r1,r;s0,s1=s1,self.add(s0,R.product(q,s1))
  assert R.deg(r0)==0
  z=self.mod(R.scalar(s0,R.pow(R.lead(r0),R.Q-2)))
  assert self.mul(a,z)==self.one
  return z
 def div(self,a,b):return self.mul(a,self.inv(b))
 def const(self,a):return tuple((a>>i)&1 for i in range(self.r))
 def pack(self,a):return sum(x<<(i*self.d)for i,x in enumerate(a))
 def unpack(self,a):return tuple((a>>(i*self.d))&self.mask for i in range(self.r))
 def mapmul(self,a):
  # GF(2)-linear multiplication, fixed a. Pack bit planes into one integer.
  # Columns are a times the coefficient-basis vectors alpha^i Z^j.
  R=self.R;d=self.d;cols=[0]*self.e;v=a
  for j in range(d):
   for i in range(self.r):cols[i*d+j]=self.pack(R.scalar(v,1<<i))
   v=self.mod(tuple(x<<1 for x in v))
  tables=[]
  for i in range(0,self.e,8):
   cs=cols[i:i+8];tab=[0]
   for c in cs:tab += [x^c for x in tab]
   tables.append(tab)
  def fn(v):
   z=0
   for tab in tables:z^=tab[v&255];v>>=8
   return z
  return fn
 def orbit(self,t,c):
  A=self.add;M=self.mul;D=self.div;one=self.one
  seen={};todo=[(t,c)]
  while todo:
   t,c=todo.pop()
   if t in seen:assert seen[t]==c;continue
   seen[t]=c;R=A(c,one);cinv=self.inv(c);cr=D(c,R)
   todo += [(A(t,one),R),(self.inv(t),cinv),(D(t,A(t,one)),cr),
            (D(M(R,t),A(c,t)),R),(M(t,cinv),cinv),(D(A(t,c),R),cr)]
  assert len(seen)==24, len(seen)
  full={}
  for t,c in seen.items():
   x,y=t,c
   while x not in full:
    full[x]=y;x=self.sq(x);y=self.sq(y)
   assert full[x]==y
  return full
 def verify_field(self,m,h,a):
  R=self.R;d=self.d;p=self.p;primes=[];n=d
  for ell in range(2,d+1):
   if n%ell==0:
    primes.append(ell)
    while n%ell==0:n//=ell
  v=R.X
  for j in range(1,d+1):
   for _ in range(self.r):v=self.sq(v)
   if j in [d//ell for ell in primes]:assert R.deg(R.gcd(p,R.add(v,R.X)))==0
  assert v==R.X and not any(self.mod(poly(R,m,h,a)))
 def verify_witness(self,m,h,t,c):
  e=self.e;N=(1<<e)-1;k=((1<<h)-1)*pow((1<<m)-1,-1,N)%N;ki=pow(k,-1,N)
  f=lambda x:self.pow(x,k);g=lambda x:self.add(self.one,self.pow(self.add(self.one,f(x)),ki))
  assert g(g(t))==t and g(t)!=t
  x=f(t);y=f(self.add(t,self.one));cc=self.div(self.mul(x,self.add(self.one,y)),self.add(x,y));assert cc==c
 def check_compat(self,full):
  R=self.R;A=self.add;M=self.mul;D=self.div;one=self.one
  K={self.pack(self.const(a)) for a in range(2,R.Q)}
  O={self.pack(t):self.pack(c) for t,c in full.items()};S=set(O)|K
  assert len(S)==len(O)+len(K)
  reps=[];seen=set()
  for t in O:
   if t in seen:continue
   reps.append(t);x=t
   orbit_len=0
   while x not in seen:seen.add(x);x=self.pack(self.sq(self.unpack(x)));orbit_len+=1
   assert x==t and orbit_len==self.e
  assert seen==set(O)
  counts=Counter();examples=[]
  for ti in reps:
   t=self.unpack(ti);c=self.unpack(O[ti]);iv=self.inv(t);iv1=self.inv(A(t,one));f=self.mapmul(iv);f1=self.mapmul(iv1);onei=self.pack(one)
   nb={u for u in S if u!=ti and f(u) in S and f1(u^onei) in S}
   rr=A(c,one);root=t
   for _ in range(self.e-1):root=self.sq(root)
   can={self.pack(v) for v in [A(t,one),self.sq(t),iv,D(t,A(t,one)),c,D(t,c),D(A(t,c),rr),D(M(rr,t),A(c,t)),root]}
   assert len(can)==9 and can<=nb
   counts[len(nb)]+=1
   if nb!=can:examples.append((ti,list(nb-can)))
  print('compat reps',len(reps),'degrees',dict(counts),'extra examples',examples[:2],flush=True)
  return examples

def run(r,a,d,cs,expected):
 start=time.time();F=Field(r,cs);R=F.R;t=F.pow(F.Z,7);c=F.const(R.pow(a,R.Q-2))
 F.verify_field(3,7,a);F.verify_witness(3,7,t,c);full=F.orbit(t,c)
 print('branch',r,d,'e',F.e,'orbit',len(full),'expected',expected,'elapsed',time.time()-start,flush=True)
 assert len(full)==expected
 assert not F.check_compat(full)
 print('elapsed',time.time()-start,flush=True)
 return F,full

def subfield_counts(r):
 q=1<<r;p=irreducible_mod(r)
 def pw(t,k):
  x=1
  while k:
   if k&1:x=gf_mul(x,t,r,p)
   k>>=1;t=gf_mul(t,t,r,p)
  return x
 C=[1|(t<<1)|(pw(t,9)<<(r+1)) for t in range(q)]
 def independent(ix):
  basis={}
  for i in ix:
   x=C[i]
   while x:
    j=x.bit_length()-1
    if j in basis:x^=basis[j]
    else:basis[j]=x;break
   if not x:return False
  return True
 return {d:sum(independent([0,1,*v]) for v in combinations(range(2,q),d-2))for d in range(3,min(q,2*r+1)+1)}

if __name__=='__main__':
 if '--orbits' not in sys.argv:
  b=[(1,3),(3,4),(7,36),(33,8),(54,12),(61,12)]
  check_ddf(2,3,7,[2],[b])
  c=[(1,3),(3,4),(7,36),(9,8),(10,2),(34,8),(99,4),(221,4)]
  d=[(1,3),(3,4),(7,36),(27,24),(33,8),(61,12)]
  check_ddf(4,3,7,[2,6,8,9],[c,d,c,c])
 run(4,2,10,[13,8,14,1,6,1,15,9,4,1,1],240)
 run(2,2,61,[2,1,1,2,0,0,1,0,1,1,0,3,2,0,3,3,1,3,0,3,1,0,2,0,3,2,1,3,0,1,1,2,0,0,1,0,0,2,3,2,0,3,3,1,1,2,1,0,0,0,1,1,1,3,2,2,3,3,1,3,0,1],1464)
 run(4,2,34,[15,5,5,15,1,15,11,3,14,12,7,11,11,1,2,2,15,4,3,10,4,2,15,0,9,11,8,1,14,13,4,0,6,0,1],3264)
 run(4,2,221,[9,1,0,5,1,5,15,14,1,1,8,11,15,10,6,12,11,8,12,3,12,15,13,15,0,1,5,13,13,6,10,5,13,11,8,5,2,13,4,5,8,4,5,9,15,8,10,3,12,10,1,6,9,1,10,0,2,6,1,0,4,14,10,11,12,10,15,0,1,4,12,3,0,7,5,5,14,7,11,14,12,3,6,3,15,12,15,4,10,2,8,5,9,10,14,15,15,3,7,2,12,1,11,8,14,9,8,0,7,7,1,1,8,11,0,6,2,11,3,0,10,13,2,5,8,7,5,8,15,7,11,15,14,12,11,10,14,10,15,14,4,15,15,15,11,2,8,7,1,14,6,0,8,13,7,13,1,3,5,4,2,5,3,11,2,0,12,1,10,15,4,15,8,3,6,12,4,2,5,5,10,8,0,3,9,7,14,10,0,14,13,7,1,4,0,12,1,0,3,9,8,7,6,7,4,9,1,15,9,2,6,2,4,0,11,13,4,12,5,11,7,1],10608)
 D=[40,122,136,884];allowed=[1,2,4,*D]
 for i,j in [*combinations(D,2),(122,4)]:
  assert all(lcm(j,k)%i or lcm(i,k)%j for k in allowed)
 assert subfield_counts(2)=={3:2,4:1}
 assert subfield_counts(4)=={3:14,4:91,5:364,6:995,7:1918,8:2492,9:1728}
 print('PASS: all four exceptional branches and all-e separation; subfield counts exact.')
