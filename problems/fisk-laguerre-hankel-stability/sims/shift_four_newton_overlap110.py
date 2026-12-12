"""Exact Newton overlap calculus; symbolic overlap identities, no root estimates."""
from math import comb, factorial
from fractions import Fraction as F
import sympy as S

def rising(x,l):
    a=1
    for j in range(l): a*=x+j
    return a
def c(i,j,l):
    if not 0<=l<=min(i,j): return 0
    return comb(i,l)*comb(j,l)*factorial(l)*rising(i+j-l+1,l)
def zc(k,l):
    if not 0<=2*l<=k: return 0
    return F(4**(k-2*l)*factorial(2*l)*factorial(k)**2,
             factorial(l)**3*factorial(k-l)*factorial(k-2*l))
for i in range(31):
    for j in range(31):
        for l in range(min(i,j+1)+1):
            n=i+j-l+1
            assert c(i,j+1,l)==c(i,j,l)+(n*(n+1)-j*(j+1))*c(i,j,l-1)
for k in range(1,81):
    for l in range(k//2+1):
        a=b=0
        for i in range(l,k-l+1):
            j=k-i
            w=comb(2*i,i)*comb(2*j,j)*c(i,j,l)
            a+=w
            b+=i*j*w
        assert a==zc(k,l)
        assert 8*b-k*(k-1)*a==F(l*(k+1)*(k+2),l+1)*a
        assert k*k*a-4*b==F((k+1)*(k-2*l),2*(l+1))*a

z=S.symbols('z',real=True)
P=(1-z)**(-S.Rational(1,2))
C=(1-z)**S.Rational(1,2)
def eta(a):return z*S.diff(a,z)
Q=eta(P)
def star(a,b,l):
    return S.factor(4**l*S.diff(z**(2*l)*S.diff(a,z,l)*S.diff(b,z,l),z,l)/factorial(l))
def norm(x):return S.factor(S.powsimp(x,force=True))
ZZ=[star(P,P,j) for j in range(5)]
DD=[S.Integer(0)]+[star(C,C,j) for j in range(1,6)]
def G(r):
    a=sum(star(C,DD[j],r-j) for j in range(1,r+1))
    a+=sum(star(P,ZZ[j],r-1-j) for j in range(r))
    a+=4*sum(star(Q+eta(Q),DD[j],r-1-j)-star(Q,j*DD[j]+eta(DD[j]),r-1-j) for j in range(1,r))
    if r==1:a+=-2*P+C-4*Q
    if r==2:a+=4*eta(Q)
    return norm(a)
nums=[0,z**2,8*z*(2*z**3+3*z**2+6*z+1),
      72*z**2*(8*z**4+36*z**3+119*z**2+102*z+15),
      288*z**2*(128*z**6+1152*z**5+6120*z**4+11700*z**3+6615*z**2+882*z+3)]
for r,num in enumerate(nums,1):
    g=G(r)
    assert S.simplify(g*(1-z)**(3*r-S.Rational(3,2))-num)==0
    assert all(x>=0 for x in S.Poly(num,z).all_coeffs())
print('Newton multiplication recurrence, pair moments, five exact overlap diagonals PASS')
