from fractions import Fraction as Q
from itertools import product
pos = lambda x: max(x, 0)
for h, d in product([Q(i, 7) for i in range(1,21)], [Q(i,11) for i in range(-60,61)]):
    assert (pos(h+d)**3 - pos(d-h)**3 + pos(h-d)**3 - pos(-d-h)**3)/36 == h**3/18 + h*d*d/6
assert Q(3,320)/Q(61,432) == Q(81,1220)
print("PASS: 2420 rational clipping cubic identities and exact optimizing center cube")
