#!/usr/bin/env python3
"""Replay cap139 and cap149 constructive witnesses and tail inequalities."""
from math import lcm
from fractions import Fraction as F
L=lcm(*range(1,132))
C4=2601116902725336483092863879030757424000
R4=672534958381830843
assert L==R4*C4
def check(text,n,terms,Lp,R):
 w=dict(tuple(map(int,s.split(':'))) for s in text.split())
 assert max(w)==n and sum(w.values())==terms
 assert all(2<=d<=n and Lp%d==0 for d in w)
 assert 1-sum(F(m,d) for d,m in w.items())==F(R,Lp)
 return F(Lp,R)
C7=check('''
37:2 41:1 42:1 43:1 44:1 48:1 53:5 54:1 55:1 57:1
61:3 71:1 72:1 73:1 75:2 76:1 79:1 86:1 87:1 89:7
91:1 92:1 93:1 97:4 98:1 101:2 107:12 109:12 111:1
113:1 116:1 119:2 122:1 127:1 128:1 131:1 137:3 138:1 139:1
''',139,82,137*139*L,8596969407263302240065)
C8=check('''
21:1 24:1 27:1 31:1 32:1 35:1 37:1 44:1 46:1 53:2
59:1 71:1 73:2 79:4 82:1 83:3 85:2 86:1 87:1 93:1
95:1 97:2 101:1 103:8 109:9 111:1 113:6 114:1 116:1
118:1 121:4 123:2 124:1 125:4 127:1 128:1 129:1 133:1
141:1 143:1 146:1 147:2 149:2
''',149,81,149*L,25500907589371498299)
assert C7==F(127111887888388668497306284620065688588994559721600,32803595479)
assert C8==F(17040802031801648916177095043574381231100562576000,1667188343)
assert C7/C4==F(41446871237751471661,27821907466871528285)
assert C8/C4==F(3507567951237103,892607637277171)
assert C8/298>C7/149>F(C4,139)
assert L//(139*(C7/149))==483928814523976609
print('PASS: cap139 and cap149 exact identities and tail inequalities')
