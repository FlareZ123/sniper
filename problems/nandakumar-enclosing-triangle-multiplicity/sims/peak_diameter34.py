"""Exact rational constants for Agent34's analytic three-peak obstruction.

No floating-point geometry or sample-based conclusion. The trigonometric
inequalities and contact/diameter bridges are proved in the manuscript.
"""
from fractions import Fraction as F

xmax=F(17,200)
kcoeff=F(31,20)
assert (1-xmax)**2 < 10*xmax
assert xmax < F(4,45)
assert (F(31,20))**2 < F(5,2)
assert (F(3,2))**2 < F(5,2)
assert F(1000,441) < kcoeff*kcoeff
assert F(16,15)/(1-xmax) < kcoeff
assert F(22,7)/12 < F(4,15)
assert 1-F(4,15)**2/2 > F(24,25)
assert F(31,20)*(1+F(24,25)) > 3
assert 1-(F(4,45))**2/2 > F(99,100)
X=F(8,9)*kcoeff
Y=F(7,2)*F(10,9)*kcoeff**2
C=Y+(1+F(100,99))*X
assert X==F(62,45)
assert Y==F(6727,720)
assert C==F(863381,71280)
assert C>F(100,99)
slack=F(98,99)-(C-F(100,99))*xmax
assert slack==F(658523,14256000)>0
print("PASS: exact three-peak mixed-extouch contradiction; uniform slack",slack)
