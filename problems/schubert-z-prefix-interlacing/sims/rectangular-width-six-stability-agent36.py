#!/usr/bin/env python3
"""Exact symbolic certificates for arbitrary top width and rectangular tails c=3..6."""
import sympy as s
from functools import lru_cache
from collections import defaultdict
from math import factorial, comb
from fractions import Fraction
import sys
n,b,k,x,N=s.symbols('n b k x N')
@lru_cache(None)
def pp(c):
 return s.Poly(sum(s.factorial(c)/s.factorial(j)*s.rf(n+1,j)*s.rf(k,j)*s.rf(k+j+2,c-j) for j in range(c+1))+b*s.rf(n+1,c-1)*(2*k+c)*s.rf(k,c),k).as_expr().expand()
def symbol(f):
 f=s.Poly(f,k);return s.expand(sum(coef*sum(s.functions.combinatorial.numbers.stirling(j,l,kind=2)*x**l for l in range(j+1)) for (j,),coef in f.terms()))
def check(c,cut):
 p=pp(c);r=s.cancel(p+(n+1)*(p.subs(n,n+1)-p)/(2*k));P=symbol(p);Q=symbol(r.subs(k,k+1));H=Q-P
 p1=(2*k+c)*s.rf(k,c);r1=s.cancel(p1*(1+s.Rational(c-1,2)/k));L=s.Poly(symbol(p1),x);M=s.Poly(symbol(r1.subs(k,k+1))-L.as_expr(),x)
 assert L.degree()==c+1 and M.degree()==c and L.LC()>0 and M.LC()>0
 u,v=L,M
 while v.degree()>0:
  w=-u.rem(v);assert w.degree()==v.degree()-1 and w.LC()>0;u,v=v,w
 print('c',c,'leading-b signed PRS PASS',flush=True)
 counts=[]
 for kind,J in [('disc',s.diff(P,x)),('res',H)]:
  R=s.resultant(P,J,x)
  if kind=='disc': denom=b*s.prod((n+j)**j for j in range(1,c))
  else: denom=b*(n+1)*s.prod((n+j)**(j-1) for j in range(2,c))
  rp=s.Poly(s.cancel(R/denom),n,b);assert rp.domain.is_ZZ
  if rp.LC()<0:rp=-rp
  rp=rp.primitive()[1]
  pol=s.Poly(rp.as_expr().subs(n,N+cut),N,b)
  assert min(pol.coeffs())>0 and pol.coeff_monomial(1)>0
  counts.append(len(pol.terms()))
  rb=s.Poly(s.resultant(P.subs(b,0),J.subs(b,0),x),n)
  if rb.LC()<0:rb=-rb
  assert min(rb.coeffs())>=0 and rb.TC()>0
  print('c',c,kind,'cut',cut,'terms',len(pol.terms()),'and b=0 PASS',flush=True)
 assert counts=={3:[105,112],4:[234,252],5:[440,473],6:[741,793]}[c]
 u=s.symbols('u');X=s.symbols('X')
 def S(m):
  return s.Poly(sum((-1)**j*s.Rational(factorial(m),factorial(c)*factorial(m-2*j)*factorial(j)*factorial(j+c+1))*p.subs({n:m,k:j})*u**(m-2*j) for j in range(m//2+1)),u)
 for m in range(1,cut):
  U,V=S(m),S(m+1);w,v=s.Poly(V.subs(b,0),u),s.Poly(U.subs(b,0),u)
  assert w.LC()>0 and v.LC()>0
  while v.degree()>0:
   t=-w.rem(v);assert t.degree()==v.degree()-1 and t.LC()>0;w,v=v,t
  E,O=(U,V) if m%2==0 else (V,U)
  E=s.Poly(sum(co*X**(i//2) for (i,),co in E.terms()),X);O=s.Poly(sum(co*X**((i-1)//2) for (i,),co in O.terms()),X)
  R=s.Poly(s.resultant(E,O,X),b);assert R.TC()!=0
  if R.TC()<0:R=-R
  assert R.count_roots(0,s.oo)==0
  const=s.Poly(E.TC(),b);assert const.TC()!=0 and const.count_roots(0,s.oo)==0
  print('finite n',m,'resultant deg',R.degree(),'Sturm PASS',flush=True)
 print('ALL PASS c',c,flush=True)
def dp_check(widths):
 count=0
 for m in range(1,21):
  dp={(0,0,0,0):1}
  for i in range(1,m+1):
   nd=defaultdict(int)
   for (h,j,l,e),v in dp.items():
    for d in (-1,0,1):
     g=h+d
     if 0<=g<=m-i:nd[g,j+(d==1),l+(i<m and g>0),int(d==1) if i==1 else e]+=v
   dp=nd
  for c in widths:
   p=pp(c);D=defaultdict(lambda:[0,0])
   for (h,j,l,e),v in dp.items():D[j][0]+=v*comb(l+c,c);D[j][1]+=v*e*comb(l+c-1,c)
   for j in range(m//2+1):
    q=p.subs({n:m,k:j});r=Fraction(factorial(m),factorial(c)*factorial(m-2*j)*factorial(j)*factorial(j+c+1))
    assert D[j]==[r*q.subs(b,0),r*s.diff(q,b)],(m,c,j);count+=1
 print('PASS',count,'independent affine-width coefficients')
if __name__=='__main__':
 cuts={3:3,4:5,5:7,6:10}
 widths=[int(sys.argv[1])] if len(sys.argv)>1 else list(cuts)
 for c in widths:check(c,cuts[c])
 dp_check(widths)
