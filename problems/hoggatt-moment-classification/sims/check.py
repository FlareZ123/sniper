from math import comb, factorial
from fractions import Fraction
import sympy as s

def H(n,k,d):
    z=Fraction(1)
    for j in range(d):
        z*=Fraction(factorial(n+j)*factorial(j),factorial(k+j)*factorial(n-k+j))
    return z

def C(n,k):return comb(n,k) if 0<=k<=n else 0
cnt=0
for d in range(1,8):
    for n in range(13):
        for k in range(n+1):
            v=H(n,k,d)
            assert s.Matrix(d,d,lambda i,j:C(n,k+i-j)).det()==v
            assert s.Matrix(d,d,lambda i,j:C(n+i,k+j)).det()==v
            cnt+=1
print('independent determinant comparisons:',cnt)
x=s.symbols('d')
A=[s.expand(sum(s.prod((x+i+j-1)/s.Integer(i+j-1) for i in range(1,k+1) for j in range(1,n-k+1)) for k in range(n+1))) for n in range(8)]
D=[s.factor(s.Matrix(m,m,lambda i,j:A[i+j+1]).det(method='domain-ge')) for m in range(1,5)]
P=x**9+18*x**8+83*x**7-214*x**6-2605*x**5-5602*x**4-1235*x**3-3490*x**2-10068*x-1080
assert s.expand(D[3]+x**4*(x-1)**3*(x+1)**3*(x+2)*P/74649600)==0
assert all(c>0 for c in s.Poly(P.subs(x,x+5),x).all_coeffs())
print('symbolic shifted determinant polynomial:',D[3])
for d,m,negative in [(3,6,-115894592),(4,5,-2220868988)]:
    B=[sum(H(n,k,d) for k in range(n+1)) for n in range(2*m)]
    seq=[s.Matrix(j,j,lambda a,b:B[a+b+1]).det() for j in range(1,m+1)]
    assert seq[-1]==negative and all(t>0 for t in seq[:-1])
    print('d=',d,'shifted leading minors',seq)
cases=tests=0
for p in range(2,7):
  for q in range(1,p):
    r=p-q
    for n in range(9):
      for k in range(n+1):
        if not (0<=q*(n+1)-p*k<=p):continue
        for d in range(1,6):
          R=Fraction(p**p,q**q*r**r)**d
          a=[H(n+i*p,k+i*q,d)/R**i/H(n,k,d) for i in range(11)]
          while a:
            assert all(t>=0 for t in a),(p,q,n,k,d)
            tests+=len(a)
            a=[u-v for u,v in zip(a,a[1:])]
          cases+=1
print('ray cases:',cases,'exact nonnegative finite differences:',tests)
