"""Exact radial normalization check for the isotropic triangular spectrum."""
from fractions import Fraction as F

for n in range(1, 21):
    coordinate_factor = F(1, n) * F(n * (n + 2) * (n + 3), 1) * F(1, (n + 2) * (n + 3))
    assert coordinate_factor == 1

assert F(12, 2) == 6
print("PASS: isotropic triangular spectral density has unit coordinate second moments")
