from fractions import Fraction as F
from math import comb,factorial,gcd,isqrt,lcm
from sympy import Matrix
import sympy.polys.matrices.lll as sl
sl.mfloor=lambda x: x.numerator//x.denominator
import sys,time
J,N=9,319
B=638
CAP=int(sys.argv[1]) if len(sys.argv)>1 else 18
H=int(sys.argv[2]) if len(sys.argv)>2 else 250

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def A(r):return [C(r+1,2*j)*factorial(2*j)//factorial(j) for j in range(J)]
def D(r):
 a=A(r-1);return [sum(a[i]*2**i*C(i,j-i) for i in range(j+1)) for j in range(J)]
def E(roots,perp):
 a=[1]+[F(roots*perp[i-1],i) for i in range(1,J)];assert all(x.denominator==1 for x in map(F,a));return list(map(int,a))
def raw(r,f):
 a=[r]
 for i in range(1,J):a.append(i*f[i]-sum(f[i-j]*a[j] for j in range(1,i)))
 return a
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def egcd(a,b):
 if b==0:return 1,0,a
 u,v,d=egcd(b,a%b);return v,u-(a//b)*v,d
binom=Matrix([[C(r,j) for r in range(1,J+1)] for j in range(1,J+1)])
M=binom*Matrix.hstack(*(Matrix(raw(r,D(r))) for r in range(1,J+1))).inv()
trans=lambda r,f:list(map(F,M*Matrix(raw(r,f))))
for r in range(1,N+1):assert trans(r,D(r))==[C(r,j) for j in range(1,J+1)]
assert raw(2,D(2))==[2*x for x in raw(1,A(1))];assert raw(3,D(3))==raw(3,A(3));assert trans(1,A(1))==[F(1),F(1,2)]+[F(0)]*7
E6=E(72,A(5));E7=E(126,D(6));E8=E(240,E7)
cs=sorted([(r,'A',trans(r,A(r))) for r in range(2,CAP+1) if r!=3]+[(r,'E',trans(r,f)) for r,f in zip((6,7,8),(E6,E7,E8))]);weights=[r for r,t,c in cs];n=len(cs)
moduli=[lcm(*(c[k].denominator for _,_,c in cs)) for k in range(2,J)];residues=[[int(c[k]*m)%m for k,m in zip(range(2,J),moduli)] for _,_,c in cs]
R=[[weights[j]*int(i==j) for j in range(n)] for i in range(n)];index=1
for k,m in enumerate(moduli):
 c=[v[k] for v in residues];g=[dot([x//w for x,w in zip(row,weights)],c)%m for row in R]
 for j in range(1,n):
  x,y=g[0],g[j]
  if y==0:continue
  u,v,d=egcd(x,y);assert d==gcd(x,y) and u*x+v*y==d
  a,b=R[0],R[j];R[0]=[u*p+v*q for p,q in zip(a,b)];R[j]=[-y//d*p+x//d*q for p,q in zip(a,b)];g[0],g[j]=d,0
 f=m//gcd(m,g[0]);index*=f;R[0]=[f*x for x in R[0]]
 R=[list(map(int,row)) for row in Matrix(R).lll(delta=F(3,4)).tolist()]
 print('basis',k,'index',index,'max',max(abs(x) for row in R for x in row),flush=True)
assert all(x%w==0 for row in R for x,w in zip(row,weights))
U=[[x//w for x,w in zip(row,weights)] for row in R]
assert abs(int(Matrix(U).det()))==index
assert all(dot(row,[c[k] for c in residues])%m==0 for row in U for k,m in enumerate(moduli))
print('cap',CAP,'types',[(t,r) for r,t,c in cs],'index',index,'moduli',moduli,'basis',R,flush=True)
# append to basis generator
# exact sphere machinery for a full-rank row lattice in any Euclidean dimension

def make_sphere(R):
 n=len(R); Gs=[];ds=[];mu=[]
 for b in R:
  w=list(map(F,b)); row=[]
  for v,d in zip(Gs,ds):
   t=dot(b,v)/d;row.append(t);w=[x-t*y for x,y in zip(w,v)]
  mu.append(row);Gs.append(w);ds.append(dot(w,w));assert ds[-1]>0
 Dens=[];mult=[];center=[];factors=[]
 for i in range(n):
  r=[mu[j][i] for j in range(i+1,n)];q=[v/ds[i] for v in Gs[i]];d=lcm(*(x.denominator for x in r+q));Dens.append(d);mult.append([int(x*d) for x in r]);center.append([int(x*d) for x in q]);factors.append(ds[i]/d**2)
 scale=lcm(*(x.denominator for x in factors));cost=[int(f*scale) for f in factors]
 cols=list(zip(*R));z=[0]*n
 def ball(radius2,cen,visit):
  global nodes,leaves
  centers=[dot(c,cen) for c in center]
  def rec(i,left):
   global nodes,leaves
   if i<0:
    leaves+=1;visit([dot(z,c) for c in cols]);return
   nodes+=1
   a=dot(mult[i],z[i+1:])-centers[i];d=isqrt(left//cost[i]);D=Dens[i]
   lo=-((d+a)//D);hi=(d-a)//D
   for w in range(lo,hi+1):z[i]=w;u=D*w+a;rec(i-1,left-cost[i]*u*u)
   z[i]=0
  rec(n-1,radius2*scale)
 return ball

def maxsq(t,h):
 q,r=divmod(t,h);return q*h*h+r*r

def slice_basis(R,j):
 T=[row[:] for row in R];n=len(T)
 if T[0][j]<0:T[0]=[-x for x in T[0]]
 for i in range(1,n):
  x,y=T[0][j],T[i][j]
  if y==0:continue
  # egcd assumes nonnegative arguments
  u,v,d=egcd(abs(x),abs(y));u*=1 if x>=0 else -1;v*=1 if y>=0 else -1
  assert d==gcd(x,y) and u*x+v*y==d
  a,b=T[0],T[i];T[0]=[u*p+v*q for p,q in zip(a,b)];T[i]=[-(y//d)*p+(x//d)*q for p,q in zip(a,b)]
 g=T[0][j];assert g>0 and all(row[j]==0 for row in T[1:]);assert g==gcd(*(row[j] for row in R))
 p=T[0][:j]+T[0][j+1:];S=[row[:j]+row[j+1:] for row in T[1:]]
 # LLL can be any exact basis change; verify unimodular equivalence.
 L=Matrix(S).lll(delta=F(3,4));U=L*Matrix(S).inv();assert all(x.q==1 for x in U) and abs(U.det())==1
 return g,p,[list(map(int,row)) for row in L.tolist()]

nodes=leaves=hits=rawhits=bad=0;seen=set();minl1=100000
# These leaf checks are necessary, not sufficient, for a mixed relation.
# Retain a separate raw count so cases excluded without previous results are visible.
def visit(v):
 global rawhits,hits,bad,minl1
 if not any(v):return
 p=N-sum(x for x in v if x>0);q=N+sum(x for x in v if x<0)
 if p<0 or q<0:return
 if next(x for x in v if x)<0:v=tuple(-x for x in v);p,q=q,p
 else:v=tuple(v)
 if v in seen:return
 seen.add(v);rawhits+=1;minl1=min(minl1,sum(map(abs,v)))
 u=[x//w for x,w in zip(v,weights)]
 assert all(x%w==0 for x,w in zip(v,weights))
 t=[sum(a*c[2][k] for a,c in zip(u,cs)) for k in range(J)]
 for k in range(3,J+1):
  assert t[k-1].denominator==1
  if t[k-1]>C(q,k) or t[k-1]<-C(p,k):bad+=1;return
 e_support=sum(bool(a) for a,(_,fam,_) in zip(u,cs) if fam=='E')
 d_min=sum(range(4,4+max(0,7-e_support)))
 if p+q<d_min:bad+=1;return
 e_cost=sum(abs(x) for x,(_,fam,_) in zip(v,cs) if fam=='E')
 if p+q+e_cost<171:bad+=1;return
 hits+=1;print('CANDIDATE',v,'L1',sum(map(abs,v)),flush=True)

lo=int(sys.argv[3]) if len(sys.argv)>3 else 0
hi=int(sys.argv[4]) if len(sys.argv)>4 else n
start=time.monotonic();
central=make_sphere(R)
if lo==0:central(2*maxsq(N,H),[0]*n,lambda v:visit(v) if max(map(abs,v))<=H else None)
print('central',nodes,leaves,'rawhits',rawhits,'hits',hits,'seconds',time.monotonic()-start,flush=True)
shifted=0
for j in range(lo,hi):
 g,p,S=slice_basis(R,j); ball=make_sphere(S)
 for x in range((H//g+1)*g,N+1,g):
  k=x//g; a=[k*t for t in p]
  def accept(y):
   v=[b+c for b,c in zip(a,y)];v.insert(j,x)
   if max(map(abs,v))<=x:visit(v)
  ball(maxsq(N-x,x)+maxsq(N,x),[-t for t in a],accept);shifted+=1
 print('coord',j,'step',g,'nodes',nodes,'leaves',leaves,'rawhits',rawhits,'hits',hits,'bad',bad,'secs',time.monotonic()-start,flush=True)
print('FINAL',CAP,H,'shifted',shifted,'nodes',nodes,'leaves',leaves,'rawhits',rawhits,'hits',hits,'bad',bad,'minl1',minl1,flush=True)
