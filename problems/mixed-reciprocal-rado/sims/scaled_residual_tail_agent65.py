"""Exact arithmetic replay of Agent65's scaled residual tail theorem."""
from collections import Counter
from fractions import Fraction as F

C = F(4693559110784424071552988327071891520, 52541)
c = {21:1,23:1,27:1,31:3,41:1,43:3,44:1,46:1,
     51:1,53:3,55:1,57:1,58:1,59:1,60:2,61:2,
     64:3,69:1,72:1,74:1,76:1,79:2,81:2,83:1,
     86:1,87:2,88:1,91:1,94:1,95:1,97:6,98:6,
     101:4,103:2}
assert min(c) >= 2 and max(c) <= 103 and sum(c.values()) == 61
assert 1 - sum(F(v,x) for x,v in c.items()) == 1/C
z = Counter()
for x,v in c.items():
    q,r = divmod(v,2)
    z[x] += q
    if r:
        if x == 95:
            assert F(48,95) == F(1,190) + F(1,2)
            z[x] += 48
        else:
            assert 2*x <= 188
            z[2*x] += 1
z = +z
assert min(z) >= 2 and max(z) <= 188 and sum(z.values()) == 90
assert 1 - sum(F(v,x) for x,v in z.items()) == 1/(2*C)
old = F(173835522621645335983444012113773760, 7303199)
new = F(24965739950980979104005257058893040, 52541)
assert old == C/3753 and new == C/188
assert new/old == F(3753,188)
print("PASS: 61-term original residual, 90-term compressed doubling, cutoff", new)
