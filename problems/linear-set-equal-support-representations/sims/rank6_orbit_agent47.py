"""Exact orbit parameter tests. Finite fields q=2,3,4,5,7,8,9."""
from collections import Counter
from math import gcd
import random,sys,time

def primitive(p,n):
 Q=p**n
 rng=random.Random(47+p+n)
 for _ in range(1000):
  c=[rng.randrange(1,p)]+[rng.randrange(p) for _ in range(n-1)]
  if p==2:
   poly=sum(d<<i for i,d in enumerate(c));step=lambda x:((x<<1)^((Q|poly) if x&(Q>>1) else 0))
  else:
   tab=[[((d*c[i])%p) for i in range(n)] for d in range(p)]
   def step(x):
    z=x//(Q//p);x=x%(Q//p);v=0;pp=1;t=tab[z]
    for i in range(n):
     d=x%p if i else 0
     if i:x//=p
     v+=((d+t[i])%p)*pp;pp*=p
    return v
   # fix: digit shift x original digit j-1 consumed at i>=1
  ex=[];lg=[-1]*Q;x=1
  for i in range(Q-1):
   if not x or lg[x]!=-1:break
   ex.append(x);lg[x]=i;x=step(x)
  else:
   if x==1:return c,ex,lg
 raise ValueError('no primitive')

class Field:
 def __init__(self,p,m):
  self.p=p;self.q=p**m;self.Q=p**(6*m);self.N=self.Q-1;self.c,self.ex,self.lg=primitive(p,6*m)
  self.ex*=2
  if p!=2:
   self.packed=[];self.rev={};n=6*m;bits=(2*p-2).bit_length();self.bits=bits;self.mask=(1<<bits)-1;self.lane=sum(1<<(bits*i) for i in range(n));self.top=self.lane<<(bits-1);self.offset=((1<<(bits-1))-p)*self.lane
   # generic addition via digits (small q runs); packed for p=3,5,7 all fit sums and detector
   for a in range(self.Q):
    z=0;x=a
    for i in range(n):z|=(x%p)<<(bits*i);x//=p
    self.packed.append(z);self.rev[z]=a
 def add(self,a,b):
  if self.p==2:return a^b
  s=self.packed[a]+self.packed[b];k=((s+self.offset)&self.top)>>(self.bits-1);return self.rev[s-self.p*k]
 def mul(self,a,b):return self.ex[self.lg[a]+self.lg[b]] if a and b else 0
 def pw(self,a,n):return 1 if n==0 else self.ex[(self.lg[a]*n)%self.N] if a else 0
 def neg(self,a):return a if self.p==2 else self.mul(self.p-1,a)
 def sub(self,a,b):return self.add(a,self.neg(b))
 def div(self,a,b):
  assert b
  return self.ex[(self.lg[a]-self.lg[b])%self.N] if a else 0

def run(p,m):
 f=Field(p,m);q=f.q;Q=f.Q;H=q*q+q+1;J=q**3+1;h=(Q-1)//(q-1);add,mul,pw,div,sub,neg=f.add,f.mul,f.pw,f.div,f.sub,f.neg
 F=lambda x:pw(x,q);F2=lambda x:pw(x,q*q);F3=lambda x:pw(x,q**3)
 root=lambda x:f.ex[f.lg[x]//H] if f.lg[x]%H==0 else 0
 # verify by literal composition as independent final test
 def check(w,u,v):
  W=neg(w);U=neg(u);V=neg(v);D=F3(u);E=neg(div(v,mul(w,F(w))));G=div(1,w)
  P=[W,V,U,1];R=[G,E,D,1];C=[0]*7
  for i in range(4):
   for j in range(4):C[i+j]=add(C[i+j],mul(R[i],pw(P[j],q**i)))
  return C==[neg(1),0,0,0,0,0,1]
 normone=[f.ex[i*(Q-1)//J] for i in range(J)]
 small=[f.ex[i*(Q-1)//(q+1)] for i in range(q+1) if f.ex[i*(Q-1)//(q+1)]!=neg(1)]
 seen=set();counts=[]
 for r in small:
  for t in small:
   s=add(1,r);xi=neg(div(mul(add(1,t),mul(s,s)),mul(r,t)));v=root(xi);assert v and div(F3(v),v)==t
   u=div(mul(v,F(v)),s);assert div(F3(u),u)==r and check(1,u,v);seen.add((1,r,t))
 assert len(seen)==q*q
 for i in range(1,H):
  w=f.ex[i*(Q-1)//H];w1=F(w);w2=F2(w);den=sub(1,mul(w2,w2));assert den
  cnt=0;pass_xi=0
  for r in normone:
   r1=F(r);r2=F2(r);b=div(sub(mul(w2,r),r2),den)
   if not b:continue
   xi=div(add(w1,r),mul(r,mul(b,F(b))))
   if not xi or pw(xi,q-1)!=r:continue
   assert root(xi)
   pass_xi+=1
   if add(sub(1,mul(w,w)),mul(xi,sub(div(b,w1),mul(w,mul(r,mul(r1,F2(b))))))):continue
   u=root(xi);v=mul(mul(u,F2(u)),b);assert div(F3(u),u)==r and check(w,u,v)
   cnt+=1
  counts.append((cnt,pass_xi))
 S=((Q-1)*(Q//q-1)*(Q//(q*q)-1))//((q**3-1)*(q*q-1)*(q-1))
 total=q*q+sum(c for c,_ in counts)
 print('q',q,'primitive',f.c,'orbit counts',Counter(counts),'generic',total,'subfield',1,'spaces',total*h+J,'expected',S,flush=True)
 assert total*h+J==S

if __name__=='__main__':
 for p,m in [(2,1),(3,1),(2,2),(5,1),(7,1),(2,3),(3,2)]:
  if len(sys.argv)>1 and p**m!=int(sys.argv[1]):continue
  run(p,m)
