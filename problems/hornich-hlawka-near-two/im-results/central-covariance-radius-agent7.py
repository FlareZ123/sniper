from fractions import Fraction as F
checks = {
    "q lower": 3**12 > 2**19,
    "q upper": 3**17 < 2**27,
    "T power": F(1,24)**7 < F(4,9)**27,
    "T cross": 24**10 < F(13,4)**27,
    "half cross": 2**10 < F(13,10)**27,
    "half power": F(1,2)**7 < F(17,20)**27,
    "kappa": F(43,18)**27 < 2**34,
    "s/k": F(12,19)/F(62,81) < F(5,6),
    "C exponent": F(5,6)**17 < F(3,4)**10,
    "2^p": 2**19 < F(20,3)**7,
    "gamma": F(1,9)**7 < F(13,60)**10,
    "middle T": F(2,9)*F(13,4)+F(10,9)*F(4,9)<F(34,27),
    "middle half": F(2,9)*F(13,10)+F(10,9)*F(17,20)<F(34,27),
    "large half": F(2,9)*F(13,10)+F(1,9)*F(17,20)<F(7,18),
    "large one": F(1,3)<F(7,18),
    "central": 2*F(50,27)*F(13,60)*F(100,81)==F(6500,6561),
    "margin": F(61,4*6561)>F(1,500),
}
for name, ok in checks.items():
    assert ok, name
print("PASS", len(checks), "exact rational comparisons")
