#!/usr/bin/env python3
"""Exact arithmetic replay of the cap-142 witness and fixed-ratio tail."""
from math import lcm
from fractions import Fraction as F
L=lcm(*range(1,132))
C4=2601116902725336483092863879030757424000
assert all(lcm(*range(1,n+1))==L for n in range(131,137))
assert L//C4==672534958381830843 and L%C4==0
w=dict(tuple(map(int,s.split(':'))) for s in '''
27:1 43:2 47:1 59:14 61:2 62:1 67:4 73:1 74:1 76:1
77:1 78:1 79:3 80:1 82:1 83:1 85:1 86:1 87:1 88:1
89:4 90:1 93:1 94:1 97:2 99:1 103:5 113:2 115:1 116:1
121:1 122:1 123:2 124:1 125:1 127:8 129:1 131:1 134:1
137:1 138:1 141:2 142:1
'''.split())
assert sum(w.values())==81 and max(w)==142
assert all(2<=d<=142 and (137*L)%d==0 for d in w)
R=64698735874689793128
assert 1-sum(F(m,d) for d,m in w.items())==F(R,137*L)
C6=F(137*L,R)
assert C6==F(22849594726165487076538107889422361408606201542000,6168491839)
assert C6/C4==F(2841901523651671,1995581131818568)>F(159,142)
B=F(C4,142)
assert B==18317724667079834387977914641061672000
Cprime=F(L,334645418636362343)
C5=8177*C4
assert C6/159>B and Cprime/213>B and F(C5,426)>B
print('PASS: 81-term cap142 identity and all tail inequalities')
