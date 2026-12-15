"""Exact synthetic arithmetic checks of the primitive-excess proof.

These fixtures are rational norm-one pairs, NOT centered scalar survivors.
They test both resultant signs, odd/even Q, and both J cases, independently
of the analytic bounds and the Lean kernel replay.
"""
from math import gcd

FIXTURES = [
    (3,1,2,17,3,-2,1,81,56,17,1),
    (3,1,2,17,11,-6,7,281,180,119,7),
    (3,1,2,17,51,14,47,801,40,799,47),
    (3,1,3,26,14,-8,2,268,154,26,1),
    (3,1,3,26,38,16,26,388,-110,338,13),
    (3,1,3,26,206,40,194,2524,58,2522,97),
    (3,1,17,152,21,5,4,681,-161,152,2),
    (3,1,17,152,1413,53,1396,53049,79,53048,698),
]
cases = set()
for D,c,t,H,X,r,W,Xp,rp,Wp,Q in FIXTURES:
    assert H == D*D*t-c
    assert (D-1)*(D-2)%c == 0
    lam = 1 if H%2 else 2
    J = lam*lam//gcd(H,4)
    A = J*Q*Q
    assert W*Wp == A*H
    assert X*X == W*W+t*c*r*r
    assert Xp*Xp == Wp*Wp+t*c*rp*rp
    assert X*Xp+t*c*r*rp == A*(H+2*c)
    assert X*rp+Xp*r == 2*D*A
    assert gcd(c*t*r*rp,Q) == 1
    assert (W*rp+Wp*r)**2 == 4*D*D*A*A-4*c*A*r*rp
    assert (W*rp-Wp*r)**2 == 4*D*D*A*(A-t*r*rp)
    assert (W*rp+Wp*r)%(2*Q) == 0
    s = (W*rp+Wp*r)//(2*Q)
    assert s > 0
    assert s*s == (D*J*Q)**2-c*J*r*rp
    e0 = abs(s-D*J*Q)
    M0 = s+D*J*Q
    assert e0 > 0 and M0 > D*J*Q
    assert e0*M0 == c*J*abs(r*rp)
    sign = 1 if r*rp<0 else -1
    result = J*abs(r*rp)*(e0+sign*2*J*Q)*(e0+sign*4*J*Q)
    assert result and result%M0 == 0
    assert D*Q < abs(r*rp)*(e0+4*J*Q)**2
    cases.add((J,Q>1,sign,Q%2))
assert len(cases)==8

# Direct integer checks of every rounded numerical endpoint in the manuscript.
assert 512*324**2 < 400**3
assert 512*65**2 < 140**3
assert 4*10**38*2600**6 < 10**60
assert 4*10**38*5400**6 < 10**61
assert 4*10**38*3300**10 < 10**75
assert 4*10**38*7000**10 < 10**78
assert 12*10**18*420**3 < 10**30
assert 12*10**18*500**5 < 10**33
assert 4*162*10**14*3*420**2 < 10**30
assert 4*162*10**14*3*500**3 < 10**33
for b in range(-20,21):
    for h in range(1,21):
        assert abs(b)+abs(h-b)==h+2*max(0,-b,b-h)
print("PASS eight exact synthetic pairs, ten endpoint inequalities, 820 signed exponent identities")
