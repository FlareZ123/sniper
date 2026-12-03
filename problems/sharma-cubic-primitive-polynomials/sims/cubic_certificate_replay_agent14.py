"""Pure-integer certificate replay: no SciPy, SymPy, random or probable-prime test.
Usage: python3 cubic_certificate_replay_agent14.py residual.txt cubic-certificate-agent14.json.gz
Residual input is the complete stdout of cubic_weighted_sieve_agent14.cpp at its default limit.
"""
from math import prod
import sys,json,gzip

def prime_factors(n):
 out=[];d=2
 while d*d<=n:
  if n%d==0:
   out.append(d)
   while n%d==0:n//=d
  d=3 if d==2 else d+2
 if n>1:out.append(n)
 return out

def digits(a,p,k):
 out=[]
 for _ in range(k):out.append(a%p);a//=p
 assert a==0
 return tuple(out)

class Field:
 def __init__(self,p,k,mod=None):self.p=p;self.k=k;self.q=p**k;self.mod=mod
 def add(self,a,b):
  p=self.p
  if self.k==1:return (a+b)%p
  v=0;z=1
  for _ in range(self.k):v+=((a+b)%p)*z;a//=p;b//=p;z*=p
  return v
 def neg(self,a):
  p=self.p
  if self.k==1:return (-a)%p
  v=0;z=1
  for _ in range(self.k):v+=(-a%p)*z;a//=p;z*=p
  return v
 def mul(self,a,b):
  p,k=self.p,self.k
  if k==1:return a*b%p
  A=digits(a,p,k);B=digits(b,p,k);c=[0]*(2*k-1)
  for i,x in enumerate(A):
   for j,y in enumerate(B):c[i+j]+=x*y
  for i in range(2*k-2,k-1,-1):
   x=c[i]%p
   for j,z in enumerate(self.mod):c[i-k+j]-=x*z
  return sum((c[i]%p)*p**i for i in range(k))
 def power(self,a,e):
  z=1
  while e:
   if e&1:z=self.mul(z,a)
   a=self.mul(a,a);e>>=1
  return z
 def primitive(self,a):
  N=self.q-1
  return self.power(a,N)==1 and all(self.power(a,N//l)!=1 for l in prime_factors(N))

def find_field(p,k):
 if k==1:return Field(p,k,())
 q=p**k
 for v in range(1,q):
  if v%p==0:continue
  f=Field(p,k,digits(v,p,k))
  if f.primitive(p):return f
 raise AssertionError('no primitive modulus')

class Cubic:
 def __init__(self,K,lam):self.K=K;self.lam=lam
 def mul(self,a,b):
  K=self.K;c=[0]*5
  for i,x in enumerate(a):
   for j,y in enumerate(b):c[i+j]=K.add(c[i+j],K.mul(x,y))
  for i in (4,3):
   z=K.neg(c[i]);c[i-1]=K.add(c[i-1],z);c[i-2]=K.add(c[i-2],z);c[i-3]=K.add(c[i-3],K.mul(z,self.lam))
  return tuple(c[:3])
 def power_x(self,e):
  a=(0,1,0);z=(1,0,0)
  while e:
   if e&1:z=self.mul(z,a)
   a=self.mul(a,a);e>>=1
  return z
 def primitive(self):
  q=self.K.q;N=q**3-1;one=(1,0,0)
  fs=sorted(set(prime_factors(q-1))|set(prime_factors(q*q+q+1)))
  return self.power_x(N)==one and all(self.power_x(N//l)!=one for l in fs)

def solve(q,p):
 k=0;t=q
 while t%p==0:t//=p;k+=1
 assert t==1 and k>0 and prime_factors(p)==[p]
 f=find_field(p,k)
 for lam in range(1,q):
  if f.primitive(lam) and Cubic(f,lam).primitive():return [q,p,k,list(f.mod),lam]
 raise AssertionError(('no witness',q,p))

def verify_witness(rec):
 q,p,k,mod,lam=rec
 assert q==p**k and k>0 and prime_factors(p)==[p] and 0<lam<q
 assert len(mod)==(k if k>1 else 0) and all(0<=a<p for a in mod)
 f=Field(p,k,tuple(mod))
 if k>1:assert f.primitive(p)
 assert f.primitive(lam) and Cubic(f,lam).primitive()

def verify_lp(rec):
 q,p,c0,terms=rec
 assert c0>0 and q%4==1 and p>3 and prime_factors(q)==[p] and prime_factors(p)==[p]
 Q=q*q+q+1
 ps=sorted(set(prime_factors(q-1))|set(prime_factors(Q)))
 size=1<<len(ps)
 assert len({s for s,c in terms})==len(terms) and all(0<s<size and c!=0 for s,c in terms)
 good=sum(1<<i for i,l in enumerate(ps) if Q%l==0)
 den=prod(l-1 for l in ps)
 # For x != 0, at least one forbidden prime-power status holds.
 # Multiply by den: each coefficient contributes an integer.
 for x in range(1,size):
  v=c0*den
  for s,c in terms:
   v+=c*prod((l-1 if x>>i&1 else -1) if s>>i&1 else l-1 for i,l in enumerate(ps))
  assert v<=0,(q,x,v)
 U=sum(abs(c)*(4 if s&~good==0 else 6) for s,c in terms)
 V=2*(q%3==1)*sum(abs(c) for s,c in terms if s&~good==0)
 X=(q+1-2*(q%3==1))*c0-V
 assert X>0 and X*X>q*U*U,q

if __name__=='__main__':
 if sys.argv[1]=='--generate-witnesses':
  rows=[tuple(map(int,l.split())) for l in open(sys.argv[2]) if l.strip()]
  recs=[solve(q,p) for q,p in rows]
  for rec in recs:verify_witness(rec)
  json.dump(recs,open(sys.argv[3],'w'),separators=(',',':'))
  print('witnesses',len(recs));sys.exit()
 rows=[tuple(map(int,l.split())) for l in open(sys.argv[1]) if l.strip()]
 assert len(rows)==len(set(rows))==563
 cert=json.load(gzip.open(sys.argv[2],'rt'))
 lp=cert['lp'];w=cert['witnesses']
 assert len(lp)==84 and len(w)==480
 covered=[(r[0],r[1]) for r in lp+w]
 assert len(covered)==len(set(covered))
 assert set(covered)==set(rows)|{(4,2)}
 for rec in lp:verify_lp(rec)
 for rec in w:verify_witness(rec)
 print('PASS: all',len(rows),'odd residual fields plus q=4; LP certificates',len(lp),'explicit witnesses',len(w))
 print('odd proper-power explicit witnesses',sum(r[0]!=r[1] and r[1]!=2 for r in w),'max odd residual witness q',max(r[0] for r in w if r[1]!=2),'maximum encoded lambda',max(r[4] for r in w))
