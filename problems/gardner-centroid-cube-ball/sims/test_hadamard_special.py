from fractions import Fraction as F

# n=4, p>=84: H_4 has determinant magnitude 4^2.
assert F(37,25)**4 < F(157,50)**2/2
assert F(36,25)**168 > 2**73*7**5
h4_margin = F(25,37)*F(64,63)*F(112,111)*F(36,25)
assert h4_margin == F(258048,258741) < 1

# n=8, p>=120: H_8 has determinant magnitude 8^4.
assert F(42,25)**8 < 2*F(157,50)**4/3
assert F(163,100)**240 > 2**141*7**9
h8_margin = F(25,42)*F(64,63)*F(112,111)*F(163,100)
assert h8_margin == F(29209600,29370600) < 1
print("PASS: six exact Hadamard-special rational certificates")
