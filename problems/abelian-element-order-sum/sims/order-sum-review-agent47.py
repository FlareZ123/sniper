from itertools import product
from math import gcd, lcm, prod
from collections import Counter

G = [(32, 4, 4, *([2]*7)), (9,)*4, (49,)]
H = [(256, *([2]*8)), (9, *([3]*6)), (7, 7)]
expected = [[1406975,58561,2101], [11185151,45925,337]]
def residue_hist(factors):
    return Counter(lcm(*(m//gcd(m,a) for m,a in zip(factors,x)))
                   for x in product(*(range(m) for m in factors)))
def convolution_hist(factors):
    hist = Counter({1:1})
    for m in factors:
        cyclic = Counter(m//gcd(m,a) for a in range(m))
        nxt = Counter()
        for a,u in hist.items():
            for b,v in cyclic.items():
                nxt[lcm(a,b)] += u*v
        hist = nxt
    return hist
for groups, sums, exponent in zip((G,H), expected, (14112,16128)):
    actual = []
    for factors in groups:
        h = residue_hist(factors)
        assert h == convolution_hist(factors)
        assert sum(h.values()) == prod(factors)
        s = sum(k*v for k,v in h.items())
        print(factors, sorted(h.items()), s)
        actual.append(s)
    assert actual == sums
    assert prod(prod(f) for f in groups) == 21069103104
    assert prod(actual) == 173109506110475
    assert lcm(*(m for f in groups for m in f)) == exponent
print("PASS: both group orders, exact sum collision, and distinct exponents")
