"""Exact rational certificate for the two circumference-six cutoff bounds."""
from fractions import Fraction as Q


def log_unit(x, n=24):
    assert 1 <= x <= 2
    z = (x - 1) / (x + 1)
    lower = sum((2 * z ** (2*k + 1) / Q(2*k + 1)
                 for k in range(n)), Q(0))
    upper = lower + 2*z ** (2*n + 1) / ((2*n + 1)*(1-z*z))
    return lower, upper


def log_bounds(x):
    x = Q(x)
    assert x >= 1
    p = 0
    while x > 2:
        x /= 2
        p += 1
    lo, hi = log_unit(x)
    l2, h2 = log_unit(Q(2))
    return lo+p*l2, hi+p*h2


def g6_hi(t):
    return (5*(1+log_bounds(t)[1])-log_bounds(120)[0])/t


L = log_bounds(5)[0]-log_bounds(120)[1]/5
U = 1-sum((Q(1,n*(4*n+1)) for n in range(1,2001)), Q(0))
assert L > Q(6519,10000)
assert U < Q(6504,10000)
assert g6_hi(40001) < Q(134,100000)
assert L-U > g6_hi(40001)
assert log_bounds(Q(32,3))[1]/4 < Q(592,1000)
assert g6_hi(551) < Q(58,1000)
print("all strict rational inequalities certified")
print("L,U,g6(40001),g6(551):", *(float(x) for x in
                                      (L,U,g6_hi(40001),g6_hi(551))))

# Stronger finite-component cutoff comparison for all real r>=K+1.
# The difference has derivative L-U-5/r, positive from the cutoff.
low=Q(6519,10000)
for K, high in [(40000,Q(6504,10000)),(600,Q(592,1000))]:
    t=K+1
    margin=(low-high)*t-5*(1+log_bounds(t)[1])+log_bounds(120)[0]-4*low
    assert margin>0
    assert low-high>Q(5,t)
    print("all-rank cutoff",K,"strict margin",float(margin))
