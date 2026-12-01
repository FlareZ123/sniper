"""Exact rational certificates for the c=2 asymptotic local moment exclusions."""
from fractions import Fraction as F
from itertools import product

CERTS = [
(0,0,"F",(-45,63,45,45,-27,-27,-45,0,-9,0,0)),
(0,1,"D",(6,-2,0,-2,-4,-8,-4,-1,4,2,4)),
(0,2,"F",(9,-9,0,18,0,-18,0,-9,9,0,0)),
(0,4,"D",(6,-6,-2,-6,8,-8,8,1,4,-4,4)),
(1,0,"F",(6,6,6,-6,-15,-6,-6,-3,0,0,3)),
(1,1,"F",(18,-18,9,18,-9,-18,-45,-9,9,0,0)),
(1,2,"F",(36,-27,0,-27,0,45,0,-9,0,0,0)),
(1,3,"F",(0,18,0,0,-9,18,0,0,-9,0,0)),
(1,4,"F",(0,36,0,0,-18,-27,0,0,-9,0,0)),
]
def dot(a,b):
    return sum(x*y for x,y in zip(a,b))
for b,j,kind,u in CERTS:
    p=F(2-b,3)
    v=(1,p,p,p,p*p,p*p,p*p,2,2*p,2*p,2*p)
    target=0 if kind=="F" else 6
    assert dot(u,v)>target
    for l,z,h in product(range(2),repeat=3):
        r=(2*j**3+(12-2*j)*b-(j-2)*z+2*(l+h))%5
        val=dot(u,(1,l,z,h,l*z,l*h,z*h,r,l*r,z*r,h*r))
        slope=dot(u,(0,0,0,0,0,0,0,1,l,z,h))
        if kind=="F":
            assert val<=0 and slope<=0
        else:
            assert val<=r*r and slope<=2*r+5
    print(b,j,kind,dot(u,v))
# At c=2, (3d/4-14)^2-36*(49*d/2+17)>0 for d>=1606,
# where the unsquared LHS is positive and the quadratic increasing.
d=1606
assert F(3*d,4)-14>0
assert (F(3*d,4)-14)**2-36*(F(49*d,2)+17)>0
assert F(3,2)*(F(3*d,4)-14)-36*F(49,2)>0
print("PASS: nine all-y dual certificates; c=2 cutoff in d=1 mod 3.")
