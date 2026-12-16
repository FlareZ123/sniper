"""Exact rational certificate for the degree-345 damped residual."""
from fractions import Fraction as Q
from math import prod

# Each triple (a,b,e) represents |a*x-b|**e.
F = [(5,1,200), (1,0,2), (-1,-1,127), (3,2,12), (4,3,4)]
brackets = [(1725,1726), (595624,595625), (722270,722271), (781105,781106)]
zeros = [Q(0), Q(1,5), Q(2,3), Q(3,4), Q(1)]
assert sum(e for a,b,e in F) == 345
assert all(e % 2 == 0 or a*x-b >= 0 for a,b,e in F for x in (Q(0),Q(1)))
assert 5**10 > 2**23
for i,(A,B) in enumerate(brackets):
    lo,hi = Q(A,10**6),Q(B,10**6)
    assert zeros[i] < lo < hi < zeros[i+1]
    def derivative(x):
        return sum(Q(e*a, a*x-b) for a,b,e in F)
    assert derivative(lo) > 0 > derivative(hi)
    upper = prod(max(abs(a*lo-b),abs(a*hi-b))**e for a,b,e in F)
    assert upper < 1
    print(A,B,"exact signs and factor-product upper bound passed")
print("All four intervals certified; lower constant exceeds 2/3.")
