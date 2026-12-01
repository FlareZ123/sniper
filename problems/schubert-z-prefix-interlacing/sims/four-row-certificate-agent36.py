#!/usr/bin/env python3
"""All 18 gap regimes for four nonempty rows; exact SymPy + GMP certificate."""
import sympy as s
from itertools import product,combinations_with_replacement
from math import comb,factorial
from functools import lru_cache
import sys,subprocess
r=4;u,n,X,n0=s.symbols('u n X n0');gaps=s.symbols('g1:5');params=(n0,)+gaps
P=lambda x:s.Poly(x,*params,domain='QQ')
L=factorial(r)
@lru_cache(None)
def R(j):
 return sum((-1)**k*comb(j,2*k)*comb(2*k,k)//(k+1)*u**(j-2*k) for k in range(j//2+1))
def coeffs():
 H=[s.Integer(1)]
 for l in range(1,r):H.append(H[-1]*(n-l)*(X+4))
 A=[s.Integer(1),s.Integer(0),-(n+2)]
 B=[s.Integer(0),s.Integer(1),(2*n+1)*u]
 for j in range(3,r+1):
  for W in (A,B):W.append(s.expand((2*n-2*j+5)*u*W[-1]-(n-j+4)*(n-j+2)*(X+4)*W[-2]))
 def parity(f,odd):
  p=s.Poly(s.expand(f),u);out=0
  for (deg,),c in p.terms():
   if c:
    assert deg%2==odd
    out+=c*X**((deg-odd)//2)
  return s.expand(out)
 DK={}
 for mask in range(1<<r):
  D=H[r-1];K=s.Integer(0);sub=mask
  while sub:
   Z=[i+1 for i in range(r) if sub>>i&1];j=Z[-1];rs=(-1)**len(Z)
   for v,w in zip([0]+Z,Z):rs*=R(w-v)
   mul=s.prod((n-l)*(X+4) for l in range(max(1,j),r))
   D+=mul*parity(rs*A[j],0)
   K-=mul*parity(rs*B[j],1)
   sub=(sub-1)&mask
  DK[mask]=(s.expand(D),s.expand(K))
 return DK
DK=coeffs()
@lru_cache(None)
def paths(n,h=0):
 if n==0:return [()] if h==0 else []
 return [(hh,)+p for hh in (h-1,h,h+1) if 0<=hh<=n-1 for p in paths(n-1,hh)]
def positive(p):return all(v>=0 for v in p.coeffs()) and p.coeff_monomial((0,)*len(params))>0
def conv(A,B):
 out=[P(0) for i in range(len(A)+len(B)-1)]
 for i,a in enumerate(A):
  for j,b in enumerate(B):out[i+j]+=a*b
 return out
def shift(A,h):return [sum((A[i]*comb(i,j)*h**(i-j) for i in range(j,len(A))),P(0)) for j in range(len(A))]
def bernstein(A,h):
 d=len(A)-1
 return [sum((A[i]*h**i*comb(d-i,j-i) for i in range(j+1)),P(0)) for j in range(d+1)]
def packed(V,g):
 deg=len(V)-1;G=g*L
 assert all(x.q==1 for x in G.coeffs()) and all(x.q==1 for v in V for x in v.coeffs())
 dims=[1+max(max(0,v.degree(x))+i*max(0,G.degree(x)) for i,v in enumerate(V)) for x in params]
 norm=lambda p:sum(abs(int(x)) for x in p.coeffs())
 gn=norm(G)
 bound=max(sum(norm(V[i])*gn**i*L**(deg-i)*comb(deg-i,j-i) for i in range(j+1)) for j in range(deg+1))
 bytes=(int(bound).bit_length()+8)//8
 def terms(p):return str(len(p.terms()))+'\n'+'\n'.join(' '.join(map(str,(*m,int(v)))) for m,v in p.terms())+'\n'
 data=f'{len(params)} {deg} {bytes} {L}\n'+' '.join(map(str,dims))+'\n'+terms(G)+''.join(terms(v) for v in V)
 result=subprocess.run([sys.argv[1]],input=data,text=True,capture_output=True)
 print(result.stderr,result.stdout,flush=True)
 assert result.returncode==0
regimes=[v for v in product(*(range(j) for j in range(1,r+1))) if v[-1]>0]
for regime in sorted(regimes,reverse=True):
 print('regime',regime,flush=True)
 gs=[s.Integer(v)+gaps[j] if v==j else s.Integer(v) for j,v in enumerate(regime)]
 cnt=[]
 for m in range(1<<r):
  rows=[j for j in range(r) if m>>j&1];out=0
  for segs in combinations_with_replacement(range(r),len(rows)):
   if any(j>k for j,k in zip(rows,segs)):continue
   val=s.Integer(1)
   for j in range(r):
    z=segs.count(j)
    if z:val*=s.prod(gs[j]-i for i in range(z))/factorial(z)
   out+=val
  cnt.append(P(out))
 def gam(n):
  out=[P(0) for i in range(n//2+1)]
  for p in paths(n):
   up=sum(b>a for a,b in zip((0,)+p,p));m=sum(1<<i for i in range(n-1) if p[i]>0)
   sub=m;out[up]+=cnt[0]
   while sub:out[up]+=cnt[sub];sub=(sub-1)&m
  return out
 _,A,B=gam(4);_,C,D=gam(5);l=C-A;m=D-B
 assert all(positive(p) for p in (l,m,A*m*l-B*l*l-m*m))
 dks=[]
 for offset in (r+1,r+2):
  co=[[P(0) for i in range(r)] for j in range(2)]
  for m in DK:
   for j in range(2):
    ex=s.Poly(DK[m][j].subs(n,n0+offset),X)
    for i in range(r):co[j][i]+=cnt[m]*P(ex.nth(i))*L
  dks.append(co)
 D,K=dks[0];Dp,Kp=dks[1];N=P(n0+r+1)
 dd=conv(D,Dp);kk=conv(K,[(2*N+3)*d-(N+3)*k for d,k in zip(Dp,Kp)])
 V=[4*N*x for x in dd]+[P(0)]
 for i in range(len(dd)):V[i+1]-=kk[i]-N*dd[i]
 for h in (1,2,3,4,8,16):
  ds=bernstein(D,h);ss=shift(D,h)
  if all(all(v>=0 for v in p.coeffs()) for p in ss+ds) and positive(ds[0]) and positive(ds[-1]):break
 else:raise AssertionError('D positivity failed')
 print('D all X via split',h,flush=True)
 gS=P((n0+r+1)*(n0+r)/2)+sum((cnt[m]*(m&-m).bit_length()*(N-m.bit_length()) for m in range(1,1<<r)),P(0))
 assert all(positive(p) for p in bernstein(V,4))
 packed(shift(V,4),gS)
 print('REGIME PASS',regime,flush=True)
print('ALL 18 REGIMES PASS')
