"""Exact scalar certificate for the global radial gap; not an integration proof."""
from fractions import Fraction as Q
from itertools import permutations
from collections import Counter

q = (2,1,1,0)
types = Counter(tuple(sorted(q[i]-q[p[i]] for i in range(4)))
                for p in permutations(range(4)))
assert set(types) == {(0,0,0,0),(-2,0,0,2),(-2,0,1,1),
                      (-1,-1,0,2),(-1,-1,1,1),(-1,0,0,1)}
assert types[(0,0,0,0)] == 2 and sum(types.values()) == 24
assert 11**11 < 7**14
# 24*(g(1/8)+h(8/3)) < 0 after cancellation of log(8), log(3).
assert 15**45 * 8**192 < 9**54 * 5**80 * 14**112
# Uniform lower density H0, and the two minima of its inverse-weighted tail.
B,D,E=Q(1,16),Q(1,2),Q(7,6)
assert 0 < B < Q(1,6) < Q(1,5) < D < E
F=lambda y: 2*(1-y)**2-(1+y)**2
assert F(Q(1,6)) > 0 > F(Q(1,5))
assert Q(7,5)**2 < 2
assert 4*(1+Q(7,5))*Q(13,7)**2 > 32
assert 17*Q(13,7)**2 > 56
# log(2)>2*(1/3+1/(3*3**3)); log(7/4)>2*(3/11).
log2lo=2*(Q(1,3)+Q(1,81))
assert log2lo==Q(56,81)
margin_alpha=5*log2lo-Q(89,26)
margin_zero=5*log2lo+Q(6,11)-2-Q(16,17)-Q(12,13)
assert margin_alpha==Q(71,2106)>0
assert margin_zero==Q(27172,196911)>0
# Diagnostic only: the proof uses the symbolic identity
# 1-y^2-(1-y)^2=2y(1-y)>0.
for j in range(1,100):
    y=Q(j,200)
    assert 1-y*y > (1-y)**2
print('PASS: 24 permutations, exact b/k bound, both tail minima, cumulative bound')
print('tail lower margins:',margin_zero,margin_alpha)
