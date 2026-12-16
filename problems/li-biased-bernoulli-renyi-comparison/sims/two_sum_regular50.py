#!/usr/bin/env python3
"""Exact scalar certificates for graphic/cographic strong bound and 1-,2-sum closure."""
from fractions import Fraction as Q
gam=Q(45,64); eta=Q(5,16)
assert 2*gam**4<gam**2
assert 2*gam*eta<gam**2
assert 3*gam*gam*eta<gam**2
assert gam*gam+2*gam*eta<1
h2=Q(5,8)
h3_squared=Q(10125,16384)
assert h2*h2<gam
assert h3_squared<gam
# min-degree>=3 graphic connected component: Z <=exp(-4/3)
# e^(4/3)>1+4/3+(4/3)^2/2=29/9, so Z<9/29<gamma².
assert Q(9,29)<gam*gam
print("PASS: strict graphic/cographic m>=2 bound and two-sum closure")
