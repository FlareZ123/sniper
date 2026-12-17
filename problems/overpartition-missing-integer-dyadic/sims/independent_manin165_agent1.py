from fractions import Fraction
from math import gcd, prod
import sympy as sp
from sympy.polys.domains import QQ
from sympy.polys.matrices import DomainMatrix

x=sp.symbols("x")
P={1:sp.Poly(1,x),3:sp.Poly(1,x),5:sp.Poly(1,x),
11:sp.Poly(x+2,x),15:sp.Poly(x+1,x),
33:sp.Poly((x-1)*(x+2)**2,x),
55:sp.Poly((x-1)*(x+2)**2*(x**2-2*x-1),x),
165:sp.Poly((x-1)**4*(x+1)**2*(x+2)**4*(x**2-3)*(x**2-2*x-1)**2*(x**2+2*x-1)*(x**3+x**2-5*x-1),x)}

def genus(ps):
 idx=1; e2=e3=1
 for p in ps:
  idx*=p+1
  e2*=1+(1 if pow(-1%p,(p-1)//2,p)==1 else -1)
  z=(-3)%p
  chi=0 if z==0 else (1 if pow(z,(p-1)//2,p)==1 else -1)
  e3*=1+chi
 c=2**len(ps)
 return int(1+Fraction(idx,12)-Fraction(e2,4)-Fraction(e3,3)-Fraction(c,2)),c

def check(N):
 ps=tuple(p for p in (3,5,11) if N%p==0)
 def key(c,d):
  return tuple(((c%p)*pow(d%p,-1,p))%p if d%p else p for p in ps)
 reps=[]; ix={}
 for c in range(N):
  for d in range(N):
   if gcd(gcd(c,d),N)==1:
    k=key(c,d)
    if k not in ix: ix[k]=len(reps); reps.append((c,d))
 assert len(reps)==(prod(p+1 for p in ps) if ps else 1)
 def add(v,i,a):
  v[i]=v.get(i,0)+a
  if not v[i]: del v[i]
 def lift(c,d):
  if c==0:return 1,0,0,1
  while gcd(c,d)!=1:d+=N
  r0,r=c,d; s0,s=1,0; t0,t=0,1
  while r:
   q=r0//r; r0,r=r,r0-q*r; s0,s=s,s0-q*s; t0,t=t,t0-q*t
  assert r0==1
  a,b=t0,-s0
  assert a*d-b*c==1
  return a,b,c,d
 def path(a,c):
  if c==0:return {}
  z=Fraction(a,c); p,q=z.numerator,z.denominator
  p2,p1=(0,1),(1,0); v={}
  while q:
   k,p,q=p//q,q,p%q
   cur=(k*p1[0]+p2[0],k*p1[1]+p2[1])
   det=cur[0]*p1[1]-p1[0]*cur[1]
   add(v,ix[key(det*cur[1],p1[1])],1)
   p2,p1=p1,cur
  assert Fraction(p1[0],p1[1])==z
  return v
 rel=[]
 for c,d in reps:
  v={};add(v,ix[key(c,d)],1);add(v,ix[key(-d,c)],1);rel.append(v)
  v={};add(v,ix[key(c,d)],1);add(v,ix[key(d,-c-d)],1);add(v,ix[key(-c-d,c)],1);rel.append(v)
  v={};add(v,ix[key(c,d)],1);add(v,ix[key(-c,d)],-1);rel.append(v)
 R=sp.zeros(len(rel),len(reps))
 for i,v in enumerate(rel):
  for j,a in v.items():R[i,j]=a
 rr,piv=DomainMatrix.from_Matrix(R).convert_to(QQ).rref(); rr=rr.to_Matrix()
 rank=len(piv); free=[j for j in range(len(reps)) if j not in set(piv)]
 g,c=genus(ps)
 assert len(free)==g+c-1,(N,len(free),g,c)
 def red(v):
  v=list(v)
  for i,p in enumerate(piv):
   a=v[p]
   if a:
    row=rr.row(i)
    for j in range(len(v)):
     if row[j]:v[j]-=a*row[j]
  assert all(v[p]==0 for p in piv)
  return [v[j] for j in free]
 cols=[]
 for c0,d0 in reps:
  a,b,c1,d1=lift(c0,d0); v={}
  for u,w,z in ((2,0,1),(1,0,2),(1,1,2)):
   left=path(u*a+w*c1,z*c1); right=path(u*b+w*d1,z*d1)
   for i,n in left.items():add(v,i,n)
   for i,n in right.items():add(v,i,-n)
  cols.append(v)
 for ri in range(rank):
  row=rr.row(ri); v=[sp.Rational(0)]*len(reps)
  for j,a in enumerate(row):
   if a:
    for k,n in cols[j].items():v[k]+=a*n
  assert all(n==0 for n in red(v)),(N,ri)
 T=sp.zeros(len(free),len(free))
 for col,j in enumerate(free):
  v=[0]*len(reps)
  for i,n in cols[j].items():v[i]=n
  for row,n in enumerate(red(v)):T[row,col]=n
 assert sp.Poly(T.charpoly(x).as_expr(),x)==P[N]*sp.Poly((x-3)**(c-1),x),N
 print("N=%d symbols=%d relation-rank=%d quotient=%d charpoly PASS"%(N,len(reps),rank,len(free)),flush=True)

for N in (1,3,5,11,15,33,55,165): check(N)
print("PASS: all eight exact T_2 spaces independently reconstructed.")
