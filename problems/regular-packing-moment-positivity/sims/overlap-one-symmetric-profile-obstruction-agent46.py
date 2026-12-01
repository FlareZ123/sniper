"""Exact rational replay for the symmetric third-order step-weight obstruction."""
from fractions import Fraction
from math import comb, factorial

def values(n):
    N = 3*n+6
    def r(k):
        return min(n,max(0,(k-2)//3))
    T = sum(comb(N,a)*comb(N-a,b)*8**(r(a+b)-r(a))
            for a in range(N+1) for b in range(N-a+1))
    I = Fraction(T,3**N*factorial(N))
    return factorial(5*n+6)*I,30*factorial(3*n+4)*I

A,B = map(list,zip(*(values(n) for n in range(4))))
assert B == [1,Fraction(293875,118098),Fraction(112975,19683),
             Fraction(1140743680,100442349)]
assert B[0]*B[2]-B[1]**2 == Fraction(-6309786325,13947137604)
assert B[1]*B[3]-B[2]**2 == Fraction(-27776110238125,5931020266101)
# Product reduced modulo rho^2+rho+1, represented by (constant,rho).
def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1],
            a[0]*b[1]+a[1]*b[0]-a[1]*b[1])
p=mul((-3,-2),(Fraction(1,2),Fraction(-1,4)))
assert p == (-2,Fraction(-3,4))
assert Fraction(3,27)*(2*p[0]-p[1]) == Fraction(-13,36)
print("exact compact determinants and cyclotomic negative-mode coefficient verified")
