#!/usr/bin/env python3
"""Exact arithmetic certificate for the b=39 strip-extension lemma.
The exact optimal C_b table is an input from Agent15, not recomputed here.
"""
from fractions import Fraction as F
from math import factorial

b, D, r = 39, 58075341924600, 131
C = F(D, r)
C0 = F(230875959600)
C1 = F(157145042854800, 881)
W = [11,13,15,17,19,19,24,25,27,29,29,29,29,31,31,31,34,35,35,37,37,37,37,37,38]
W1 = [13,13,14,16,19,23,23,24,25,25,27,27,29,30,31,33,33,37,37,37,37,37,37,37,37]
for xs, value in [(W, C), (W1, C1)]:
    assert all(1 < x < b for x in xs)
    assert 1-sum((F(1,x) for x in xs),F(0)) == 1/value
assert C/2 < C0 < C
assert 0 < C1 < C/2
assert C0 < C*C1/(C-C1)
assert D%b == 0
C40 = F(381637961218800,227)
C42 = F(8762407589583648,335)
C44 = F(474873369570600)
assert C40 > C

parts = [u for u in range(1,r) if D%u == D%(r-u) == 0]
losses = {s:min(F(u*s%r,u) for u in parts) for s in range(2,r)}
assert max(losses.values()) == F(1,2)
print('two-block cover:',len(losses),'residues,',len(parts),'oriented splits; maximum loss',max(losses.values()))
print('exceptional s=1 is handled by splitting an integer multiple of D')
print('C0/C =',C0/C,'C1/C =',C1/C,'overlap ratio =',C1/(C-C1))

beta_next=C40/41
assert C42/43 > beta_next and C44/449 > beta_next
assert F(355**9,factorial(8)*5**8*400) < beta_next
assert F(405**9,factorial(8)*5**8*450) > beta_next
print('next critical slope:',beta_next,'=',float(beta_next))
print('All exact arithmetic checks passed.')
