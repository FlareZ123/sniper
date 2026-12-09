"""Exact cubic ordered field for the unique cutoff root near 6.304.
Coefficients are stored as common-denominator integer triples.
"""
from fractions import Fraction as Q
from math import gcd,lcm,isqrt
M,A,B,C=4,30,-30,-1

def poly(x):return M*x**3-A*x*x-B*x-C

def divisors(n):
 for i in range(1,isqrt(n)+1):
  if n%i==0:
   yield i
   if i*i!=n:yield n//i
assert all(poly(Q(s*i,j)) for i in divisors(abs(C)) for j in divisors(M) for s in [-1,1])
root_box=[Q(63,10),Q(788,125)]
assert poly(root_box[0])<0<poly(root_box[1]) and root_box[0]>6
for i in range(120):
 m=sum(root_box)/2
 if poly(m)<0:root_box[0]=m
 else:root_box[1]=m

class K:
 __slots__=('a','b','c','d')
 def __init__(self,a=0,b=0,c=0,d=1):
  if isinstance(a,K):self.a,self.b,self.c,self.d=a.a,a.b,a.c,a.d;return
  a,b,c=Q(a)/d,Q(b)/d,Q(c)/d
  den=lcm(a.denominator,b.denominator,c.denominator)
  self.a,self.b,self.c,self.d=int(a*den),int(b*den),int(c*den),den
 @staticmethod
 def raw(a,b,c,d):
  if d<0:a,b,c,d=-a,-b,-c,-d
  g=gcd(gcd(gcd(abs(a),abs(b)),abs(c)),d)
  z=object.__new__(K);z.a,z.b,z.c,z.d=a//g,b//g,c//g,d//g;return z
 def __bool__(self):return bool(self.a or self.b or self.c)
 def __hash__(self):return hash(Q(self.a,self.d)) if not self.b and not self.c else hash((self.a,self.b,self.c,self.d))
 def __eq__(self,v):
  try:v=K(v)
  except (TypeError,ValueError):return False
  return (self.a,self.b,self.c,self.d)==(v.a,v.b,v.c,v.d)
 def __neg__(self):return K.raw(-self.a,-self.b,-self.c,self.d)
 def __add__(self,v):
  v=K(v);a,b,c,d=self.a,self.b,self.c,self.d;e,f,g,h=v.a,v.b,v.c,v.d
  return K.raw(a*h+e*d,b*h+f*d,c*h+g*d,d*h)
 __radd__=__add__
 def __sub__(self,v):return self+-K(v)
 def __rsub__(self,v):return K(v)+-self
 def __mul__(self,v):
  v=K(v);a,b,c,d=self.a,self.b,self.c,self.d;e,f,g,h=v.a,v.b,v.c,v.d
  cross=b*g+c*f;top=c*g
  return K.raw(M*M*a*e+M*C*cross+A*C*top,
               M*M*(a*f+b*e)+M*B*cross+(A*B+M*C)*top,
               M*M*(a*g+b*f+c*e)+M*A*cross+(A*A+M*B)*top,M*M*d*h)
 __rmul__=__mul__
 def inv(self):
  a,b,c,d=self.a,self.b,self.c,self.d
  m00,m10,m20=M*M*a,M*M*b,M*M*c
  m01,m11,m21=M*C*c,M*M*a+M*B*c,M*M*b+M*A*c
  m02,m12,m22=M*C*b+A*C*c,M*B*b+(A*B+M*C)*c,M*M*a+M*A*b+(A*A+M*B)*c
  x=m11*m22-m12*m21;y=m12*m20-m10*m22;z=m10*m21-m11*m20
  det=m00*x+m01*y+m02*z;assert det
  return K.raw(M*M*d*x,M*M*d*y,M*M*d*z,det)
 def __truediv__(self,v):return self*K(v).inv()
 def __rtruediv__(self,v):return K(v)*self.inv()
 def __pow__(self,p):
  if p<0:return self.inv()**(-p)
  z=K(1);v=self
  while p:
   if p&1:z=z*v
   p//=2;v=v*v
  return z
 def sign(self):
  if not self:return 0
  if not self.b and not self.c:return 1 if self.a>0 else -1
  lo,hi=root_box
  while True:
   mn=self.a+self.b*(lo if self.b>=0 else hi)+self.c*(lo*lo if self.c>=0 else hi*hi)
   mx=self.a+self.b*(hi if self.b>=0 else lo)+self.c*(hi*hi if self.c>=0 else lo*lo)
   if mn>0:return 1
   if mx<0:return -1
   mid=(lo+hi)/2
   if poly(mid)<0:lo=mid
   else:hi=mid
   root_box[:]=lo,hi
 def __lt__(self,v):return (self-K(v)).sign()<0
 def __le__(self,v):return (self-K(v)).sign()<=0
 def __gt__(self,v):return (self-K(v)).sign()>0
 def __ge__(self,v):return (self-K(v)).sign()>=0
 def __int__(self):
  # Exact truncation toward zero, without a floating approximation.
  if self<0:return -int(-self)
  lo,hi=0,1
  while self>=hi:lo,hi=hi,2*hi
  while hi-lo>1:
   m=(lo+hi)//2
   if self>=m:lo=m
   else:hi=m
  return lo
 def __repr__(self):return 'K(%d,%d,%d,%d)'%(self.a,self.b,self.c,self.d)
R=K(0,1)
assert poly(R)==0 and R*R.inv()==1

def add(row,i,z):
 if z:
  w=row.get(i,K())+z
  if w:row[i]=w
  elif i in row:del row[i]

def eliminate(rows,n):
 piv={}
 for rid,(row,b) in enumerate(rows):
  r={j:K(x) for j,x in row.items() if x};b=K(b)
  while r:
   j=min(r);v=r[j]
   if j not in piv:
    z=v.inv();piv[j]=({k:w*z for k,w in r.items() if k!=j},b*z)
    break
   p,q=piv[j];del r[j];b-=v*q
   for k,w in p.items():add(r,k,-v*w)
  else:
   if b:raise ValueError(('inconsistent row',rid))
 return piv

def reconstruct(piv,n,free):
 x=[None]*n;cols=[j for j in range(n) if j not in piv];assert len(cols)==len(free)
 for j,w in zip(cols,free):x[j]=K(Q(w))
 for j in sorted(piv,reverse=True):
  r,b=piv[j];x[j]=b-sum((v*x[k] for k,v in r.items()),K())
 return x

def verify(E,I,x):
 for i,(r,b) in enumerate(E):assert sum((v*x[k] for k,v in r.items()),K())==b,('eq',i)
 for i,(r,b) in enumerate(I):assert sum((v*x[k] for k,v in r.items()),K())<=b,('ineq',i)
