#!/usr/bin/env python3
"""Independent exact replay for HAMP Conjecture 4.4 (A105 proof)."""
from fractions import Fraction as Q
# State (a,b,z), product M of scalar tilt factors.
a=b=Q(1,2); z=Q(2); M=Q(1); swaps=[]
for j in range(1,21):
    c=b+(1-b)*z
    assert c>=1 and (1-a)*c<1
    M*=a/(1-(1-a)*c)
    b,z=b/c,c
    if a>b:
        a,b=b,a
        swaps.append(j)
assert swaps==[1,4,5,6,8,10,11,12,13,14,16,18,19,20]
assert (a,b,z)==(Q(230553625567232,786913667555123),Q(163028646368000,556360041987891),Q(786913667555123,786662791239782))
assert M<Q(1167,100)
assert z*(1-a*b)<1
F=M*(1+(z-1)*(1-a)*(1-b)/(a*b*(1-z*(1-a*b))))
assert F<12
# Source Thm 3.20: lower and upper bounds in order k=0,2,...,12.
lower=[12165,18434,18713,15728,11801,8188,5355]
upper=[12255,18614,18959,16019,12119,8523,5700]
chain=[2,1,3,0,4,5,6]
assert all(lower[x]>upper[y] for x,y in zip(chain,chain[1:]))
assert 2**8*Q(lower[6],10**5)>12
print('PASS: independent twenty-step bound',float(F),'and strict initial chain, tail margin',float(2**8*Q(lower[6],10**5)-F))
