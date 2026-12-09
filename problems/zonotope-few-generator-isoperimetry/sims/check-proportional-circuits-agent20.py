"""Exact rational certificate for regular 3-vs-5 circuit separation at k/n=1/2."""
from fractions import Fraction as F
from math import isqrt, comb, factorial

S = 10**8
def sqrt_bounds(x):
    x = F(x)
    a = isqrt(x.numerator * S * S // x.denominator)
    return F(a, S), F(a+1, S)

def exp_bounds(x):
    assert 0 <= x <= 1
    lo = sum(x**j / F(factorial(j)) for j in range(13))
    hi = lo + x**13 / F(factorial(13)) / (1-x/14)
    return lo, hi

l6,h6 = sqrt_bounds(6)
l3,h3 = sqrt_bounds(3)
l2,h2 = sqrt_bounds(2)
def derivative_bounds(t):
    # Derivative numerator of G_3, after factoring positive exponential.
    lo = hi = -F(4,3)*t
    for a,(l,h) in [(1-F(4,3)*t*t,(l6,h6)),
                    (2*t-F(4,3)*t**3,(l3,h3))]:
        lo += min(a*l,a*h)
        hi += max(a*l,a*h)
    return lo,hi

a,b = F(904,1000),F(905,1000)
assert derivative_bounds(a)[0] > 0
assert derivative_bounds(b)[1] < 0
_,eh = exp_bounds((3-F(8,3)*a*a)/4)
upper = h2*eh*(1+h6*b+h3*b*b)/8
assert upper < F(1007,1000)

t = F(47,50)
el,_ = exp_bounds((5-F(24,5)*t*t)/4)
lower = l2*el*sum(comb(5,j)*sqrt_bounds(1-F(j,5))[0]*t**j
                  for j in range(5))/32
assert lower > F(1017,1000)
print("PASS: optimized G3 < 1007/1000; trial G5 > 1017/1000")
