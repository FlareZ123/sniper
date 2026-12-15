#!/usr/bin/env python3
"""Single-anchor necessary relaxation: three fixed B rows and three arbitrary four-sets."""
from itertools import product,combinations
from w7_dual_tight_agent89 import r,f,g,u,v,D,cnf
# Reuse the initial 864 degree/guess clauses, before the hit clauses.
core=cnf(3,3)[:864]
assert len(core)==864 and not any(len(c)==5 and c[0]<0 and c[1]>0 for c in core)
def t(a,b):return 541+(a-3)*6+b
cs=list(core)
for a in range(3,6):
    ls=[t(a,b) for b in D]
    cs.extend(list(c) for c in combinations(ls,3))
    cs.extend([-x for x in c] for c in combinations(ls,5))
for b,x,y,a in product(D,repeat=4):
    if b==x or x==y or y==a:continue
    if a<3 and b>=3:continue
    c=[-r(y,a),f(b,x),u(b,y,x),g(x,y),v(x,a,y)]
    if a>=3:c=[-t(a,b)]+c
    cs.append(c)
print('p cnf 558',len(cs))
for c in cs:print(*c,0)
