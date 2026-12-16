#!/usr/bin/env python3
"""Exact scalar budgets for the effective signed parallel-hub theorem.
No sampling or finite graph census. Parametric inequalities reduce to the
minimum B=10^30 and elementary monotonic powers in the manuscript.
"""
from fractions import Fraction as F
B=10**30
C1=10**12
C3=10**9
assert B>=40000
assert B**20>=4*B+1
assert 4000<=B
assert 100*(B**41+10)+4*B<=B**42
assert F(1,B**58)+F(10000,B**20)+F(2,B**100)<F(1,B**19)
assert F(1,B**12)-F(1,B**19)>F(1,B**100)
assert F(2,B**60)<F(1,8*B)
assert F(1,24*B)-F(1,B**19)>F(1,100*B)
assert F(9*C1,B)<1
assert F(2,10**30)+F(7,B**99)<F(1,300)
assert F(12,B**99)<F(1,100*B)
assert F(90*C1,10**30)+F(7*C3,10**30)<F(1,4)
assert 4*10**7 < B**96
good=160*729*((6+2)**2+6)
bad=(512+512)*729
assert 9*(good+bad)<C3
good2=6*40*64*729*((6+3)**2+6)
bad2=2*6*7*512*729
assert good2+bad2+12<2*10**9
assert 18*10**9<B**100
assert 2*(2*5**5+1)<20000
assert 103**2<10**5
assert (103+1)*103//2<6000
assert 6000*103<10**7
print('Exact parameter-independent scalar, augmentation and detachment bounds PASS')
