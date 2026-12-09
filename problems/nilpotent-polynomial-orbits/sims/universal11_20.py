#!/usr/bin/env python3
"""Universal t=11 large-base exclusion. A13's exact row generator is only
used to propose and certify rows. Independent Sylvester determinant replay
checks the resultant as a polynomial, with no factorization or root oracle.
"""
from fractions import Fraction as F
from itertools import combinations
import sympy as sp
import repunit_symbolic13 as src
from gen_review20 import quotients
A,K=sp.symbols('A K')

def expr(row):
 return sum(int(c)*A**i[0]*K**j for j,v in enumerate(row) for i,c in v.items())

def params(i):
 if i==14:return 7,(3,2,1),F(7,3),F(7,3),F(9,10),F(11,10)
 d,*hs=src.TABLE11[i];b=F(6+i,12);g=b+F(1,12)
 return d,tuple(hs),b,g,F(9,10) if i==0 else F(1),F(11,10) if i==13 else F(1)

def rows(i,S):
 d,hs,b,g,low,up=params(i);h,m,l=hs
 T=h+(2+b)*m+(1+2*b)*l;C=F(100,99)**sum(hs)*10**max(h,l)*low**(-m-2*l);good=[]
 for r in src.reduce(src.base(11,d,hs),g):
  gap=T-src.wd(r,g)[0]
  if gap<=0:continue
  p=src.certify(11,r,hs);L=sum(sum(abs(int(c)) for c in v.values())*up**j for j,v in enumerate(p));N=L*C
  if 3**(S*gap.numerator)*N.denominator**gap.denominator>N.numerator**gap.denominator:
   good.append((expr(p),sp.Poly(expr(src.primitive(p)),A,K,domain=sp.QQ)))
 return good

def strip(P):
 # These factors cannot vanish for |a|>=243 and k!=0.
 for f in (sp.Poly(A-1,A,K,domain=sp.QQ),sp.Poly(K,A,K,domain=sp.QQ)):
  while True:
   q,r=P.div(f)
   if not r.is_zero:break
   P=q
 assert all(c.q==1 for c in P.coeffs())
 return P

def rootbound(R,S):
 p=sp.Poly(R,A,domain=sp.QQ).clear_denoms()[1].primitive()[1]
 n=p.degree();X=3**S
 # For |a|>=X: |leading|*|a|^n dominates sum of lower terms.
 coeff=[int(p.nth(i)) for i in range(n+1)]
 assert coeff[-1]!=0
 return abs(coeff[-1])*X**n>sum(abs(c)*X**i for i,c in enumerate(coeff[:-1])),n

def det(M):
 # Integer Bareiss elimination, pivot rows allowed; exact quotients checked.
 n=len(M);M=[r[:] for r in M];prev=1;sgn=1
 for k in range(n-1):
  p=next((i for i in range(k,n) if M[i][k]),None)
  if p is None:return 0
  if p!=k:M[p],M[k]=M[k],M[p];sgn=-sgn
  piv=M[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    z,rem=divmod(piv*M[i][j]-M[i][k]*M[k][j],prev)
    assert rem==0
    M[i][j]=z
   M[i][k]=0
  prev=piv
 return sgn*M[-1][-1]

def coeffs(P):
 z=sp.Poly(P.as_expr(),K,domain=sp.ZZ.poly_ring(A))
 return [[int(c) for c in sp.Poly(v,A,domain=sp.ZZ).all_coeffs()] for v in z.all_coeffs()]

def horner(p,a):
 z=0
 for c in p:z=z*a+c
 return z

def verify_resultant(f,g,R):
 # Fixed-degree Sylvester matrices are essential at specializations where
 # a leading coefficient vanishes. The degree bound comes from determinant
 # multilinearity; checking bound+1 distinct integer points proves identity.
 F,G=coeffs(f),coeffs(g);m=len(F)-1;n=len(G)-1
 bound=n*max(len(v)-1 for v in F)+m*max(len(v)-1 for v in G)
 rr=[int(c) for c in sp.Poly(R,A,domain=sp.ZZ).all_coeffs()]
 assert len(rr)-1<=bound and m>0 and n>0
 for a in range(-(bound//2),bound-(bound//2)+1):
  ff=[horner(v,a) for v in F];gg=[horner(v,a) for v in G]
  matrix=[[0]*i+ff+[0]*(n-1-i) for i in range(n)]
  matrix += [[0]*i+gg+[0]*(m-1-i) for i in range(m)]
  assert det(matrix)==horner(rr,a), (a,m,n)
 return bound+1

def run(i,S=94):
 data=rows(i,S);ps=[strip(p) for _,p in data];assert len(ps)>=2
 for j,k in combinations(range(len(ps)),2):
  f,g=ps[j],ps[k]
  R=sp.resultant(f.as_expr(),g.as_expr(),K)
  if R==0:continue
  ok,n=rootbound(R,S)
  if not ok:continue
  # Separate membership reconstruction for selected original, unstripped Hs.
  for row in (j,k):
   for family,e in enumerate(params(i)[1]):
    if e:quotients(data[row][0],family,e)
  checks=verify_resultant(f,g,R)
  print(i,'rows',len(ps),'pair',j,k,'resultant deg',n,'evaluations',checks,'bound PASS',flush=True)
  return
 raise AssertionError((i,S,'no pair with root bound'))

def multiple3(i):
 data=rows(i,72)
 polys=[[(ii,jj,int(c)) for (ii,jj),c in p.terms()] for _,p in data]
 for mod in (3,9):
  roots=[(a,k) for a in range(0,mod,3) for k in range(mod) if k%3 and
         all(sum(c*pow(a,ii,mod)*pow(k,jj,mod) for ii,jj,c in p)%mod==0 for p in polys)]
  if not roots:
   print('multiple3',i,'mod',mod,'PASS',flush=True)
   return
 raise AssertionError((i,'multiple3 residues remain'))

if __name__=='__main__':
 import sys
 start=int(sys.argv[1]) if len(sys.argv)>1 else 0;end=int(sys.argv[2]) if len(sys.argv)>2 else 15
 for i in range(start,end):
  run(i)
  if i<14:multiple3(i)
 print('UNIVERSAL PASS',start,end)
