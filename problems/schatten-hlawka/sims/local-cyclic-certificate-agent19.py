#!/usr/bin/env python3
"""Exact local support certificate: rational function and interval Bernstein matrices."""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
from sympy.polys.fields import field
from sympy import QQ
D=1<<64
class I:
 __slots__=('l','h')
 def __init__(self,x=0,y=None,raw=False):
  if raw:self.l,self.h=x,y;return
  if isinstance(x,I):self.l,self.h=x.l,x.h;return
  x=F(x);y=x if y is None else F(y);self.l=x.numerator*D//x.denominator;self.h=-((-y.numerator*D)//y.denominator)
 def __add__(a,b):
  if not isinstance(b,I):b=I(b)
  return I(a.l+b.l,a.h+b.h,True)
 __radd__=__add__
 def __neg__(a):return I(-a.h,-a.l,True)
 def __sub__(a,b):return a+-I(b)
 def __rsub__(a,b):return I(b)+-a
 def __mul__(a,b):
  if not isinstance(b,I):b=I(b)
  v=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h);return I(min(v)//D,-((-max(v))//D),True)
 __rmul__=__mul__
 def inv(a):
  if a.l<=0<=a.h:raise ZeroDivisionError
  return I(D*D//a.h,-((-D*D)//a.l),True)
 def __truediv__(a,b):return a*I(b).inv()
 def __rtruediv__(a,b):return I(b)*a.inv()
 def __pow__(a,n):
  if n==0:return I(1)
  if n<0:return a.inv()**(-n)
  if n==2:
   v=(a.l*a.l,a.h*a.h);l=0 if a.l<=0<=a.h else min(v);return I(l//D,-((-max(v))//D),True)
  if n%2==0:return (a**(n//2))**2
  return a*(a**(n-1))
 def __repr__(a):return f'[{a.l/D:.7g},{a.h/D:.7g}]'


FF,k=field('k',QQ);Z=FF.zero;O=FF.one

def zero(n,m):return [[Z for j in range(m)] for i in range(n)]
def eye(n):return [[O if i==j else Z for j in range(n)] for i in range(n)]
def diag(d):return [[d[i] if i==j else Z for j in range(len(d))] for i in range(len(d))]
def tr(A):return [list(x) for x in zip(*A)]
def mm(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
def add(A,B):return [[x+y for x,y in zip(a,b)] for a,b in zip(A,B)]
def neg(A):return [[-x for x in row] for row in A]
def sub(A,B):return add(A,neg(B))
def sm(c,A):return [[c*x for x in row] for row in A]
def outer(a,b):return [[x*y for y in b] for x in a]
def trace(A):return sum(A[i][i] for i in range(len(A)))
def sym(a,b,n=3):return [[a if i==j else b for j in range(n)] for i in range(n)]
def block(A,B,C):return [a+b for a,b in zip(A,B)]+[a+b for a,b in zip(tr(B),C)]
def iszero(A):return all(x==0 for row in A for x in row)
def kstar(H):
 Q=zero(6,6)
 def ad(i,j,v):
  if i==j:Q[i][j]+=v
  else:Q[i][j]+=v/2;Q[j][i]+=v/2
 for j,(i,l) in enumerate([(1,2),(0,2),(0,1)]):ad(i,l,H[j][j]);ad(3+j,3+j,-H[j][j])
 for (i,j),(p,q) in [((0,1),(2,5)),((0,2),(1,4)),((1,2),(0,3))]:ad(i+3,j+3,2*H[i][j]);ad(p,q,-2*H[i][j])
 return Q
SV=[[FF(x)/4 for x in v] for v in [[1,1,1,2,-2,-2],[1,1,1,-2,2,-2],[1,1,1,-2,-2,2],[1,1,1,2,2,2]]]
SS=[outer(v,v) for v in SV];h0=60;h1=FF(91)/1000;gamma=FF(11)/10;eta=FF(1)/20000;emax=F(1,500)

def construct():
 k2=k*k;k4=k2*k2
 a=4*(k2+k+1)/(4*k2-2*k+1)
 b=4*(8*k**5-4*k4+2*k**3+7*k2-5*k+1)/((2*k+1)**3*(4*k2-2*k+1))
 g=-6*k*(k+1)*(2*k2+1)/((k-1)*(2*k+1)*(4*k2-2*k+1))
 h=-2*(4*k4+8*k**3+6*k2-k+1)/((k-1)*(2*k+1)*(4*k2-2*k+1))
 H=sym(h,g)
 r0=6*(k+1)*(4*k-1)*(5*k4+4*k**3+8*k2+1)**2/((k-1)*(2*k+1)**3*(4*k2-2*k+1))
 r1=-6*(k-1)*(2*k2+1)*(2*k2+2*k+1)**2/((2*k+1)*(4*k2-2*k+1))
 R=sym((r0+2*r1)/3,(r0-r1)/3);RI=sym((1/r0+2/r1)/3,(1/r0-1/r1)/3)
 A=sym(O,k2);B=sym(k2,k);W=A+B;V=neg(B)+A
 lam=-k*(2*k2-2*k+1)/(2*(k+1)*(k2+1));h2=-(2*h1*k2+2*h1-2*k**3+k2-k)/(4*k*(k2+1))
 s4=(1+2*k)**4/(27*((1-2*k)**4+2));F0=a/27+b*s4
 Q0=neg(kstar(H));Q0=sub(Q0,diag([O]*3+[Z]*3));Q0=add(Q0,sm(b,SS[3]))
 for S in SS[:3]:Q0=add(Q0,sm(a,S))
 assert iszero(mm(Q0,W)) and iszero(mm(tr(W),V)) and iszero(sub(mm(mm(tr(V),Q0),V),R)) and iszero(sub(mm(R,RI),eye(3)))
 # First-order perturbations at t=0,1. zeta=-60 z, with z=(1+t,1-2t,t-2)/3.
 def first(t):
  zz=[-FF(h0)*(1+t)/3,-FF(h0)*(1-2*t)/3,-FF(h0)*(t-2)/3]
  H1=diag([h1*x for x in zz])
  for i,j in [(0,1),(0,2),(1,2)]:H1[i][j]=H1[j][i]=h2*zz[3-i-j]
  Q1=neg(kstar(H1));Q1=sub(Q1,diag([lam*x for x in zz]+[Z]*3))
  for i in range(3):Q1=add(Q1,sm(zz[i],SS[i]))
  assert iszero(mm(mm(tr(W),Q1),W))
  E=mm(mm(tr(W),Q1),V);R1=mm(mm(tr(V),Q1),V)
  return zz,H1,E,R1
 z0,H10,E0,R10=first(0);z1,H11,E1,R11=first(1)
 L0=mm(E0,RI);L1=mm(E1,RI)
 S0=mm(L0,tr(E0));S1=sm(FF(1)/2,add(mm(L0,tr(E1)),mm(L1,tr(E0))));S2=mm(L1,tr(E1))
 Zs=[sum(x*x for x in z0),sum(x*y for x,y in zip(z0,z1)),sum(x*x for x in z1)]
 kap=trace(S0)/Zs[0]
 assert all(trace(S)==kap*zz for S,zz in zip([S0,S1,S2],Zs))
 def second(M):
  dd=[M[i][i] for i in range(3)];d2=[-(x-k4*sum(dd)/(1+2*k4))/(1-k4) for x in dd]
  Q2=diag([-x for x in d2]+[Z]*3)
  U=sub(mm(mm(tr(W),Q2),W),M);uu=[U[i][j] for i,j in [(0,1),(0,2),(1,2)]]
  d0=k*k*(k-1)**2;o0=-k*(k-1)**2*(k+1)
  hh=[(x-o0*sum(uu)/(d0+2*o0))/(d0-o0) for x in uu]
  H2=zero(3,3)
  for x,(i,j) in zip(hh,[(0,1),(0,2),(1,2)]):H2[i][j]=H2[j][i]=x
  Q2=sub(Q2,kstar(H2));assert iszero(sub(mm(mm(tr(W),Q2),W),M))
  E2=mm(mm(tr(W),Q2),V);R2=mm(mm(tr(V),Q2),V)
  return H2,E2,R2
 # Degree-two Bernstein coefficient matrices in t and e in [0,1] x [0,emax].
 qgrid=[];hgrid=[]
 for j,(S,H1,E,R1) in enumerate([(S0,H10,E0,R10),(S1,sm(FF(1)/2,add(H10,H11)),sm(FF(1)/2,add(E0,E1)),sm(FF(1)/2,add(R10,R11))),(S2,H11,E1,R11)]):
  M=add(sm(gamma,S),sm(eta*Zs[j],eye(3)));H2,E2,R2=second(M);qrow=[];hrow=[]
  ee=FF(1)/500
  for x,y in [(Z,Z),(ee/2,Z),(ee,ee**2)]:
   Ht=add(H,add(sm(x,H1),sm(y,H2)));Qt=block(M,add(E,sm(x,E2)),add(R,add(sm(x,R1),sm(y,R2))))
   assert iszero(sub(Ht,tr(Ht))) and iszero(sub(Qt,tr(Qt)))
   hrow.append(Ht);qrow.append(Qt)
  hgrid.append(hrow);qgrid.append(qrow)
 return [a,b,lam,F0,kap,r0,r1,h-g,h+2*g],qgrid,hgrid

# Convert rational functions of k to outward-rounded coefficients in x=(k-1/8)/(1/200).
# Numerator and denominator are normalized by the denominator value at k=1/8.
def shift(p):
 pp=p.to_dict();n=max((m[0] for m in pp),default=0);q=[F(0)]*(n+1);center=F(1,8);scale=F(1,200)
 for (j,),c in pp.items():
  c=F(int(c.numerator),int(c.denominator))
  for i in range(j+1):q[i]+=c*comb(j,i)*center**(j-i)*scale**i
 return q
@lru_cache(None)
def convert(r):
 if not hasattr(r,'numer'):r=FF(r)
 p=shift(r.numer);q=shift(r.denom);d=q[0];assert d!=0
 return tuple(I(x/d) for x in reversed(p)),tuple(I(x/d) for x in reversed(q))
def evalp(p,x):
 y=I()
 for c in p:y=y*x+c
 return y
def evalf(f,x):return evalp(f[0],x)/evalp(f[1],x)
def convertgrid(grid):return [[[[convert(v) for v in row] for row in A] for A in col] for col in grid]
def evalgrid(grid,x):return [[[[evalf(v,x) for v in row] for row in A] for A in col] for col in grid]

# Midpoint-minus-row-radius Sylvester criterion, all integer arithmetic.
def pd(A):
 n=len(A);M=[[0]*n for _ in range(n)];rad=[0]*n
 for i in range(n):
  for j in range(i,n):
   # The two entries denote the same exact number, so their intersection is valid.
   lo=max(A[i][j].l,A[j][i].l);hi=min(A[i][j].h,A[j][i].h);assert lo<=hi
   m=(lo+hi)//2;r=max(m-lo,hi-m);M[i][j]=M[j][i]=m;rad[i]+=r
   if i!=j:rad[j]+=r
 rho=max(rad)
 for i in range(n):M[i][i]-=rho
 prev=1
 for k in range(n):
  p=M[k][k]
  if p<=0:return False
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=M[i][j]*p-M[i][k]*M[k][j];assert z%prev==0;M[i][j]=z//prev
  prev=p
 return True

def avg(A,B):return [[I((x.l+y.l)//2,-((-(x.h+y.h))//2),True) for x,y in zip(a,b)] for a,b in zip(A,B)]
def split1(A,B,C):
 U=avg(A,B);V=avg(B,C);M=avg(U,V);return (A,U,M),(M,V,C)
def splitgrid(G,dim):
 if dim==1:
  G=[list(x) for x in zip(*G)]
 left=[[] for _ in range(3)];right=[[] for _ in range(3)]
 for j in range(3):
  a,b=split1(G[0][j],G[1][j],G[2][j])
  for i in range(3):left[i].append(a[i]);right[i].append(b[i])
 if dim==1:left=[list(x) for x in zip(*left)];right=[list(x) for x in zip(*right)]
 return left,right

def scalar_ok(scalars,x):
 a,b,lam,F0,kap,r0,r1,h1,h2=[evalf(f,x) for f in scalars]
 return a.l>0 and a.h<=I(F(5681,1000)).l and b.l>0 and lam.l>=I(-F(44,1000)).h and lam.h<=I(F(44,1000)).l and F0.h<=I(F(258,1000)).l and kap.h<=I(F(131,10000)).l and kap.l>=0 and min(r0.l,r1.l,h1.l,h2.l)>0

def verify_t_e(Q,H):
 stack=[(Q,H,0,0)];n=0;ok=0;depth=0
 while stack:
  q,h,dt,de=stack.pop();n+=1;depth=max(depth,dt+de)
  if all(pd(A) for row in q for A in row) and all(pd(A) for row in h for A in row):ok+=1;continue
  # Test the central point; if even it is not PD, k intervals need refinement.
  if dt+de>=12:return None
  dim=0 if dt<=de+2 else 1
  ql,qr=splitgrid(q,dim);hl,hr=splitgrid(h,dim)
  # If a corner coefficient is not PD, no t/e subdivision can fix that corner.
  if any(not pd(q[i][j]) or not pd(h[i][j]) for i,j in [(0,0),(0,2),(2,0),(2,2)]):return None
  stack.append((ql,hl,dt+(dim==0),de+(dim==1)));stack.append((qr,hr,dt+(dim==0),de+(dim==1)))
 assert n==2*ok-1
 return n,ok,depth

# Pure rational bounds for the objective remainder.
assert F(35,243)**3*F(20,19)**13 < F(1,5)**3
# trace(M)/Z2 <= (gamma*kappa+3eta)*h0^2; norm(d2)/Z2 <=53.
tracebound=(F(11,10)*F(131,10000)+3*F(1,20000))*h0*h0
assert tracebound*(1+2*F(13,100)**4)/(1-F(13,100)**4)<53
Y2=(F(44,1000)*h0+emax*53)**2
Ymax=F(44,1000)*h0*F(2,3)+emax*53*F(2,3)
assert Ymax*emax<F(1,20)
Lmax=F(96,5)
assert tracebound/3+F(2,9)*Y2+F(14,81)*emax*Ymax*Y2+F(1,5)*emax**2*Ymax**2*Y2<Lmax
Rmax=F(2,3)*F(5681,1000)-F(4,27)*h0+emax*40*F(2,3)+h0*emax**3*F(5,6)*F(4,9)
assert Rmax < -F(126,25)
q=emax**2*F(2,3)*Lmax
assert -F(126,25)+F(258,1000)*Lmax*(1+q/3+q*q/27)<0

if __name__=='__main__':
 scalars,Q,H=construct();print('symbolic identities PASS',flush=True)
 scalars=[convert(x) for x in scalars];Q=convertgrid(Q);H=convertgrid(H);print('rational polynomials converted',convert.cache_info(),flush=True)
 stack=[(F(-1),F(1),0)];nodes=0;ok=0;te=0;td=0;kd=0
 while stack:
  l,h,d=stack.pop();nodes+=1;kd=max(kd,d);x=I(l,h);r=None
  if scalar_ok(scalars,x):r=verify_t_e(evalgrid(Q,x),evalgrid(H,x))
  if r is not None:ok+=1;te+=r[1];td=max(td,r[2])
  else:
   assert d<22,(l,h,d)
   m=(l+h)/2;stack.append((l,m,d+1));stack.append((m,h,d+1))
  if nodes%100==0:print(nodes,ok,te,kd,td,flush=True)
 assert nodes==2*ok-1
 print('PASS local field',nodes,'k cells',ok,'total t/e cells',te,'k depth',kd,'t/e depth',td,flush=True)
