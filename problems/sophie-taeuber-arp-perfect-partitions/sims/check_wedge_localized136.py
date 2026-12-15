"""Exact diagnostics for pointwise radius induction; not the geometric proof."""
from fractions import Fraction as F
from random import Random
from math import ceil, factorial, comb

L0 = 128
LAM = 4096 * L0
rng = Random(136)
for _ in range(5000):
    k = rng.randint(1, 150)
    beta = F(1, rng.randint(4, 1000) * (k + 2))
    d = rng.randint(2, 200) * LAM * (k + 2)
    b = beta + F(LAM, d)
    assert b * (k + 2) <= 1
    ell = ceil(L0 / (b * (k + 1)))
    delta = ell + 3
    assert 8 * (k + 2) * delta <= d
    # The target [0,k+1] has distance d from each end. All old
    # Q and thick U supports needed by the interpolation fit at d-delta.
    left, right = -d, k + 1 + d
    supports = [(0, k), (ell, ell + k), (-1, k + 3),
                (ell - 3, ell + k + 1)]
    for a, z in supports:
        dd = min(a-left, right-z)
        assert dd >= d-delta > 0
        bb = beta + F(LAM, dd)
        assert bb * (k + 1) <= 1
        assert bb <= 2*b
        assert bb**k <= 2*b**k
    # Check worst-case radius directly, also covers intermediate windows.
    bb = beta + F(LAM, d-delta)
    assert bb * (k+1) <= b * (k+2)
    assert bb**k <= 2*b**k
for k in range(1, 151):
    h = F(factorial(k), (k+1)**2)
    hnext = F(factorial(k+1), (k+2)**2)
    assert F(4, 9)*(k+1) <= hnext/h <= k+1
    mix = sum((F(comb(k,j)*factorial(j)*factorial(k-j),
                 (j+1)**2*(k-j+1)**2) for j in range(1,k)), F(0))
    assert mix <= 8*h
for CU in (1, 2, 7, 1000, 10**8):
    CB = 1024*CU
    ca = F(1, 256*L0*CU)
    for k in range(1, 151):
        gainQ = F(4,L0)+4*L0*CU*(F(1,CB**2*(k+1)**2)+4*ca)
        gainZ = 2*CU*(F(1, CB**2*(k+1))+4*ca)
        assert gainQ < F(4,9) and gainZ < F(4,9)
print('PASS: 5000 rational radius cases, 150 convolution orders, 750 gain bounds')
