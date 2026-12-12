#!/usr/bin/env python3
"""Independent exact verifier for A80's quotient-eleven split-factor certificates.
No row-generation or lattice reduction is needed. SymPy proposes resultants;
fixed-degree integer Bareiss interpolation verifies each identity independently.
"""
from fractions import Fraction as F
from pathlib import Path
from functools import lru_cache
import gzip, json, sys
import sympy as sp
from sympy.polys.rings import ring
from sympy import QQ
R,a=ring('a',QQ)
q=a-1; R11=sum(a**i for i in range(11)); R10=sum(a**i for i in range(10)); R9=sum(a**i for i in range(9))
M=(q,R11,R10,R10)
gs=([R(-10),R(-1),R.one],[sum(F(i+1,11)*a**i for i in range(10)),R.one], [R.zero,R.one],[R9,R.one])
A,K=sp.symbols('A K')

def isloc11(x):
 d=x.denominator
 while d%11==0:d//=11
 return d==1

def member(row,M,f,h,local=False):
 deg=len(f)-1; j=0;p=list(row)
 while p:
  while p and not p[-1]:p.pop()
  if not p:break
  n=len(p)-1;quot=[R.zero]*max(0,n-deg+1)
  for i in range(n,deg-1,-1):
   c=p[i];quot[i-deg]=c
   if c:
    for l,v in enumerate(f):p[i-deg+l]=p[i-deg+l]-c*v
  for v in p[:deg]:
   if v:
    u,r=v.div(M**max(h-j,0));assert not r
    assert all(isloc11(c) if local else c.denominator==1 for c in u.values())
  p=quot;j+=1

@lru_cache(None)
def floor_power(S,e):
 assert e>0
 n=2**(S*e.numerator);z=int(sp.integer_nthroot(n,e.denominator)[0]);assert z**e.denominator<=n<(z+1)**e.denominator
 return z

def height(H,b,g,hs,low,up,S):
 h,m,u,v=hs;T=h+(2+b)*m+b*u+(1+b)*v
 loss=2**max(h,u,v)*5**max(u,v) if h and (u or v) else 1
 C=F(100,99)**(h+m+v)*loss*low**(-m-u-v)
 terms=[(T-i[0]-g*j,C*abs(int(c))*up**j) for j,v in enumerate(H) for i,c in v.items() if c]
 assert terms and all(e>0 for e,c in terms)
 assert sum(c/floor_power(S,e) for e,c in terms)<1

def strip_row(row):
 f=sp.Poly(sum(int(c)*A**i[0]*K**j for j,v in enumerate(row) for i,c in v.items()),A,K,domain=sp.ZZ).primitive()[1]
 for h in [A,A-1,K,A*K-1,1+A*(A-1)*K]:
  g=sp.Poly(h,A,K,domain=sp.ZZ)
  while True:
   v,r=f.div(g)
   if not r.is_zero:break
   f=v
 assert f.degree(K)>0
 return f

def det(M):
 M=[r[:] for r in M];n=len(M);sgn=1;prev=1
 for k in range(n-1):
  if M[k][k]==0:
   j=next((j for j in range(k+1,n) if M[j][k]),None)
   if j is None:return 0
   M[k],M[j]=M[j],M[k];sgn=-sgn
  pivot=M[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z=M[i][j]*pivot-M[i][k]*M[k][j];M[i][j],rem=divmod(z,prev);assert rem==0
   M[i][k]=0
  prev=pivot
 return sgn*M[-1][-1]

def verify_resultant(f,g,res,S):
 n,m=f.degree(K),g.degree(K);N=m*f.degree(A)+n*g.degree(A)
 fcs=[sp.Poly(f.as_expr().coeff(K,j),A,domain=sp.ZZ) for j in range(n,-1,-1)]
 gcs=[sp.Poly(g.as_expr().coeff(K,j),A,domain=sp.ZZ) for j in range(m,-1,-1)]
 p=sp.Poly(res,A,domain=sp.ZZ);assert not p.is_zero and p.degree()<=N
 sgn=None
 for a in range(N+1):
  F=[int(v.eval(a)) for v in fcs];G=[int(v.eval(a)) for v in gcs]
  Mat=[[0]*i+F+[0]*(m-1-i) for i in range(m)]+[[0]*i+G+[0]*(n-1-i) for i in range(n)]
  z=det(Mat);r=int(p.eval(a))
  if sgn is None and r:
   assert z in (r,-r);sgn=z//r
  assert z==(sgn or 1)*r
 assert sgn is not None
 p=p.primitive()[1]
 for h in [A,A-1]:
  g=sp.Poly(h,A,domain=sp.ZZ)
  while True:
   v,r=p.div(g)
   if not r.is_zero:break
   p=v
 cs=list(map(int,p.all_coeffs()));n=len(cs)-1;X=2**S
 assert abs(cs[0])*X**n>sum(abs(c)*X**(n-i) for i,c in enumerate(cs[1:],1))
 return N+1,n

def main(path):
 with gzip.open(path,'rt') as f:cert=json.load(f)
 S=cert['cutoff_bits'];den=cert['denominator'];assert S==56 and den==120
 prev=60;checks=0;number=0
 for rec in cert['intervals']:
  lo,hi=rec['lo'],rec['hi'];assert prev==lo<hi<=200;prev=hi
  b,g=F(lo,den),F(hi,den);low=F(9,10) if lo==60 else F(1);up=F(11,10) if hi==200 else F(1)
  assert len(rec['rows'])==2;polys=[]
  for row in rec['rows']:
   hs=row['hs'];assert len(hs)==4 and all(type(h)==int and h>=0 for h in hs)
   assert all(type(c)==int for v in row['H'] for c in v)
   H=[sum((c*a**i for i,c in enumerate(v)),R.zero) for v in row['H']]
   for M0,g0,h,z in zip(M,gs,hs,range(4)):
    if h:member(H,M0,g0,h,z==1)
   height(H,b,g,hs,low,up,S);polys.append(strip_row(H))
  f,g=polys;res=sp.resultant(f.as_expr(),g.as_expr(),K);n,deg=verify_resultant(f,g,res,S)
  checks+=n;number+=1;print(lo,hi,n,deg,flush=True)
 assert prev==200 and number==30 and checks==2211
 print('VERIFIED',number,checks)
if __name__=='__main__':main(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('quotient_eleven56_certificate.json.gz'))
