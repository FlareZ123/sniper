"""Exact arithmetic replay for Agent 32 independent rainbow review."""
from fractions import Fraction as F

count = 0
worst = F(0)
where = None
for n in range(1, 64):
    d = (3*n+3)//4
    m = n-1-d
    N = 2*d-n+2
    if m <= 0:
        continue
    for j in range(3, n+1):
        if n % j:
            continue
        a = min(j-1, m)
        v = (N+3)//4
        q = 3 if j % 2 else 4
        u = min(v, (N-n//j+q-1)//q)
        p = F(a, 2**u)+F(m-a, 2**v)
        assert p < 1, (n,j,p)
        count += 1
        if p > worst:
            worst, where = p, (n,j)
assert (count, worst, where) == (173, F(7,8), (20,4))
assert F(7,9)**5 > F(1,4)
assert F(3,5)**5 > F(1,16)
for e, power_bound, expected in [(9,F(1,16),F(499,512)),
        (11,F(3,80),F(339,512)),(13,F(9,400),F(5679,12800))]:
    c = e+2
    bound = power_bound*F(1,2)*(2*c+8+F(c+8,16))
    assert bound == expected and bound < 1
    if e >= 11:
        assert bound+F(17,64) < 1
print(count, worst, where, "all rational constants passed")
