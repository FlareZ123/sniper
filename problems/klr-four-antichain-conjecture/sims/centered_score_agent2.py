"""Exact rational certificate for centered-score binary antichain construction."""
from fractions import Fraction as F

beta = F(824, 1000)
delta = F(13, 500)
eps = F(43, 5000)
eta = F(13, 2000)
kscore = F(7, 50000)
ksupp = F(1, 6250)
assert 3 * eps < delta
assert 500**500 < 2**87 * 13**13 * 487**487  # H(delta)<.174
assert 2000**2000 < 2**1644 * 513**513 * 1487**1487  # H(.25+eta)<.822

t = F(2023, 2000)
u = F(207, 200)
D = 50000
q = (1 + 2/t + t*t)/4
r = (1 + 3/u)/4
assert q**D * 2**7 < t**860
assert r**D * u**37175 * 2**8 < 1
print('Entropy, parity and exact Chernoff inequalities PASS')

# Finite example: dimension 33000.
d = 33000
b = int(beta*d)
M = 2**b
assert b == 27192
assert F(49,2)**50 < 2**231
assert F(194,5)**25 < 2**132
assert 3/F(49,2) + 1/F(194,5) + F(3,M) < F(149,1000)
assert F(149,150) + F(1,2**66) < 1
assert F((d+1)**2,2**66) < F(1,1000)
assert F(17,10) > 3*F(3001,1000)**2/16 + F(3001,2000*1024) + F(1,1024**2)
assert M >= 1024
assert 4*M < 10**8200
print('Finite counterexample order n<10^8200 certificate PASS')

# All-order gluing (strict margins allow polynomial factors).
theta = F(1,6000)
assert (1-theta)*kscore/beta > theta
assert (1-theta)*F(1,500)/beta - theta > theta
print('All-order exponent 1/6000 PASS')
