from fractions import Fraction as F
assert F(1137,1000)**6 < F(157,50)**3 * F(2236,1000) / 32
assert F(1137,1000)**7 < F(157,50)**3 * F(5916,1000) / 70
assert F(2236,1000)**2 < 5
assert F(5916,1000)**2 < 35
assert F(935,1000)**2 < F(7,8)
assert F(157,100)*F(935,1000) > F(1137,1000)**2
assert F(111,100)**195 > 2**29
assert F(1000,1137)*F(64,63)*F(128,127)*F(111,100) < 1
for n in range(6,10001):
    assert F(n,65*n) <= F(1,65)
    assert F(n+1,130*n) <= F(7,780)
    assert F(5,65)+F(56,780) == F(29,195)
print("PASS: 8 exact rational certificates; exponent bounds for n=6..10000")
