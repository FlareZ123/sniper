"""Exact Schur/Giambelli verification and rational Hermitian obstruction."""
import sympy as s
from math import comb,factorial,prod
x=s.Symbol('x')
def rise(M,j):return prod(M+i for i in range(j))
def ell(M,a):return sum(comb(a,j)*rise(M,a-j)*x**j for j in range(a+1))
def rr(M,b):return sum(comb(b,j)*prod(M-1-i for i in range(b-j))*x**j for j in range(b+1))
def hook(M,a,b):return (ell(M,a+1)*rr(M,b)+x*ell(M,a)*s.diff(rr(M,b),x))/s.Integer((a+b+1)*factorial(a)*factorial(b))
def jacobi(m,n):
 M=m+n-1
 h=lambda j:sum(s.Rational(comb(M,j-i),factorial(i))*x**i for i in range(j+1) if j-i<=M) if j>=0 else 0
 return s.Matrix([[h(n+j-i) for j in range(m)] for i in range(m)]).det(method='domain-ge')
def check(m,n,exe=None):
 M=m+n-1;k=min(m,n);F=jacobi(m,n)
 G=s.Matrix([[hook(M,m-i-1,n-j-1) for j in range(k)] for i in range(k)]).det(method='domain-ge')
 assert s.expand(F-G)==0,(m,n)
 if exe:
  import subprocess
  out=subprocess.check_output([exe,str(m),str(n),'dump'],text=True).splitlines()
  p=s.Poly(F,x).monic()
  assert [int(p.nth(j)) for j in range(m*n+1)]==[int(v) for v in out[1:]]
def obstruction():
 m=n=6;M=m+n-1;z=10*s.I
 L=[s.cancel(ell(M,a+1).subs(x,z)/ell(M,a).subs(x,z)) for a in range(m)]
 H=[s.cancel(z*b*rr(M,b-1).subs(x,z)/rr(M,b).subs(x,z)) if b else 0 for b in range(n)]
 f=[s.conjugate(l)+h for l,h in zip(L,H)]
 A=s.Matrix([[(f[j]+s.conjugate(f[i]))/(i+j+1)/2 for j in range(m)] for i in range(m)]).applyfunc(s.expand)
 d=[s.cancel(A[:j,:j].det(method='domain-ge')) for j in range(1,7)]
 assert all(v>0 for v in d[:-1])
 assert d[-1]==-s.Rational(4524590975048595613606545038326434126945456833,2388542398452009812206460518492500412769108151930716160000)
 print('Exact negative Hermitian determinant:',d[-1])
if __name__=='__main__':
 import sys
 for m in range(1,6):
  for n in range(1,6):check(m,n,sys.argv[1] if len(sys.argv)>1 else None)
  print('Giambelli',m,'PASS',flush=True)
 obstruction()
