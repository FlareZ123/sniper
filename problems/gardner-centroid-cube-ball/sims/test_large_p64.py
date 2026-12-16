from fractions import Fraction as F

# Small dimensions: n=3,4,5 and p>=117n.
assert F(1086,1000)**3 < F(157,50)*F(2449,1000)/6
assert F(1086,1000)**4 < F(157,50)**2*F(4898,1000)/32
assert F(1086,1000)**5 < F(157,50)**2*F(1095,100)/60
assert F(2449,1000)**2 < 6
assert F(4898,1000)**2 < 24
assert F(1095,100)**2 < 120
assert F(107065,100000)**351 > 59**3*352**2
small_margin = F(1000,1086)*F(118,117)*F(176,175)*F(107065,100000)
assert small_margin == F(7941164,7941375) < 1

# Large dimensions: n>=6 and p>=64n.
assert F(1137,1000)**6 < F(157,50)**3*F(2236,1000)/32
assert F(1137,1000)**7 < F(157,50)**3*F(5916,1000)/70
assert F(2236,1000)**2 < 5
assert F(5916,1000)**2 < 35
assert F(935,1000)**2 < F(7,8)
assert F(157,100)*F(935,1000) > F(1137,1000)**2
assert F(2773,2500)**768 > 2**95*7**7
high_margin = F(1000,1137)*F(64,63)*F(112,111)*F(2773,2500)
assert high_margin == F(5679104,5679315) < 1

for n in range(3,10001):
    if n <= 5:
        assert F(n+1,234*n) <= F(2,351)
    else:
        assert F(n+1,128*n) <= F(7,768)
print("PASS: 16 exact rational certificates; exponent bounds for n=3..10000")
