from math import comb,lcm
from itertools import product

def vp(x,p):
 if not x:return 10**9
 v=0
 while x%p==0:x//=p;v+=1
 return v

def add(a,b,q):
 c=[0]*max(len(a),len(b))
 for i,x in enumerate(a):c[i]=(c[i]+x)%q
 for i,x in enumerate(b):c[i]=(c[i]+x)%q
 return trim(c)
def trim(a):
 while a and not a[-1]:a.pop()
 return a

def mul(a,b,q):
 if not a or not b:return []
 c=[0]*(len(a)+len(b)-1)
 for i,x in enumerate(a):
  if x:
   for j,y in enumerate(b):c[i+j]=(c[i+j]+x*y)%q
 return trim(c)

def divmodpoly(a,b,q):
 a=a[:];c=[0]*max(0,len(a)-len(b)+1);iv=pow(b[-1],-1,q)
 while len(a)>=len(b):
  d=len(a)-len(b);x=a[-1]*iv%q;c[d]=x
  for i,y in enumerate(b):a[d+i]=(a[d+i]-x*y)%q
  trim(a)
 return trim(c),a

def powpoly(t,b,q):
 x=[0,1];v=[1]
 while t:
  if t&1:v=divmodpoly(mul(v,x,q),b,q)[1]
  t//=2
  if t:x=divmodpoly(mul(x,x,q),b,q)[1]
 return v

def rational(l,k,p,a,strict=False):
 q=p**a;v=vp(l,p);assert v>=1
 K=k+(a-1)//v
 coeffs=[comb(k+m,k)*pow(l,m,q)%q for m in range(K-k+1)]
 if strict:coeffs[0]=0
 while coeffs and coeffs[-1]==0:coeffs.pop()
 if not coeffs:return [1],[],[],K
 K=k+len(coeffs)-1
 U=[1];W=[1];us=[];ws=[]
 for j in range(1,K+1):
  if j%p:U=mul(U,[1,-j%q],q)
  else:
   inv=[pow(j,m,q) for m in range(a)]
   W=mul(W,inv,q)[:a]
  us.append(U);ws.append(W)
 U=us[-1] if K else [1];N=[]
 for m,c in enumerate(coeffs):
  if not c:continue
  j=k+m;u,w=(us[j-1],ws[j-1]) if j else ([1],[1]);v=divmodpoly(U,u,q)[0];f=mul(w,v,q)
  N=add(N,[0]*j+[x*c%q for x in f],q)
 P,R=divmodpoly(N,U,q)
 return U,P,R,K

def period(l,k,p,a,strict=False):
 U,P,R,K=rational(l,k,p,a,strict);q=p**a
 if not R:return 1,len(P)
 def isperiod(t):return not divmodpoly(mul(R,add(powpoly(t,U,q),[-1%q],q),q),U,q)[1]
 m=(K+p-1)//p;d=0
 while p**d<m:d+=1
 t=(p-1)*p**(a-1+d)
 assert isperiod(t),(l,k,p,a,strict,K,U,R,t)
 for r in range(2,p):
  if all(r%d for d in range(2,int(r**.5)+1)):
   while t%r==0 and isperiod(t//r):t//=r
 while t%p==0 and isperiod(t//p):t//=p
 return t,len(P)

def classical(k,p,a):
 if k<=p:
  q=p**a;v=1
  for i in range(1,k+1):
   if i%p:
    t=(p-1)*p**(a-1)
    for r in range(2,p+1):
     if all(r%d for d in range(2,int(r**.5)+1)):
      while t%r==0 and pow(i,t//r,q)==1:t//=r
    v=lcm(v,t)
  return v
 if p==2 and k<=4:return 2**max(1,a-1)
 d=0
 while p**(d+1)<k:d+=1
 return (p-1)*p**(a+d-1)

def order(r,p,a):
 if a<=0:return 1
 q=p**a;t=(p-1)*p**(a-1)
 for h in range(2,p+1):
  if all(h%d for d in range(2,int(h**.5)+1)):
   while t%h==0 and pow(r,t//h,q)==1:t//=h
 return t

def predicted(l,k,p,a,strict=False):
 if not l:return 1 if strict else classical(k,p,a)
 v=vp(l,p);assert v>=1
 j0=k+strict
 if p!=2:
  if j0<p:
   t=1
   for r in range(1,p):t=lcm(t,order(r,p,a-v*(max(j0,r)-k)))
   return t
  A=a-(v+vp(j0,p) if strict else 0)
  return classical(j0,p,A) if A>0 else 1
 if k<=2:
  A=a-(3-k)*v
  if A<=0:return 1
  if k<=1 and v==1:return 2**max(1,a-(5-k))
  return 2**max(1,A-1)
 if k==3:
  if not strict:return 2**max(1,a-1)
  if v==1:return 2**(a-2) if a>3 else 1
  if v==2:return 2**(a-4) if a>4 else 1
  if v==3:return 2**max(1,a-7) if a>5 else 1
  A=a-v-2
  return 2**max(1,A-1) if A>0 else 1
 if k==4 and not strict:
  return 2**(a if v==1 else max(1,a-(2 if v==2 else 1)))
 if strict:
  A=a-v-vp(j0,p)
  if A<=0:return 1
  return classical(j0+(v==1 and j0%2==0),p,A)
 return classical(k,p,a)

if __name__=='__main__':
 import random
 random.seed(51205)
 tests=[]
 for p in (2,3,5,7,11,13):
  for k,a,v,u in product(range(0,13),range(1,10),range(1,4),(1,3)):
   if u%p:tests.append((p,k,a,v,u))
 for _ in range(700):
  p=random.choice((2,3,5,7,11,13));k=random.choice((p**random.randint(1,3)+random.randint(-4,4),random.randrange(0,45)))
  if not 0<=k<=100:continue
  a=random.randrange(1,13);v=random.randrange(1,5);u=random.choice([u for u in range(1,20) if u%p]);tests.append((p,k,a,v,u))
 for i,(p,k,a,v,u) in enumerate(tests):
  l=p**v*u
  for strict in (False,True):
   h,pre=period(l,k,p,a,strict);want=predicted(l,k,p,a,strict)
   assert h==want,(p,k,a,v,u,strict,h,want,pre)
 print('PASS',2*len(tests),'exact rational-denominator period tests',flush=True)
