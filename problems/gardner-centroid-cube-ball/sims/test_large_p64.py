from fractions import Fraction as F
assert F(1137,1000)**6 < F(157,50)**3 * F(2236,1000) / 32
assert F(1137,1000)**7 < F(157,50)**3 * F(5916,1000) / 70
assert F(2236,1000)**2 < 5
assert F(5916,1000)**2 < 35
assert F(935,1000)**2 < F(7,8)
assert F(157,100)*F(935,1000) > F(1137,1000)**2
assert F(2773,2500)**768 > 2**95 * 7**7
assert F(1000,1137)*F(64,63)*F(112,111)*F(2773,2500) < 1
for n in range(6,10001):
    assert F(n,64*n) <= F(1,64)
    assert F(n+1,128*n) <= F(7,768)
    assert F(5,64)+F(56,768) == F(29,192)
print("PASS: 8 exact rational certificates; exponent bounds for n=6..10000")
