"""Exact scalar checks for all six-element second supports."""
from fractions import Fraction as Q
# H>=11, common plus exclusive
assert Q(2,7)**2 * Q(22,5) > Q(1,4)
assert Q(2,7) < 1 and (1-Q(2,7))**2 > Q(1,2)
# H>=19, disjoint edges
assert (1-Q(1,2)/Q(4))**2 > Q(3,4)  # stronger rational lower 1-sqrt(3)/2 > 1/8
assert Q(1,8)**2*19 > Q(1,4)
# common/exclusive dual at c=1/2,h=1
assert Q(59,4)**2 > 162
# disjoint dual tail at c=1/2,h=7/10
r=Q(1,3)-Q(253,3200)
assert r>0 and r*r>Q(49,800)
assert Q(6*10,11*12)<Q(49,100)
for a in range(4,11):
    c2=Q(16*a*(a*a-1),(4*a+5)**3)
    h2=Q(6*(a-1),a*(a+1))
    t=Q(1,3)-c2*(8-6*h2)/16
    assert t>0 and t*t>c2*h2/2, a
print("PASS: seven small rational scalar cases and all uniform dual endpoints for six-point B")
