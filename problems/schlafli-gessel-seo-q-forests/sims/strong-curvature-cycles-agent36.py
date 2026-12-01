#!/usr/bin/env python3
"""Exact finite certificate for the q>=5 coefficientwise strong-curvature theorem.
No external dependencies. Cycles are anchored at 0 and oriented; reversal is
counted separately. The rational tail estimate covers every omitted cycle.
"""
from collections import Counter
from fractions import Fraction as F
from math import isqrt

E0=25
counts=Counter()
seen={0}

def visit(x, length, cost2):
    if length>=4 and length%2==0 and cost2+x*x<=2*E0:
        assert (cost2+x*x)%2==0
        blocks=sum(v-1 not in seen for v in seen)
        counts[(cost2+x*x)//2,length,blocks]+=1
    if length>=(E0+3)//2:
        return
    reach=isqrt(2*E0-cost2)
    for jump in range(-reach,reach+1):
        y=x+jump
        if y in seen or abs(y)>E0:
            continue
        nc=cost2+jump*jump
        if nc+abs(y)>2*E0:
            continue
        seen.add(y)
        visit(y,length+1,nc)
        seen.remove(y)

visit(0,1,0)
assert sum(counts.values())==26656 and len(counts)==109
finite=sum(F(n,5**e)*F(3,2)**(l-1)*2**(b-1) for (e,l,b),n in counts.items())
assert finite==F(1284724231874762337,122070312500000000000)
u=F(213,250)
S=2*(sum(u**(j*j) for j in range(1,6))+u**36/(1-u**13))
assert 5*u**10>1 and S<F(7,2)
assert F(34,5)**5 < 5**6 and 19**5 > 5**9
R=F(105,136)
tail=F(38,3)*R**4/(1-R**2)/5**5
pairs=F(6,625)/(1-F(1,5**5))
assert finite+tail+pairs < F(1,30)
print('PASS cycles',sum(counts.values()),'buckets',len(counts))
print('finite',finite,'tail_bound',tail,'pair_bound',pairs)
print('total < 1/30:',float(finite+tail+pairs))
