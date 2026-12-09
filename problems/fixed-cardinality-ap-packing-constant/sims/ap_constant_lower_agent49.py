"""Exact rational lower bound from all multiplier-group residue classes."""
from fractions import Fraction
from math import lcm
S=Fraction(0)
for r in range(1,31):
    # Union of divisibility classes i=h,...,r, as signed indicators.
    c={}
    w=Fraction(0)
    for i in range(r,0,-1):
        new={i:1}
        for l,a in c.items():
            z=lcm(l,i)
            new[z]=new.get(z,0)-a
        for l,a in new.items():
            c[l]=c.get(l,0)+a
            if not c[l]: del c[l]
        w+=sum((Fraction(a,l) for l,a in c.items()),Fraction(0))
    S+=w*Fraction(1,2)*(Fraction(1,r*r)-Fraction(1,(r+1)**2))
    if r==2: assert S==Fraction(23,48)
    if r in [12,16,20,24,30]:print(r,S,float(S),flush=True)
assert S==Fraction(5160114518311517525014476551319663115063,8094512466287196954046606742226048000000)
assert S>Fraction(63748,100000)
print('PASS: C > 0.63748')
