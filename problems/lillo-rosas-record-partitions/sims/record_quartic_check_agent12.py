import sys,math
import sympy as s
from functools import lru_cache
from fractions import Fraction as F
x=s.symbols('x')
def coeff(kind,k,r):
 if kind==2:
  d=r;return [2*(d+3),2*(d*d+d*k+3*d+6*k),(d+k)*(d*d+d*k+4*d+9*k+3),2*k*(d+k+1)*(2*d+2*k+1),k*(d+k)*(d+k+1)*(d+k+2)]
 if kind==0:return [(r+1)*(r+2),2*(r+1)*(4*k+r+2),4*k*k*r+12*k*k+4*k*r*r+8*k*r+12*k+r*r+3*r+2,4*k*(k+1)*(2*k+2*r+1),2*k*(k+1)*(k+r)*(k+r+1)]
 return [2*(r+1)*(r+2),2*(r+1)*(6*k+r+2),2*k*(2*k*r+7*k+2*r*r+2*r+5),2*k*(k+1)*(4*k+4*r+1),2*k*(k+1)*(k+r)*(k+r+1)]

@lru_cache(None)
def size(T):return 1+sum(size(t) for t in T)

def deleted(T):
 yield None
 for i,c in enumerate(T):
  for d in deleted(c):
   yield tuple(sorted(T[:i]+(() if d is None else (d,))+T[i+1:]))

@lru_cache(None)
def pgf_coeff(T):
 if T is None:return (F(1),)
 n=size(T);out=[F(0)]*(n+1)
 for V in deleted(T):
  for i,a in enumerate(pgf_coeff(V)):out[i+1]+=a/n
 return tuple(out)

def monic_pgf(T):return s.Poly(sum(s.Rational(a.numerator,a.denominator)*x**i for i,a in enumerate(pgf_coeff(T))),x).monic()

def path(n):
 T=()
 for _ in range(n-1):T=(T,)
 return T

def stem(T,k):
 for _ in range(k-1):T=(T,)
 return T

def make(kind,k,r):
 if kind==0:return stem(tuple(sorted((path(r),path(2)))),k)
 if kind==1:return stem(tuple(sorted((path(r),(),()))),k)
 return stem(tuple(sorted(((),stem(((),()),r)))),k)

def formula(kind,k,r):
 f=s.prod(x+i for i in range(k))
 if kind<=1:f*=s.prod(x+i for i in range(k+2,k+r))
 else:f*=s.prod(x+i for i in range(k+1,k+r))
 return s.Poly(f*s.Poly.from_list(coeff(kind,k,r),x).as_expr(),x).monic()

def check_formula():
 count=0
 for kind in range(3):
  for k in range(1,6):
   for r in range(1 if kind==2 else 2,7):
    assert monic_pgf(make(kind,k,r))==formula(kind,k,r),(kind,k,r)
    count+=1
 for k in range(1,7):
  for m in range(2,8):
   R=sum(math.comb(k+j-1,j)*x**(m-j) for j in range(m+1))
   assert monic_pgf(stem(((),)*m,k))==s.Poly(s.prod(x+i for i in range(k))*R,x).monic()
   assert s.expand(R.subs(x,x+1)-sum(math.comb(k+m,m-i)*x**i for i in range(m+1)))==0
   count+=1
 print('independent exact PGF formulas',count)

def check_survivors(path):
 rows=[];counts=[0]*3
 for line in open(path):
  kind,k,r=map(int,line.split());counts[kind]+=1
  p=s.Poly.from_list(coeff(kind,k,r),x)
  fs=s.factor_list(p)[1]
  if len(fs)==1 and fs[0][1]==1:continue
  rows.append((kind,k,r,tuple((tuple(f.monic().all_coeffs()),e) for f,e in fs)))
 assert counts==[273,234,135],counts
 expected={(1,3,11),(1,4,3),(1,20,34)}
 assert {row[:3] for row in rows}==expected,rows
 print('all reducible residuals',rows)
 from collections import Counter
 c=Counter(f for row in rows for f,e in row[3]);assert max(c.values())==1
 assert all(len(f)==3 for f in c)
 print('verified',sum(counts),'survivors; three reducible residuals, six distinct irreducible quadratics')
if __name__=='__main__':
 check_formula()
 if len(sys.argv)>1:check_survivors(sys.argv[1])
