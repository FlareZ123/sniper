from fractions import Fraction as Q
from math import comb
import sympy as S
from two_row_fringe60 import H

def cert(s,b,c):
 n=b-c;ell=Q(comb(s+b,n-1),comb(s+b,b));D=Q(n*(n+1),(s+c)*(s+c+1));K=Q(b*s,s+b+1)
 return K*(D-ell*ell)<(1-ell)**2

def simple(s,b,c):
 n=b-c
 return (2*n<=b and n*(n+1)<=s+b+1) or (s+c-n>=0 and (s+c-n)**2>=b*n*(n+1))

def check():
 x,u,t=S.symbols('x u t');ncert=0;ident=0;norm=0;large=0;small=0
 for b in range(2,16):
  for s in range(b,2*b+1):
   for c in range(1,b):
    n=b-c;q=s-b
    if cert(s,b,c):
     ncert+=1
     f=S.Poly(sum(co*t**k for k,co in enumerate(H(s,b,c))),t)
     assert f.count_roots(-S.oo,0)==b and S.gcd(f,f.diff()).degree()==0
    if simple(s,b,c):
     assert cert(s,b,c);small+=1
    if b<=6 and s<=10:
     F=S.jacobi(b,0,q,2*u-1);R=(1-u)*u**c*S.jacobi(n-1,2,q+2*c,2*u-1)
     transformed=sum(co*(u-1)**k*u**(b-k) for k,co in enumerate(H(s,b,c)))
     assert S.expand(F+R-transformed)==0;ident+=1
     a=S.integrate(S.expand((q+1)*u**q*R**2),(u,0,1))
     assert a==S.Rational((q+1)*n*(n+1),(s+b+1)*(s+c)*(s+c+1));norm+=1
 for b in range(2,101):
  for s in (b,2*b,4*b,b*b):
   for c in range(1,b):
    if simple(s,b,c):
     assert cert(s,b,c);large+=1
 for b in range(2,10):
  for q in range(6):
   P=S.jacobi(b,0,q,x);K=sum(S.Rational(2*j+q+1,q+1)*S.jacobi(j,0,q,x)**2 for j in range(b))
   assert S.rem(S.Poly(K-S.Rational(b*(b+q),q+1)*P**2,x),S.Poly(S.diff(P,x),x)).is_zero
 print(ncert,'exact root certificates;',ident,'Jacobi identities;',norm,'norm identities;',small,'small and',large,'large simplified-bound checks; 48 kernel remainders')
if __name__=='__main__':check()
