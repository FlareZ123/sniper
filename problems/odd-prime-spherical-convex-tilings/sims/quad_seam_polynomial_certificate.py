"""Rigorous one-parameter seam certificate for quadrilaterals with distinct sides.
Requires Python 3 and SymPy. All exclusion tests use exact integers, with
outward-rounded dyadic intervals. Floating acos only proposes enclosures.
"""
from fractions import Fraction as F
from math import comb,isqrt,acos,factorial
from functools import lru_cache
from quad_relations_int import Quad
from quad_seam_vectors import b_relations,vectors
from triangle_side_certificate import atan_bounds
import sys

PREC=512;S=1<<PREC;ZERO=(0,0);ONE=(S,S)
def ceildiv(a,b):return -((-a)//b)
def rational(a,b=1):return (a*S//b,ceildiv(a*S,b))
def fromfraction(a,b):return (a.numerator*S//a.denominator,ceildiv(b.numerator*S,b.denominator))
def add(a,b):return a[0]+b[0],a[1]+b[1]
def neg(a):return -a[1],-a[0]
def sub(a,b):return add(a,neg(b))
def mul(a,b):
 c=[x*y for x in a for y in b];return min(c)//S,ceildiv(max(c),S)
def scale(a,n,d=1):
 if n<0:return scale(neg(a),-n,d)
 return a[0]*n//d,ceildiv(a[1]*n,d)
def div(a,b):
 if b[1]<0:return div(neg(a),neg(b))
 assert b[0]>0,(a,b)
 c=[(x*S//y,ceildiv(x*S,y)) for x in a for y in b]
 return min(x[0] for x in c),max(x[1] for x in c)
def sqr(a):
 x,y=a;lo=0 if x<=0<=y else min(x*x,y*y);return lo//S,ceildiv(max(x*x,y*y),S)
def sqrt(a):
 assert a[0]>=0
 x=isqrt(a[0]*S);y=isqrt(a[1]*S);return x,y+int(y*y<a[1]*S)
def sign(a):return 1 if a[0]>0 else -1 if a[1]<0 else 0

def pival():
 a,b=atan_bounds(F(1,5),130);c,d=atan_bounds(F(1,239),130)
 return fromfraction(16*a-4*d,16*b-4*c)
PI=pival();assert PI[1]-PI[0]<=2

@lru_cache(maxsize=20000)
def cospoint(x):
 # Taylor polynomial through degree 160, remainder <= |x|^161/161!.
 assert 0<=x<=4*S
 t=ONE;total=ONE;xx=sqr((x,x))
 for n in range(1,81):
  t=scale(mul(t,xx),-1,(2*n-1)*(2*n));total=add(total,t)
 return total[0]-1,total[1]+1
assert 4**161*S<factorial(161)
def cosinterval(a):
 # input in [0,pi]; monotonicity on the true interval. Clamp possible
 # dyadic overshoot of pi to the exact lower cosine bound -1.
 assert a[0]>=0 and a[1]<=PI[1]
 lo=-S if a[1]>=PI[0] else cospoint(a[1])[0]
 return lo,cospoint(a[0])[1]

@lru_cache(maxsize=20000)
def acosendpoint(v,lower):
 if v>=S:return 0
 if v<=-S:return PI[0] if lower else PI[1]
 # Candidate bracket from float, expanded until exact monotone cosine
 # comparisons certify it. No float is trusted.
 z=acos(v/S);M=10**12;t=int(z*M);w=2
 while True:
  x=max(0,(t-w)*S//M) if lower else min(PI[1],ceildiv((t+w)*S,M))
  if lower:
   if x==0 or (x<PI[0] and cospoint(x)[0]>v):return x
  else:
   if x>=PI[0] or cospoint(x)[1]<v:return x if x<PI[0] else PI[1]
  w*=2
  assert w<10**13

def acosinterval(a):
 lo=max(-S,a[0]);hi=min(S,a[1]);assert lo<=hi,(a,lo,hi)
 return acosendpoint(hi,True),acosendpoint(lo,False)

class Certificate:
 def __init__(self,p,aa):
  self.Q=Q=Quad(p,aa);self.F=Q.F;self.aa=aa;self.p=p
  self.c=scale(cosinterval(scale(PI,1,p)),2)
  self.Cs=[self.eval(self.F.C(k)) for k in range(2*p)]
  self.Sbase=sqrt(sub(ONE,sqr(scale(self.c,1,2))))
  self.Ss=[mul(self.eval(self.F.S(k)),self.Sbase) for k in range(2*p)]
  C=self.C;T,U=Q.T,Q.U
  l=max(self.eval(T.u)[0],self.eval(U.u)[0]);u=min(self.eval(T.v)[1],self.eval(U.v)[1])
  for A,B in Q.constraints:
   A1,B1=self.eval(A),self.eval(B)
   if not B:
    if A1[1]<=0:l,u=1,0
    else:assert A1[0]>0
   else:
    assert sign(B1);r=div(A1,B1)
    if sign(B1)>0:u=min(u,r[1])
    else:l=max(l,r[0])
  self.dom=l,u
  a,b,c,d=[p-aa[(j+1)%4] for j in range(4)]
  self.pairs=[(a,b),(d,c)]
  self.counts=[0,0,0,0]
 def eval(self,P):
  assert all(j==0 for i,j in P)
  if not P:return ZERO
  d=P.degree(self.F.c);a=ZERO
  for i in range(d,-1,-1):a=add(mul(a,self.c),rational(int(P.get((i,0),0))))
  return a
 def C(self,k):return self.Cs[k%(2*self.p)]
 def Sin(self,k):return self.Ss[k%(2*self.p)]
 def coeffs(self,P):
  R=self.F.R;d=P.degree(self.F.x);cs=[R.zero for _ in range(d+1)]
  for (i,j),a in P.items():cs[j][(i,0)]=a
  return [self.eval(c) for c in cs]
 def bernstein(self,P,lo,hi):
  cs=self.coeffs(P);n=len(cs)-1;L=(lo,lo);W=(hi-lo,hi-lo);a=[cs[-1]]
  for c in cs[-2::-1]:
   b=[ZERO]*(len(a)+1)
   for j,x in enumerate(a):b[j]=add(b[j],mul(x,L));b[j+1]=add(b[j+1],mul(x,W))
   b[0]=add(b[0],c);a=b
  out=[]
  for i in range(n+1):
   s=ZERO
   for j in range(i+1):s=add(s,scale(a[j],comb(i,j),comb(n,j)))
   out.append(s)
  return out
 def sides(self,lo,hi):
  x=(lo,hi);st=sqrt(sub(rational(4),sqr(x)))
  out=[]
  for a,b in self.pairs:
   ca,cb=self.C(a),self.C(b);sa,sb=self.Sin(a),self.Sin(b)
   z0=div(sub(scale(cb,2),mul(ca,x)),scale(mul(sa,st),2))
   z1=div(sub(scale(x,2),mul(ca,cb)),scale(mul(sa,sb),4))
   z2=div(sub(scale(ca,2),mul(cb,x)),scale(mul(sb,st),2))
   out.append([acosinterval(z) for z in (z0,z1,z2)])
  a,b=out;z=[sub(PI,add(a[0],b[0])),sub(PI,a[1]),sub(PI,add(a[2],b[2])),sub(PI,b[1])]
  assert all(t[1]>=0 for t in z)
  return [(max(0,t[0]),min(PI[1],t[1])) for t in z]
 @staticmethod
 def rel(h,z):
  return (sum(v*t[0 if v>=0 else 1] for v,t in zip(h,z)),sum(v*t[1 if v>=0 else 0] for v,t in zip(h,z)))
 def certify(self,h,k,N):
  P=self.Q.reduced(h);assert P,('zero polynomial',h)
  l,u=self.dom
  if l>=u:return
  if P.degree(self.F.x)==0:return
  B=self.bernstein(P,l,u);stack=[(l,u,B,0)];rs=list(vectors(N,k))
  while stack:
   lo,hi,bb,depth=stack.pop();self.counts[0]+=1
   if all(a[0]>0 for a in bb) or all(a[1]<0 for a in bb):self.counts[1]+=1;continue
   if hi-lo<=S//(1<<28):
    z=self.sides(lo,hi)
    if sign(self.rel(h,z)):self.counts[2]+=1;continue
    if all(sign(self.rel(r,z)) for r in rs):self.counts[3]+=1;continue
   assert depth<70,('unresolved',self.p,self.aa,h,k,lo/S,hi/S,[(a/S,b/S) for a,b in z])
   assert (lo+hi)%2==0
   mid=(lo+hi)//2;left=[bb[0]];right=[bb[-1]]
   while len(bb)>1:
    bb=[scale(add(a,b),1,2) for a,b in zip(bb,bb[1:])];left.append(bb[0]);right.append(bb[-1])
   stack.append((lo,mid,left,depth+1));stack.append((mid,hi,right[::-1],depth+1))

def check(p,aa,T):
 uv=next((i,j) for i in range(4) for j in range(i+1,4) if aa[i]+aa[j]==p)
 assert (uv[1]-uv[0])%2
 C=Certificate(p,aa);l,u=C.dom;grid=1<<(PREC-128);C.dom=(l//grid*grid,ceildiv(u,grid)*grid)
 b,hs=b_relations(T,uv)
 print('START',p,aa,T,'domain',tuple(x/S for x in C.dom),'h',len(hs),flush=True)
 for i,h in enumerate(hs):
  k=next(j for j in range(4) if j!=b and not h[j]);C.certify(h,k,T+2)
  if i%20==0:print(' progress',i,h,C.counts,flush=True)
 print('PASS',p,aa,T,len(hs),C.counts,flush=True)

if __name__=='__main__':
 p=int(sys.argv[1]);aa=tuple(map(int,sys.argv[2:6]));T=int(sys.argv[6]);check(p,aa,T)
