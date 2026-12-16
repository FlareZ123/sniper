"""Exact arithmetic for the sparse-word four-local obstruction."""
from math import comb
from fractions import Fraction
N=510
A,B,D=2244,67,2245
assert A*A+B*B==D*D
assert 4*512**2*511==535822336
def f(d):
    j=d+1
    z=j*(N+1-j)
    return z*(10*(N+1)**2+13*z)
def w(d,k):
    return sum(comb(d,j)*A**(2*(d-j))*B**(2*j)
               for j in range(min(k,d)+1))*D**(2*(N-1-d))
w2=[w(d,2) for d in range(N)]
w1=[w(d,1) for d in range(N)]
S=sum(f(d)**2*w2[d] for d in range(N))
K=sum(f(d)*f(d+1)*w2[d] for d in range(N-1))
K1=sum(f(d)*f(d+1)*w1[d] for d in range(N-1))
r=Fraction(A*A*K+B*B*K1,D*D*S)
margin=4*(1-r)-Fraction(2*(A+B-D)**2,15*D*D)
assert margin < -Fraction(1,2000000)
assert margin+Fraction(30,10**9) < -Fraction(47,10**8)
print("PASS: sparse-word four-local obstruction, dimension 535822336, exact normalized Laplacian < -47/100000000")
