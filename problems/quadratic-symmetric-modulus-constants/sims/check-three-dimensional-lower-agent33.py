"""Rational interval check for the explicit three-summand witness."""
from fractions import Fraction as F
a,b,c,d,e=F(60,61),F(1),F(13,25),F(31,55),F(46,55)
M11=a*a+b*b+d*d;M22=b*b+c*c+e*e;M12=b*(a+c)+d*e
D=M11*M22-M12*M12
lo,hi=F(775171,10**6),F(775172,10**6)
rlo=F(2409442,10**6);whi=F(1008559,10**6);cap=F(5697,5000)
assert lo*lo<D<hi*hi
assert rlo*rlo<M11+M22+2*lo
assert d*d+e*e<whi*whi
assert (M22+hi)/rlo<cap
assert ((M11+hi)/rlo+whi)/2<cap
assert (b+e)**2>2*(F(2849,2500)*cap)**2
print('PASS: exact lower ratio > 2849/2500 = 1.1396')
