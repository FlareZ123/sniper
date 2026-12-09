#!/usr/bin/env python3
"""Exact rational inequalities for the binary seed and separated-phase proof."""
from fractions import Fraction as F

def seed(lam):
    s=lam/(1+lam)
    for _ in range(2):
        u=(1+s)**2
        s=lam*u/(lam+u)
    return s

lo,hi=F(24),F(25)
L=lo*(1+lo)**2; U=hi*(1+hi)**2
assert L==15000 and U==16900
assert seed(L)>lo and seed(U)<hi
assert F(37)/L < F(1,3)
p0=lo/(1+lo); p1=hi/(1+hi); e0=1-p0
assert 4*p0*p0>2
# v0 = p(1-p)/(2p^2-(1-p)-1/(2p)); normalize the 3-branch root by (3p)^2.
v0=e0/(2*p0*p0-e0-1/(2*p0))
V1=v0/(3*p0*p0)
V0=2*v0/3
assert V1<F(12,1000) and V0<F(22,1000)
q0=p0/(1+p0)
assert q0>F(48,100) and q0<F(1,2)
# Endpoints contain the 0.19 gap neighborhood; middle is >=0.29 gap away.
R1,R0=F(12,1000),F(22,1000)
small=F(19,100)**2; mid=F(29,100)**2
endpoint_product=F(48,100)*F(1,2)*(1-R1/small)*(1-R0/small)
mid_upper=(F(1,2)*R1+F(52,100)*R0)/mid
assert 1-R1/small>0 and 1-R0/small>0
assert mid_upper**2<endpoint_product
assert F(1,40000)<1/(1+2*U)
# Padding gadget: 18 subdivided arms. Bound lambda/2^18*(1+1/(1+2lambda))^18.
Rpad=U/F(2**18)/(1-F(18,1+2*L))
assert Rpad<F(1,15)
assert F(49,1000)<F(15,16)/(19+F(1,100))
print('All exact rational inequalities pass.')
print('v0 upper:',float(v0),'three-branch conditional variance bounds:',float(V1),float(V0))
print('middle mass upper:',float(mid_upper),'endpoint product lower:',float(endpoint_product),'middle squared:',float(mid_upper**2))
print('padding ratio upper:',float(Rpad))
