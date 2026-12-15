#!/usr/bin/env python3
"""Fixed-alphabet local five-site moment obstruction (all even n>=6)."""
from itertools import combinations,product
from math import gcd,isqrt,prod
import argparse,time,sys,subprocess
from pathlib import Path
import sympy as s
from sympy.polys.matrices import DomainMatrix
from sympy.polys.domains import ZZ
from functools import reduce
from verify_general_moments import strip_smooth
import verify_general_moments as gm
z=s.Symbol('z')

def rankmat(t,r):
 T=lambda x:s.Matrix([[x*z,-1],[x*(x-1)*z,-x]])
 def matprod(xs):return reduce(lambda a,b:a*b,xs,s.eye(2))
 rows=[]
 for ds in sorted((d for d in product(range(3),repeat=5) if sum(d)==2),key=lambda d:(d[-1]!=0,d)):
  if sum(ds)!=2:continue
  mats=[T(t-d) for d in ds];A=matprod(mats);B=s.zeros(2)
  for i,d in enumerate(ds):
   if d==2 and r==2:continue
   fac=[t*(t-1),(t+r)*(t-1),(t+r)*(t+r-1)][d]
   B+=z**(r*i)*fac*matprod(mats[:i]+[T(t-d+r)]+mats[i+1:])
  rows.append(list(A)+list(B))
 return s.Matrix(rows)

def strip_forbidden(p):
 # The order of z is nontrivial and coprime to 60; z and z^60-1 are units at any admissible root.
 F=s.Poly(z**60-1,z,domain=p.domain)
 p=p.exquo(s.Poly(z**min(m[0][0] for m in p.terms()),z,domain=p.domain))
 while True:
  h=s.gcd(p,F)
  if h.degree()<=0:break
  # In ZZ this gcd is monic, because F is monic.
  assert h.LC()==1
  p=p.exquo(h)
 return p

def prime_factors_small(x):
 # First reduce exact perfect powers, then trial divide bounded factors.
 # No probabilistic primality dependency.
 if x<=1:return []
 pp=s.perfect_power(x)
 if pp:
  a,b=map(int,pp);assert a**b==x;x=a
 if x>10**12:return None
 ans=[];d=2
 while d*d<=x:
  if x%d==0:
   ans.append(d)
   while x%d==0:x//=d
  d=3 if d==2 else d+2
 if x>1:ans.append(x)
 return ans

def powmod(a,n,g):
 R=s.Poly(1,z,domain=g.domain)
 while n:
  if n&1:R=(R*a).rem(g)
  a=(a*a).rem(g);n//=2
 return R

def no_admissible_roots(ps,q,E):
 # If any common root has degree d, its multiplicative order divides q^d-1.
 # Its order has only prime factors >E, so divides the E-rough part.
 gs=None
 for p in ps:
  p=s.Poly(p.as_expr(),z,modulus=q)
  if p.is_zero:continue
  gs=p if gs is None else s.gcd(gs,p)
  if gs.degree()==0:return True
 if gs is None:return False
 gs=strip_forbidden(gs.monic())
 if gs.degree()<=0:return True
 x=s.Poly(z,z,modulus=q).rem(gs)
 for d in range(1,gs.degree()+1):
  rough=strip_smooth(q**d-1,E)
  if rough==1:continue # a nontrivial order cannot divide 1
  if s.gcd(gs,powmod(x,rough,gs)-1).degree()>0:return False
 return True

def certify(t,r):
 E=6*(t-1);M=rankmat(t,r)
 D=DomainMatrix.from_Matrix(M).convert_to(ZZ.poly_ring(z));ps=[];g=0;qs=None
 from random import Random
 candidates=list(combinations(range(10),8))[:5]
 for j in range(10,15):
  for i in [0,2,4,6]:candidates.append(tuple(sorted(set(range(8))-{i}|{j})))
 rest=list(combinations(range(15),8));Random(123456).shuffle(rest)
 for idx in dict.fromkeys(rest[:60]+candidates):
  det=D.extract(list(idx),list(range(8))).det();p=s.Poly(D.domain.to_sympy(det),z,domain=ZZ)
  if p.is_zero:continue
  p=strip_forbidden(p);c,pp=p.primitive()
  if pp.degree()==0:
   g=gcd(g,strip_smooth(int(p.LC()),E))
   if g==1:return True,len(ps)+1
  if qs is None:
   for prev in ps:
    c0,p0=prev.primitive()
    if not p0.degree() or not pp.degree():continue
    res=gm.resultant(p0,pp)
    if not res:continue
    res=strip_smooth(res,E)*strip_smooth(int(c0),E)**pp.degree()*strip_smooth(int(c),E)**p0.degree()
    g=gcd(g,res)
    if g==1:return True,len(ps)+1
    qs=prime_factors_small(g)
    if qs is not None:break
  ps.append(p)
  if g and qs is None:qs=prime_factors_small(g)
  if qs is not None:
   qs=[q for q in qs if not no_admissible_roots(ps,q,E)]
   g=prod(qs)
   if g==1:return True,len(ps)

 return False,(len(ps),g)

if __name__=='__main__':
 a=argparse.ArgumentParser();a.add_argument('--min-k',type=int,default=4);a.add_argument('--max-k',type=int,default=10);a.add_argument('--min-r',type=int,default=2);a.add_argument('--max-r',type=int,default=1000);a.add_argument('--gmp',action='store_true');a=a.parse_args()
 if a.gmp:gm.GMP=subprocess.Popen([str(Path(__file__).with_name('resultant_gmp'))],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
 assert 4<=a.min_k<=a.max_k and 2<=a.min_r<=a.max_r
 gm.self_check()
 start=time.monotonic();passed=failed=0
 for k in range(a.min_k,a.max_k+1):
  for r in range(a.min_r,min(k,a.max_r)+1):
   tt=time.monotonic();ok,info=certify(k-1,r)
   passed+=ok;failed+=not ok;print('PASS' if ok else 'UNRESOLVED',k,r,info,'seconds',round(time.monotonic()-tt,3),flush=True)
 print('TOTAL',passed,'PASS',failed,'UNRESOLVED','seconds',round(time.monotonic()-start,3),flush=True)
 if gm.GMP is not None:
  gm.GMP.stdin.close();assert gm.GMP.wait()==0
 assert passed and not failed
