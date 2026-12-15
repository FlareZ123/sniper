from fractions import Fraction as F

# n=4, p>=84: H_4 has determinant magnitude 4^2.
assert F(37,25)**4 < F(157,50)**2/2
assert F(36,25)**168 > 2**73*7**5
h4_margin = F(25,37)*F(64,63)*F(112,111)*F(36,25)
assert h4_margin == F(258048,258741) < 1

# n=8: exact starting point for the Sylvester power-of-two family.
assert F(42,25)**8 < 2*F(157,50)**4/3
# For n=2m, m>=8, the integral factorial estimate reduces the radial
# lower bound to pi*e/3 > (42/25)^2; 9^(1/8) < 4/3.
assert F(42,25)**2 < F(157,50)*F(27,10)/3
assert 9 < F(4,3)**8

# For every n=2^k>=8 and p>=15n, these are the uniform exponent bounds.
assert F(163,100)**240 > 2**141*7**9
h_power_two_margin = F(25,42)*F(64,63)*F(112,111)*F(163,100)
assert h_power_two_margin == F(29209600,29370600) < 1
print("PASS: eight exact Hadamard-family rational certificates")
