#!/usr/bin/env python3
"""Exact replay of alternative unit-direction reserves for uniform complete roots.
Only rational arithmetic. A positive row is (vector, alpha, beta), where
alpha is reserve times representing probability and beta residual mass.
"""
from fractions import Fraction as F
from math import comb

TABLE = {
  3: [((-2,1,1), F(9,2), 0), ((-1,0,1), F(9,2), 0)],
  4: [((-2,0,1,1), F(9,2),0), ((-1,0,0,1),F(11,6),0),
      ((-1,-1,1,1),0,F(2,3))],
  5: [((-2,0,0,1,1),F(81,20),0),((-1,0,0,0,1),F(3,4),0),
      ((-1,-1,0,1,1),0,F(6,5))],
  6: [((-2,0,0,0,1,1),F(78,25),0),((-1,0,0,0,0,1),F(21,25),0),
      ((-2,-2,1,1,1,1),0,F(24,25)),((-1,-1,-1,1,1,1),0,F(12,25))],
  7: [((-2,0,0,0,0,1,1),F(37,14),0),((-1,0,0,0,0,0,1),F(9,14),0),
      ((-2,-2,0,1,1,1,1),0,F(8,7)),((-1,-1,-1,0,1,1,1),0,F(4,7))],
  8: [((-4,-2,1,1,1,1,1,1),F(291863,379988),0),
      ((-4,0,0,0,1,1,1,1),F(43175,94997),0),
      ((-1,0,0,0,0,0,0,1),F(8913193,4939844),0),
      ((-3,-3,-3,1,2,2,2,2),0,F(1715659,1234961)),
      ((-3,-3,1,1,1,1,1,1),0,F(52596,176423))],
}
# Scaled upper costs employed in exact clique-cover census.
COST10 = {3:16,4:22,5:28,6:33,7:38,8:40}

def moment(v):
    p2,p3,p4,p6=(sum(x**k for x in v) for k in (2,3,4,6))
    return (F(1),F(p4,p2**2),F(p3*p3,p2**3),F(p6,p2**3))

for n,rows in TABLE.items():
    N=comb(n,2)
    t=tuple(F(x,8*N) for x in (12*n*(n+3),2*n*n+38*n-24,18*(n-2),30*(n-1)))
    assert all(len(v)==n and sum(v)==0 and any(v) and a>=0 and b>=0 and a+b>0 for v,a,b in rows)
    r=sum(a for v,a,b in rows)
    assert r>0 and sum(a*moment(v)[1] for v,a,b in rows)==r/2
    for j in range(4):
        assert sum((a+b)*moment(v)[j] for v,a,b in rows)==t[j]
    cost=16/(1+r)
    assert cost<=F(COST10[n],10) and cost<=4
    if n==8: assert cost<4
    print(n, 'r=', r, 'cost=', cost, 'rounded tenth=',COST10[n])
print('PASS: all six unit-direction reserve certificates and cost bounds')
