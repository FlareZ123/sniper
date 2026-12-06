"""Exact arithmetic and direct rank checks for U_{2,4}(q) + U_{1,2}(q).
Small degree-seven witnesses used in the theorem, plus degree-six examples.
No external packages. Little-endian base-q coefficient codes.
"""
from itertools import product
from functools import lru_cache

class Field:
 def __init__(self,q):self.q=q
 def add(self,a,b):return a^b if self.q==4 else (a+b)%self.q
 def neg(self,a):return a if self.q==4 else -a%self.q
 def mul(self,a,b):
  if self.q!=4:return a*b%self.q
  x=0
  while b:
   if b&1:x^=a
   b//=2;a<<=1
   if a&4:a^=7
  return x
 def sub(self,a,b):return self.add(a,self.neg(b))
 def pw(self,a,n):
  r=1
  while n:
   if n&1:r=self.mul(r,a)
   a=self.mul(a,a);n//=2
  return r
 def inv(self,a):assert a;return self.pw(a,self.q-2)
 def sum(self,xs):
  r=0
  for x in xs:r=self.add(r,x)
  return r
 def poly_mul(self,a,b):
  r=[0]*(len(a)+len(b)-1)
  for i,x in enumerate(a):
   for j,y in enumerate(b):r[i+j]=self.add(r[i+j],self.mul(x,y))
  return r
 def reduce(self,a,f):
  a=a.copy();n=len(f)-1
  for i in range(len(a)-1,n-1,-1):
   t=a[i]
   for j in range(n):a[i-n+j]=self.sub(a[i-n+j],self.mul(t,f[j]))
  return (a+[0]*n)[:n]
 def pmul(self,a,b,f):return self.reduce(self.poly_mul(a,b),f)
 def ppow(self,a,n,f):
  r=[1]
  while n:
   if n&1:r=self.pmul(r,a,f)
   a=self.pmul(a,a,f);n//=2
  return (r+[0]*(len(f)-1))[:len(f)-1]
 def eval(self,a,x):
  r=0
  for t in a[::-1]:r=self.add(self.mul(r,x),t)
  return r
 def irreducible_prime(self,f):
  n=len(f)-1
  assert n in (2,3,5,7,11)
  return all(self.eval(f,x)!=0 for x in range(self.q)) and self.ppow([0,1],self.q**n,f)==[0,1]+[0]*(n-2)
 def condition(self,f,k,l):
  b=self.sub(self.add(k,k),f[6]);c=self.poly_mul([b,1],f)
  ell=[1,self.neg(k),self.sub(self.pw(k,2),l),self.sub(self.add(self.mul(k,l),self.mul(k,l)),self.pw(k,3))]
  ell8=self.sub(self.sub(self.pw(k,5),self.add(self.mul(self.pw(k,3),l),self.mul(self.pw(k,3),l))),self.mul(k,self.pw(l,2)))
  return self.add(self.sum(self.mul(x,y) for x,y in zip(ell,c[3:7])),ell8)

class Extension:
 def __init__(self,F,f):self.F=F;self.f=f;self.q=F.q;self.m=len(f)-1;self.Q=self.q**self.m
 def vec(self,x):return [(x//self.q**i)%self.q for i in range(self.m)]
 def code(self,v):return sum(x*self.q**i for i,x in enumerate(v))
 @lru_cache(None)
 def add(self,x,y):return self.code([self.F.add(a,b) for a,b in zip(self.vec(x),self.vec(y))])
 @lru_cache(None)
 def neg(self,x):return self.code([self.F.neg(a) for a in self.vec(x)])
 def sub(self,x,y):return self.add(x,self.neg(y))
 @lru_cache(None)
 def mul(self,x,y):return self.code(self.F.pmul(self.vec(x),self.vec(y),self.f))
 def pw(self,x,n):
  r=1
  while n:
   if n&1:r=self.mul(r,x)
   x=self.mul(x,x);n//=2
  return r
 def sum(self,xs):
  r=0
  for x in xs:r=self.add(r,x)
  return r
 def rank(self,xs):
  E=[]
  for x in xs:
   for p,w in E:x=self.sub(x,self.mul(self.vec(x)[p],w))
   if x:
    p=max(i for i,v in enumerate(self.vec(x)) if v)
    x=self.mul(self.F.inv(self.vec(x)[p]),x)
    E.append((p,x));E.sort(reverse=True)
  return len(E)
 def det(self,x,y):return self.sub(self.mul(x[0],y[1]),self.mul(x[1],y[0]))
 def verify(self,G,r):
  # For every projective F-vector x, det(Gx,G) has rank exactly three,
  # and its F-span and its r multiple have direct sum of dimension six.
  n=0
  for x in product(range(self.q),repeat=4):
   if next((a for a in x if a),0)!=1:continue
   v=tuple(self.sum(self.mul(a,g[j]) for a,g in zip(x,G)) for j in range(2))
   assert v!=(0,0)
   D=[self.det(v,g) for g in G]
   assert self.rank(D)==3
   assert self.rank(D+[self.mul(r,d) for d in D])==6,(self.q,self.m,x,G,r)
   n+=1
  return n

def prime_factors(n):
 ans=[];p=2
 while p*p<=n:
  if n%p==0:
   ans.append(p)
   while n%p==0:n//=p
  p+=1
 if n>1:ans.append(n)
 return ans

def find_primitive(F,m):
 N=F.q**m-1;pr=prime_factors(N)
 for c in product(range(F.q),repeat=m):
  if c[0]==0:continue
  f=list(c)+[1];x=[0,1]
  if F.ppow(x,N,f)==[1]+[0]*(m-1) and all(F.ppow(x,N//p,f)!=[1]+[0]*(m-1) for p in pr):return f
 raise RuntimeError('no primitive polynomial')

if __name__=='__main__':
 for q,k,l,f,a,T,N in [(2,1,1,[1,0,0,0,0,0,1,1],1,1,1),(3,0,1,[1,0,0,0,0,1,2,1],1,0,1),(4,1,2,[1,0,0,0,0,0,1,1],2,1,2)]:
  F=Field(q);assert F.irreducible_prime(f);assert F.condition(f,k,l)
  assert F.irreducible_prime([N,F.neg(T),1])
  K=Extension(F,f);x=q;x2=K.mul(x,x)
  G=[(1,0),(0,1),(K.mul(a,x),x2),(K.neg(K.mul(N,x2)),K.add(K.mul(a,x),K.mul(T,x2)))];r=K.sum([K.pw(x,4),K.mul(k,K.pw(x,3)),K.mul(l,x2)])
  H=[1,x,x2,r,K.mul(x,r),K.mul(x2,r),K.mul(r,r)]
  assert K.rank(H)==7
  print('odd',q,'f',f,'kappa',k,'lambda',l,'condition',F.condition(f,k,l),'G',G,'r',r,'projective rank checks',K.verify(G,r))
  f=find_primitive(F,6);K=Extension(F,f);x=q;omega=K.pw(x,(q**6-1)//(q**2-1));bar=K.pw(omega,q);assert omega>=q and K.pw(omega,q*q)==omega
  G=[(1,K.mul(omega,x)),(omega,K.mul(K.mul(omega,bar),x)),(x,1),(K.mul(omega,x),bar)]
  print('even',q,'f',f,'omega',omega,'G',G,'projective rank checks',K.verify(G,omega))
