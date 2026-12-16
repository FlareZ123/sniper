#!/usr/bin/env python3
"""Integer-only replay of every nontrivial numerical constant in the proof."""
from fractions import Fraction as Q
# q = positive root of q^2 + q - 1
lo,hi=Q(309,500),Q(6181,10000)
assert lo*lo+lo-1<0<hi*hi+hi-1

def pless(base,exp,upper):
    """Check base**exp < upper by exact integer exponentiation, all positive."""
    base,exp,upper=Q(base),Q(exp),Q(upper)
    assert base>0 and exp>0 and upper>0
    return base.numerator**exp.numerator * upper.denominator**exp.denominator < base.denominator**exp.numerator * upper.numerator**exp.denominator

assert pless(1+hi,hi,Q(27,20))
# (5 phi/7)^q > 27/25, and 128^q > 20.
# reciprocals avoid reversing strict inequality incorrectly:
assert pless(Q(7,5)/(1+lo),lo,Q(25,27))
assert pless(Q(1,128),lo,Q(1,20))
assert pless(4*(1+hi),hi,Q(16,5))
assert pless(Q(1,1000),lo,Q(1,70))
assert pless(Q(1,1000),1-hi,Q(1,13))
assert pless(999,hi,Q(1001,14))
assert pless(Q(1,1000),2*lo-1,Q(6,29))
assert pless(Q(3,5),lo,Q(3,4))
assert pless(Q(47,10),hi,Q(8,3))
# Base of the classical Golomb induction; recurrence is exact.
G=[0,1,2]
for n in range(3,129): G.append(1+G[n-G[G[n-1]]])
for n in range(1,129):
    assert G[n]**hi.denominator >= n**hi.numerator, n
    assert (5*G[n])**lo.denominator <= 7**lo.denominator*n**lo.numerator,n
# Remaining rational inequalities at the worst endpoint r=1000 or s=1001.
r=1000;s=r+1
assert Q(11,10)*(r+1)/(r-1)<2
assert Q(4,s)>Q(2,r-1)+Q(r,(r-1)**2)
assert Q(5,70)<Q(1,10)
assert Q(47,10)<13
assert (lo-Q(3,5))*r>Q(3,5)+Q(12,5)+Q(2,70)
assert Q(7,5)*(r+1)/(r-1)<Q(141,100)
assert lo-Q(241,100*r)>Q(3,5)
assert Q(s+1,10*s)<Q(11,100)
assert Q(s+11,10*(s-1))<Q(11,100)
assert Q(1,1000)+Q(11,100)**2<Q(1,50)
assert Q(51,50)/Q(3,5)+Q(3,4)<Q(29,10)
assert Q(51,50)/Q(47,10)+Q(8,3)<Q(29,10)
print('PASS: exact q/power constants, classical Golomb base 1..128, and rational cutoff inequalities')
