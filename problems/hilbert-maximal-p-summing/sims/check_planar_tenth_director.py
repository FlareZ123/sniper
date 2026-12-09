"""Exact arithmetic diagnostic for planar tenth-moment Schur constants."""
from fractions import Fraction as F
c = F(63,256)
l = F(80,256)
alpha = l-c
beta = F(23,256)
beta5 = F(55,256)
assert (F(3969,320)-7)**2 > 29
assert F(3969,320)-7 > 0
assert beta-alpha*c/l > 0
assert 1-alpha/beta > F(1,4)
assert 6+2*alpha/c-2*(beta+beta5)/c == F(256,63)
# Check scalar square-completion identity on rational grid (not proof premise).
for i in range(-19,41):
    e=F(i,20)
    for j in range(21):
        x=F(j,20)
        lhs=e*e+x*(1+e-alpha/beta)
        rhs=(e+x/2)**2+x*(1-alpha/beta-x/4)
        assert lhs==rhs and rhs>=0
        assert (rhs==0)==(e==0 and x==0)
print("PASS: exact tenth-power constants and 1260 scalar identities")
