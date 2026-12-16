"""Exact scalar checks for the 7500 cutoff and half-density repair bound."""
from fractions import Fraction as F
from math import factorial
X=7500
T=F(1,4)+F(60,X*X)
assert T<F(250002,1000000) and T<F(501,1000)**2
assert 86**2<X and 122**2<2*X
assert (F(22,7)**3)/6<F(31,5)
log_lower=F(163,60)**6*sum((F(17,20)**k/F(factorial(k)) for k in range(5)), F(0))
assert log_lower>F(1875,2)
trace=F(1,8)+F(1,244)+F(1,4*X)+F(30,X*X)+F(366,X*X*122)
assert trace==F(24615841,190625000)
large=trace+F(501,1000*86)*(F(20,31)*(F(25,12)+F(137,20))+F(12,31))
small=trace+F(501,1000*86)*F(25,12)
assert large==F(41917547303,254103125000)<F(33,200)
assert small==F(9263708679,65575000000)<F(4,27)
assert F(283,200)**2>2
assert F(30,7500*86)+F(283,200)*F(250002,1000000)<F(355,1000)
assert F(32,9)*(3*F(355,1000)+2*F(501,2000))==F(696,125)<F(28,5)
print('All exact scalar comparisons passed.')
print('trace upper:', trace, 'large-k upper:', large, 'small-k upper:',small)
print('repair coefficient:', F(696,125), '< 28/5')
