"""Exact rational certificate verifier for affine-plane invariant sextics.
No external libraries, floating point, or trusted numerical solver.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter
from math import comb
from functools import lru_cache
import json,sys
if not __debug__: raise RuntimeError("Run without -O")
V=((1,0),(0,1),(1,1),(1,2),(2,0),(0,2),(2,2),(2,1))
G=tuple(tuple(V.index(((a*x+b*y)%3,(c*x+d*y)%3)) for x,y in V)
        for a,b,c,d in product(range(3),repeat=4) if (a*d-b*c)%3)
def comps(n,k):
 if k==1:yield (n,);return
 for i in range(n+1):
  for v in comps(n-i,k-1):yield (i,)+v
def perm(e,p):
 v=[0]*8
 for j,k in enumerate(p):v[k]=e[j]
 return tuple(v)
def orbits(n):
 es={e for e in comps(n,8) if all(sum(ei*v[j] for ei,v in zip(e,V))%3==0 for j in range(2))}
 out=[]
 while es:
  e=max(es);o=tuple(sorted({perm(e,p) for p in G}));es.difference_update(o);out.append(o)
 return tuple(out)
O3,O4,O6=map(orbits,(3,4,6));ROWS=(0,2,5,9,1,3,6,8,10)
D=((0,0,0,0,12,0,16,0,4,0,0),(0,0,0,0,0,36,0,0,0,12,0),(0,0,0,0,0,0,0,0,0,32,8))
B=((0,),(0,),(36,),(12,32,16),(0,),(0,),(-32,),(-8,),(8,4))
def combinatorial_check():
 assert len(G)==48 and tuple(map(len,O3))==(8,8) and tuple(map(len,O4))==(24,4,6)
 assert tuple(map(len,O6))==(8,24,24,16,24,4,48,8,24,12,4)
 def lap(o):
  c=Counter()
  for e in o:
   for i in range(4):
    if e[i] and e[i+4]:
     z=list(e);z[i]-=1;z[i+4]-=1;c[tuple(z)]+=4*e[i]*e[i+4]
  return c
 for j,o in enumerate(O6):
  assert lap(o)==Counter({e:D[i][j] for i,p in enumerate(O4) for e in p if D[i][j]})
 for i,j,expected in [(0,0,(1,0,2,0,0,2,0,0,0,0,0)),(0,1,(0,1,0,1,1,0,0,0,0,0,0)),(1,1,(0,0,0,0,0,0,0,1,2,0,2))]:
  c=Counter(tuple(x+y for x,y in zip(e,f)) for e in O3[i] for f in O3[j]);assert c==Counter({e:k for o,k in zip(O6,expected) for e in o if k})
 # Explicit cubic and quartic identification used in the real proof.
 def exponent(indices):
  c=Counter(indices);return tuple(c[j] for j in range(8))
 assert set(O3[0])=={exponent((i,i,i)) for i in range(8)}
 t=((0,1,6),(0,2,3),(0,5,7),(1,2,7))
 assert set(O3[1])=={exponent(p) for p in t+tuple(tuple((i+4)%8 for i in p) for p in t)}
 assert set(O4[1])=={exponent((i,i,i+4,i+4)) for i in range(4)}
 assert set(O4[2])=={exponent((i,j,i+4,j+4)) for i in range(4) for j in range(i+1,4)}
 # C contains a conjugate pair for every choice of squared plane and two others.
 patterns=Counter(tuple(e[i]+e[i+4] for i in range(4)) for e in O4[0])
 assert len(patterns)==12 and set(patterns.values())=={2}
 assert all(sorted(p)==[0,1,1,2] for p in patterns)
 # target is exactly D^T(-2r,1,r+r^2/2); use scaled rows
 for i,row in enumerate(ROWS):
  poly=(D[1][row],-2*D[0][row]+D[2][row],F(D[2][row],2))
  if i>=4:assert poly[0]==0;poly=poly[1:]
  assert tuple(poly)+(0,)*(3-len(poly))==tuple(B[i])+(0,)*(3-len(B[i]))
def mul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def conj(a):return (a[0],-a[1])
def pw(a,n):
 r=(1,0)
 for _ in range(n):r=mul(r,a)
 return r
def prod(a):
 r=(1,0)
 for x in a:r=mul(r,x)
 return r
def evalp(p,x):
 y=F(0)
 for a in reversed(p):y=y*x+a
 return y
@lru_cache(maxsize=16384)
def column(a):
 """a=(Re z2,Re z3,Re z4,Im z2,Im z3,Im z4). Return scaled 9 polynomials."""
 assert len(a)==6 and all(type(x)==int for x in a)
 z2,z3,z4=tuple(zip(a[:3],a[3:]));Z=(z2,z3,z4)
 u=sum(pw(z,3)[0] for z in Z)
 v=prod((z2,z3,conj(z4)))[0]
 d=-sum(x[1] for x in (mul(z2,conj(z3)),mul(z3,z4),mul(conj(z2),conj(z4))))
 assert d
 y0=F(-v,d);y1=F(-u,3*d)
 # U and V are the exact cubic orbit sums; V(z1=i*y)=2(v+d*y).
 base=(sum(z!=(0,0) for z in Z)==2 and y0==0)
 # Polynomial in y: z1=i*y; bar z1=-i*y. Other coordinates fixed.
 zz=((0,1),)+Z+((0,-1),)+tuple(map(conj,Z))
 powers=[[pw(z,k) for k in range(7)] for z in zz]
 out=[]
 for i,row in enumerate(ROWS):
  cy=[0]*7
  for e in O6[row]:
   val=prod(powers[j][e[j]] for j in range(8));cy[e[0]+e[4]]+=val[0]
  p=[sum(cy[j]*comb(j,k)*y0**(j-k)*y1**k for j in range(k,7)) for k in range(7)]
  if base and i>=4:assert p[0]==0;p=p[1:]
  if not base and i<4:p=[0]+p
  out.append(tuple(p+[F(0)]*(8-len(p))))
 return tuple(out)
from math import gcd,lcm,factorial

def det(a):
 a=[list(r) for r in a];n=len(a);s=1;p=1
 for k in range(n-1):
  if a[k][k]==0:
   h=next((h for h in range(k+1,n) if a[h][k]),None)
   if h is None:return 0
   a[k],a[h]=a[h],a[k];s=-s
  v=a[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=a[i][j]*v-a[i][k]*a[k][j];a[i][j],r=divmod(z,p);assert r==0
  p=v
 return s*a[-1][-1]

def polyint(col):
 d=lcm(*(x.denominator for p in col for x in p));return tuple(tuple(int(x*d) for x in p) for p in col)

def ev(p,t):
 r=0
 for x in reversed(p):r=r*t+x
 return r

def interpolate(ys):
 """Integer polynomial, multiplied by (N-1)!; finite difference interpolation."""
 ys=list(ys);N=len(ys);p=[0]*N;f=[1];n=factorial(N-1);q=n
 for k in range(N):
  for j,x in enumerate(f):p[j]+=ys[0]*x*q
  if k+1==N:break
  ys=[y-x for x,y in zip(ys,ys[1:])];f=[-k*f[0]]+[f[j-1]-k*f[j] for j in range(1,len(f))]+[f[-1]]
  q//=k+1
 while len(p)>1 and p[-1]==0:p.pop()
 g=gcd(*p)
 if g:p=[x//g for x in p]
 return tuple(p)

@lru_cache(maxsize=256)
def determinants(atoms):
 # scale each column positively to integer coefficients
 C=[polyint(column(a)) for a in atoms];n=9
 deg=[max(j for p in c for j,x in enumerate(p) if x) for c in C];degree=sum(deg)
 # Crame replacement can increase degree if original column degree < target
 degree=max(degree,degree-min(deg)+2)
 vals=[[] for _ in range(n+1)]
 for t in range(degree+1):
  M=[[ev(c[i],t) for c in C] for i in range(n)];v=[ev(p,t) for p in B]
  vals[0].append(det(M))
  for j in range(n):vals[j+1].append(det([row[:j]+[x]+row[j+1:] for row,x in zip(M,v)]))
 return tuple(interpolate(x) for x in vals)

def bernstein_sign(p,a,b):
 n=len(p)-1;d=lcm(a.denominator,b.denominator);x=int(a*d);h=int((b-a)*d)
 # compute coefficients of d^n p((x+h*t)/d)
 q=[0]*(n+1);xp=[x**k for k in range(n+1)];dp=[d**k for k in range(n+1)];hp=[h**k for k in range(n+1)]
 for k in range(n+1):
  q[k]=hp[k]*sum(p[j]*comb(j,k)*xp[j-k]*dp[n-j] for j in range(k,n+1))
 # beta_i = sum q_j C(i,j)/C(n,j), scale by n! for exact integer signs
 f=factorial(n);Q=[q[j]*(f//comb(n,j)) for j in range(n+1)]
 # n! divisible by every binomial(n,j).
 assert all(f%comb(n,j)==0 for j in range(n+1))
 beta=[sum(Q[j]*comb(i,j) for j in range(i+1)) for i in range(n+1)]
 if min(beta)>0:return 1
 if max(beta)<0:return -1
 return 0

def check(a,b,atoms,split=0):
 assert F(0)<=a<b<=F(1) and len(atoms)==9
 ps=determinants(tuple(map(tuple,atoms)))
 sign=bernstein_sign(ps[0],a,b)
 if sign and all(bernstein_sign(p,a,b)==sign for p in ps[1:]):return True
 if split:
  m=(a+b)/2
  return check(a,m,atoms,split-1) and check(m,b,atoms,split-1)
 return False

def verify_det(patches):
 combinatorial_check();end=F(0)
 for i,p in enumerate(patches):
  a,b=F(p[0]),F(p[1]);assert a==end and a<b
  assert check(a,b,p[2],0),(i,a,b)
  end=b
 assert end==1
 print('EXACT CRAMER PASS:',len(patches),'patches, full [0,1]')

if __name__=="__main__": verify_det(json.load(open(sys.argv[1])))
