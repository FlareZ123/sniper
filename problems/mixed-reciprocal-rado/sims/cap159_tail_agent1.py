"""Exact arithmetic replay of the cap-159 constructive tail witness."""
from fractions import Fraction
from math import lcm
L=lcm(*range(1,132))
C4=2601116902725336483092863879030757424000
R=334645418636362343
pairs=[tuple(map(int,s.split(':'))) for s in "16:1 25:1 28:1 32:1 36:1 41:2 42:1 43:1 44:1 49:1 50:1 51:1 53:1 57:1 73:8 81:1 83:11 86:1 89:1 91:1 93:2 97:1 101:4 103:2 109:1 113:1 115:2 118:1 121:2 123:1 125:2 127:6 128:1 131:2 138:1 142:1 145:2 152:1 155:1 158:1 159:1".split()]
assert sum(m for x,m in pairs)==74
assert max(x for x,m in pairs)==159
assert all(2<=x<=159 and L%x==0 and m>0 for x,m in pairs)
assert L-sum((L//x)*m for x,m in pairs)==R
assert Fraction(L,R)==Fraction(2300311961538978561856217039566445007430037232000,440044793)
assert L//C4==672534958381830843 and L%C4==0
assert Fraction(L,R)>2*C4
assert Fraction(C4,159)==16359225803304003038319898610256336000
assert (159*L)//(134*C4)+1==798007898378441075
assert 1039257879825119068-798007898378441075==241249981446677993
print("PASS: exact 74-term witness, cap-159 tail scaling and new shell boundary")
