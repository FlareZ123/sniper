"""Exact core relation/gcd and quartic norm-one diagnostics; no proof by testing."""
import itertools,math
from functools import reduce

def trim(a):
 while a and not a[-1]: a.pop()
 return a

def gcd(a,b,p):
 a=trim(a[:]);b=trim(b[:]);
 while b:
  k=pow(b[-1],-1,p)
  while len(a)>=len(b):
   c=a[-1]*k%p;t=len(a)-len(b)
   if c:
    for i,x in enumerate(b): a[t+i]=(a[t+i]-c*x)%p
   trim(a)
  a,b=b,a
 return [x*pow(a[-1],-1,p)%p for x in a] if a else []

def active(bs,ss):
 n=math.prod(bs);d=1;out=[]
 for b,s in zip(bs,ss):
  out.extend(range(s*d,n,b*d));d*=b
 return sorted(out)

def dim(bs,ss,d,p):
 n=math.prod(bs);m=n//d
 a=[p-1]+[0]*(m-1)+[1]
 v={}
 for e in active(bs,ss):
  r=e%d
  if r: v.setdefault(r,[0]*m)[e//d]=1
 for f in v.values():
  a=gcd(a,f,p)
  if len(a)==1:break
 return d*(len(a)-1)

def divs(n):return [d for d in range(2,n+1) if n%d==0]

def steps(bs):return itertools.product([s for s in range(1,bs[0]) if math.gcd(s,bs[0])==1],*[(1,b-1) for b in bs[1:]])

def closed(bs,d,p):
 n=math.prod(bs);ds=[1];
 for b in bs:ds.append(ds[-1]*b)
 aa=[0]+[n//a%p for a in ds[1:]]
 tail=[sum(aa[j+1:])%p for j in range(len(ds))]
 def rec(j,d,target):
  if j==0:return int(target is None or target==tail[0])
  a=ds[j-1];b=bs[j-1]
  if a%d==0:
   if target is None:k=b-1
   else:
    l=(target-tail[j])*pow(aa[j],-1,p)%p
    k=int(l!=1 and pow(l,b,p)==1)
   return rec(j-1,d,target)+a//d*k
  g=math.gcd(d,a);c=d//g
  if c!=2:return 0
  tau=(tail[j]-aa[j])%p
  if target is not None and target!=tau:return 0
  return rec(j-1,g,tau)
 return d*rec(len(bs),d,None)

def relation_core(bs,d,p):
 ds=[1]
 for b in bs:ds.append(ds[-1]*b)
 gs=[math.gcd(d,x) for x in ds]
 R={(a,c) for a in range(p) for c in range(p)};k=0
 for i in reversed(range(len(bs))):
  b=bs[i];e=gs[i+1]//gs[i];m=b//e
  if e>1:
   R={(m*c%p,c) for c in range(p)} if e==2 and (1,1) in R else {(0,0)}
   k=m*k
  elif len(R)==p*p:
   k=b*k+b-1
  elif len(R)==1:
   k=b*k
  else:
   a,c=next(v for v in R if v!=(0,0))
   if a==0:k=b*k;continue
   u=-c*pow(a,-1,p)%p
   power,S,T=1,0,0
   for _ in range(b):T=(T+S)%p;S=(S+power)%p;power=power*u%p
   k=b*k+int(power==1 and S==0)
   R={((S*x+T*C)%p,C) for x in range(p) for C in range(p) if ((power-1)*x+S*C)%p==0}
 return d*(k+int((1,0) in R))
from collections import Counter
from itertools import product
import math
from sympy import Poly, symbols, factorint

class Field:
 def __init__(self,p,n):
  self.p=p;self.n=n;self.N=p**n;self.order=self.N-1
  X=symbols('X')
  for z in range(1,self.N):
   if z%p==0:continue
   a=self.digits(z)
   if Poly(X**n+sum(c*X**i for i,c in enumerate(a)),X,modulus=p).is_irreducible:
    self.f=a;break
  factors=list(factorint(self.order));g=next(z for z in range(1,self.N) if all(self.rawpow(z,self.order//l)!=1 for l in factors))
  self.exp=[1];self.log=[-1]*self.N
  for i in range(1,self.order):self.exp.append(self.rawmul(self.exp[-1],g))
  assert len(set(self.exp))==self.order
  for i,x in enumerate(self.exp):self.log[x]=i
  self.g=g
 def digits(self,x):
  a=[]
  for _ in range(self.n):a.append(x%self.p);x//=self.p
  return a
 def enc(self,a):
  r=0
  for x in reversed(a):r=r*self.p+x%self.p
  return r
 def add(self,x,y):
  if self.p==2:return x^y
  return self.enc([a+b for a,b in zip(self.digits(x),self.digits(y))])
 def neg(self,x):return self.enc([-a for a in self.digits(x)])
 def sub(self,x,y):return self.add(x,self.neg(y))
 def rawmul(self,x,y):
  p,n=self.p,self.n;a=self.digits(x);b=self.digits(y);c=[0]*(2*n-1)
  for i,v in enumerate(a):
   for j,w in enumerate(b):c[i+j]=(c[i+j]+v*w)%p
  for i in range(2*n-2,n-1,-1):
   for j,v in enumerate(self.f):c[i-n+j]=(c[i-n+j]-c[i]*v)%p
  return self.enc(c[:n])
 def rawpow(self,x,e):
  z=1
  while e:
   if e&1:z=self.rawmul(z,x)
   x=self.rawmul(x,x);e//=2
  return z
 def mul(self,x,y):return self.exp[(self.log[x]+self.log[y])%self.order] if x and y else 0
 def pow(self,x,e):return self.exp[(self.log[x]*e)%self.order] if x else int(e==0)
 def trace(self,x,q,b):
  z=0
  for _ in range(b):z=self.add(z,x);x=self.pow(x,q)
  return z

def quartic(p,f):
 Q=p**f;K=Field(p,4*f);E=[x for x in range(K.N) if K.pow(x,Q)==x];assert len(E)==Q
 tr=[K.trace(x,Q,4) for x in range(K.N)];roots=[x for x in range(1,K.N) if tr[x]==0 and tr[K.pow(x,-1)]==0]
 for s in (1,3):
  sig=lambda x:K.pow(x,Q**s)
  pre={K.sub(sig(x),x):x for x in range(K.N)};obs={}
  for x in roots:
   u=K.mul(sig(x),K.pow(x,-1));y=pre[K.pow(sig(x),-1)];v=K.mul(x,y);c=K.neg(tr[v]);assert K.sub(sig(v),K.mul(u,v))==1
   if u in obs:assert obs[u]==c
   obs[u]=c
  hist=Counter(obs.values());pred={}
  for c in E:
   if p==2:j=1 if c==0 else 2*K.trace(K.pow(c,-1),2,f)
   else:
    z=K.add(c,2%p);z=K.add(K.mul(z,z),4%p);chi=0 if not z else (1 if K.pow(z,(Q-1)//2)==1 else -1)
    j=1-chi+int(c==(-2)%p)
   if j:pred[c]=j
  assert hist==pred,(Q,s,hist,pred)
  assert sum(hist.values())==Q+(1 if p==2 else 2)
 print('quartic Q',Q,'both orientations PASS, J',sum(hist.values()))

def literal_core(p,f,bs,ss):
 q=p**f;n=math.prod(bs);K=Field(p,f*n);a=active(bs,ss)
 h=[0]*K.N
 for x in range(K.N):
  z=0
  for e in a:z=K.add(z,K.pow(x,q**e))
  h[x]=z
 for d in divs(n):
  gen=K.pow(K.g,K.order//(q**d-1));basis=[K.pow(gen,j) for j in range(1,d)]
  count=sum(all(h[K.mul(c,x)]==K.mul(c,h[x]) for c in basis) for x in range(K.N))
  assert count==q**dim(bs,ss,d,p),(p,f,bs,ss,d,count)
 print('literal core',q,bs,ss,'all divisors PASS')



def poly_gcd_field(a,b,K):
 a=trim(a[:]);b=trim(b[:])
 while b:
  z=K.pow(b[-1],-1)
  while len(a)>=len(b):
   c=K.mul(a[-1],z);t=len(a)-len(b)
   if c:
    for i,x in enumerate(b):a[t+i]=K.sub(a[t+i],K.mul(c,x))
   trim(a)
  a,b=b,a
 return a

def cubic_scalar_weights(p,f):
 q=p**f;K=Field(p,f);assert q%3==1
 zeta=K.pow(K.g,(q-1)//3)
 for t in range(1,6):
  n=3**t;H=[0]*n
  for e in active((3,)*t,(1,)*t):H[e]=1
  w=sum(3**(t-k) for k in range(1,t+1) if pow(3,k,p) in (1,p-1))
  for z in (zeta,K.pow(zeta,2)):
   u=K.mul(K.sub(z,1),K.pow(3%p,-1));B=H[:];B[0]=K.sub(B[0],u)
   G=poly_gcd_field([(-1)%p]+[0]*(n-1)+[1],B,K)
   assert len(G)-1==w+int(u==((n-1)//2)%p),(p,f,t,u,len(G)-1,w)
 print('cubic special scalar weights q',q,'t=1..5 PASS')

if __name__=='__main__':
 cnt=0;good=0
 for t in range(1,5):
  for bs in product(range(3,8),repeat=t):
   n=math.prod(bs)
   if n>300:continue
   for p in (2,3,5,7,11,13):
    for d in divs(n):
     z=relation_core(bs,d,p)
     if n%p:
      assert z==closed(bs,d,p);good+=1
     for s in steps(bs):
      assert z==dim(bs,s,d,p),(bs,p,d,s,z,dim(bs,s,d,p));cnt+=1
 print('all-characteristic relation recurrence vs polynomial gcd PASS',cnt,'orientation instances;',good,'semisimple recurrence instances')
 for p,f in ((2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2)):
  quartic(p,f)
 for p,f,bs,ss in ((2,1,(3,3),(1,1)),(2,1,(3,4),(2,3)),(3,1,(3,3),(2,1)),(2,2,(3,),(2,)),(2,1,(4,3),(1,2))):
  literal_core(p,f,bs,ss)
 for p,f in ((2,2),(5,2),(7,1),(11,2),(13,1),(19,1),(31,1)):
  cubic_scalar_weights(p,f)
