"""Exact rational certificate for numerical inequalities in overlap-four proof.
No sampling of Bernoulli probabilities, no floating point comparisons.
"""
from fractions import Fraction as F
from math import factorial, prod

def exp6(x):
    return sum(x**j / factorial(j) for j in range(7))

def pow6(x, a):
    a = F(a)*6
    assert a.denominator == 1
    return x**a.numerator

def amgm6(exponents):
    exponents = tuple(map(F, exponents))
    total = sum(exponents)
    return prod(pow6(a/total,a) for a in exponents)

def scaled_power_bound(c,a,b):
    # c^a * (1/2)^(a-1) < b, equivalently sixth powers.
    assert pow6(c,a)*pow6(F(1,2),F(a)-1) < b**6

# Sharp uniform row bounds and elementary logarithmic inequalities.
assert F(2,9)+F(23,160)+F(5,8)<1
assert (F(5,32))**2*F(15,16)**3 < F(23,160)**2
assert F(5)+F(9,4) < 64*F(23,160) and F(9,4)**2>5
assert F(1,10)+F(1,2)+F(2,9)+F(23,160)<1
assert F(2,9)+F(23,160)+F(625,1296)*F(5,18)<F(1,2)
z=F(1,3)
assert 2*(z+z**3/3+z**5/5)+2*z**7/(7*(1-z*z)) < F(25,36)
assert F(19,24)**3<F(1,2)
assert 1+F(19,24)+F(19,24)**2>F(12,5)
assert F(5,24)**3<F(1,100)
assert F(7,40)**4<F(1,1000)
# Scalar bound f(t) <= t^(1/3): sign bracket and local-minimum bound.
poly=lambda z:z**6-3*z**5+2*z**3+1
assert poly(F(1))>0>poly(F(2)) and poly(F(5,2))<0<poly(F(3))
assert exp6(F(17,5))>28 and F(5,2)+F(125,133)>F(17,5)
# AM-GM constants used for secondary shared entries.
assert amgm6([1,F(5,6),F(5,6)])<F(11,200)**6
assert amgm6([1,F(7,6),F(7,6)])<F(13,500)**6
assert 2**6*pow6(F(3,10),F(1,2))*pow6(F(7,20),F(7,6))<F(13,40)**6
assert 2**6*amgm6([F(3,2),F(5,3),F(7,6)])<F(9,500)**6
assert 2**6*amgm6([2,F(5,2),F(5,2)])<F(1,1000)**6
assert F(4,27)<F(8,15)**3
assert pow6(F(2),F(1,2)-F(7,3))*F(5,4)**6<F(1,2)**6
# Bounds on T^a/d, T<=c*d, d<1/2.
for c, bounds in [(F(7,5),[F(773,1000),F(610,1000),F(1104,1000),F(427,1000),F(686,1000),F(165,1000)]),
                  (F(5,4),[F(572,1000),F(418,1000),F(914,1000),F(261,1000),F(489,1000),F(75,1000)])]:
    for a,b in zip([F(8,3),F(10,3),F(5,3),F(13,3),F(3),F(7)],bounds):
        if a==3 and c==F(7,5):
            assert c**3/F(4)==b
        else:
            scaled_power_bound(c,a,b)
    u=F(11,200)*bounds[0]+F(13,500)*bounds[1]
    opp=F(13,40)*bounds[2]+F(9,500)*bounds[3]
    v=bounds[4]/8+bounds[5]/1000
    if c==F(7,5):
        assert max(u,v)<F(9,100) and opp<F(37,100)
    else:
        assert max(F(8,15)*u,v)<F(1,16) and F(8,15)*opp<F(13,80)
# Primary k=3 and secondary private estimates.
assert F(1,2)/(F(1,2)-F(5,24)**3)<F(101,100)**2
assert F(101,100)**2*F(5,4)**2*F(1,2)*F(4,27)<F(11,32)**2
assert F(25,192)+F(625,110592)<F(17,125)
assert F(100,99)*F(25,16)/8<F(79,400)
assert F(1,8)*F(5,12)**3 < F(191,2000)**2
assert F(100,99)*F(49,25)/8<F(1,4)
assert F(11,48)+F(1,4)+F(37,100)+F(9,100)==F(1127,1200)<1
assert F(11,32)+F(17,125)+F(79,400)+F(13,80)+F(1,16)+F(191,2000)==F(3991,4000)<1
print('All exact overlap-four inequalities passed.')
