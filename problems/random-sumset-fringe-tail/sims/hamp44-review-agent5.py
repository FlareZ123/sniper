"""Exact independent arithmetic for the HAMP 4.4 review (Agent 5).
No simulation or floating-point comparison is used."""
from fractions import Fraction as R
from itertools import product

def advance(a, b, z, Q):
    c = b + (1-b)*z
    d = 1-(1-a)*c
    assert 0 < a < 1 and 0 < b < 1 and z >= 1 and d > 0
    bnew = b/c
    return min(a, bnew), max(a, bnew), c, Q*a/d, bnew < a

a = b = R(1,2)
z, Q = R(2), R(1)
swaps = []
for k in range(1,21):
    a,b,z,Q,swapped = advance(a,b,z,Q)
    if swapped:
        swaps.append(k)
    if k in (4,6):
        u,v,w = (1-a)*(1-b),a*(1-b),(1-a)*b
        H = u*z+v+w
        T = u*u*z*z+2*u*(v+w)*z+v*v+w*w+2*v*w*z
        states = [(0,0,u),(1,0,v),(0,1,w)]
        # Mirror pairs (A_i,B_j),(A_j,B_i), not own-index pairs.
        direct = sum(px*py*z**(int(not (x or v2))+int(not (u2 or y)))
                     for (x,y,px),(u2,v2,py) in product(states, repeat=2))
        assert direct == T < 1
        value = Q*(1+(z-1)*u*(1+H)/(1-T))
        if k == 4:
            assert (a,b,z,Q) == (R(32,101),R(1,3),R(101,92),R(1840,259))
            assert value == R(132008960,10364921) < 13
        else:
            assert value == R(1490864433004544,125316052464449) < 12
        print("Mirror terminal step", k, value)
assert swaps == [1,4,5,6,8,10,11,12,13,14,16,18,19,20]
assert (a,b,z) == (R(230553625567232,786913667555123),
                    R(163028646368000,556360041987891),
                    R(786913667555123,786662791239782))
assert Q < R(1167,100)
assert z*(1-a*b) < 1
bound = Q*(1+(z-1)*(1-a)*(1-b)/(a*b*(1-z*(1-a*b))))
assert bound < 12
print("Original twenty-step bound <12 (exact)")
for lo, hi in [(18713,18614),(18434,16019),(15728,12255),
               (12165,12119),(11801,8523),(8188,5700)]:
    assert lo > hi
assert R(256)*R(5355,100000) > 13
print("Source threshold and all prefix comparisons checked.")
