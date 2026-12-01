"""Exact rational certificates for the threshold and monotonicity bounds."""
from fractions import Fraction as F

def log_interval(x, terms=64):
    x=F(x)
    assert x>1
    q=(x-1)/(x+1)
    lo=2*sum(q**(2*j+1)/F(2*j+1) for j in range(terms))
    hi=lo+2*q**(2*terms+1)/((2*terms+1)*(1-q*q))
    return lo,hi

a,b=log_interval(16)
c,d=log_interval(F(15,2))
assert 16*a*a>30*d*d, "r(17)<1"
a,b=log_interval(17)
c,d=log_interval(8)
assert 32*c*c>17*b*b, "r(18)>1"
a,b=log_interval(9)
assert F(4,5)*b<2, "continuous maximum occurs below 1/10"
a,b=log_interval(4)
assert F(4,5)*a>1, "strict positive-group monotonicity"
print("All four exact rational log comparisons passed.")
