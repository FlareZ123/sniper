"""Exact rational certificate for two-equal-gradient theorem, q=log_2(3)."""
from fractions import Fraction as F

D = 10**6

def power_bracket(x, a, b):
    """Return rational lower/upper grid brackets of x**(a/b), 0<=x<=1."""
    assert 0 <= x <= 1 and a > 0 and b > 0
    target = x.numerator**a * D**b
    den = x.denominator**a
    lo, hi = 0, D+1
    while hi-lo>1:
        m=(lo+hi)//2
        if m**b*den <= target:
            lo=m
        else:
            hi=m
    return F(lo,D), min(F(1), F(hi,D))

# 19/12 < q < 27/17, hence 17/10 < r=1/(q-1) < 12/7.
assert 3**12 > 2**19
assert 3**17 < 2**27
# (5/7)**(19/12) < 2**(-5/7), raise to 84.
assert 5**133*2**60 < 7**133

# t in [1/2,7/8], cover 48 closed intervals, all arithmetic exact.
margin=F(1)
for i in range(64,112):
    l,u=F(i,128),F(i+1,128)
    xl=power_bracket(l,12,7)[0]
    xu=power_bracket(u,17,10)[1]
    rho=max(abs(1-2*xl),abs(1-2*xu))
    assert rho <= 1
    f0_upper=power_bracket(rho,19,12)[1]
    tp_lower=power_bracket(l,19,7)[0]
    bound=f0_upper+F(16,9)*u*(1-tp_lower)
    assert bound < 1
    margin=min(margin,1-bound)
print('PASS: 48 intervals; exact minimum certified margin =',margin)
