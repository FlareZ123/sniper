"""Exact coefficient and numerical-margin checks for the small-positive resonance."""
from fractions import Fraction as R
for e in range(1,12):
    for j in range(1,101):
        s=e*j
        C,L,T=4*e-2*s,2*s-e,R(18)-R(12,j)
        for a in (1, e*s, 7*e*s, s*s):
            T0=2*s*s-8*e*s+8*a
            Z0=R(a,3)
            Z1=R(L,6)+R(23*a,18*s)
            Z2=R(23,6*s)*Z1-R(99,6*s*s)*Z0-(7-R(e,2*s))/3
            assert Z2==-R(19,18)-R(17*e,36*s)-R(65*a,108*s*s)
            J2=7*C*Z2+R(7*L,s)*Z1-R(14*a,s)-R(L*T0,s*s)+7*C
            K2=T*Z2-R(L,s*s)*Z1-R(8*C,s)+R(2*a-2*L*s,s*s)+T
            assert J2==R(13*s,9)+R(331*e,18)-R(361*e*e,18*s)+a*(-R(455*C,108*s*s)+R(17*L,18*s*s)-R(14,s))
            assert K2==R(31,3)-R(223*e,6*s)+R(11*e*e,2*s*s)+R(a*(-205*s+153*e),18*s**3)
            assert s*K2-9*J2==-R(8*s,3)-R(608*e,3)+R(186*e*e,s)+R(a*(392*s+3036*e),18*s*s)
        a0=R(e*e*(128*j-244)*3*j,56*j+84)
        affine=R(e*e*(96*j-327),14)
        assert a0-affine==R(981*e*e,14*(2*j+3))
        assert e*e*(128*j-244)-affine*R(56*j+84,3*j)==R(654*e**3,s)
        assert 20601-4*327==19293
assert R(23*201,6)+R(99,6)*R(2035,1000)+R(1000,3)<1500
assert R(21000+2814+532+728+224+1,1)/R(99,100)<30000
assert R(27000+402+880+936+209+2,1)/R(99,100)<35000
assert 35000+9*30000<400000
assert R(608,3)+186+8*R(392+3036,18)<2000
assert R(588600,10**9)+R(302000*327**2,10**18)<R(1,2)
assert (9*10**6)**3*(2*10**10)**2<10**60
assert (2*10**6)**5*1000**3<27*10**60
assert 10**70>88**3*10**60
print("Small positive resonance: exact coefficient identities and margins PASS")
