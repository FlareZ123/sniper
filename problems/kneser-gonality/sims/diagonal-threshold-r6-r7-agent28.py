from fractions import Fraction
from math import comb

# Sixth-last diagonal: r=6, n0=7(k-5), k>=10.
k = 10
n = 7 * (k - 5)
N = comb(n, k)
B = sum(comb(k, j) * comb(n - k, j) for j in range(7))
assert (N, B) == (183579396, 53526011)
assert N > 2 * B
B_growth_6 = Fraction(11, 5) * Fraction(comb(31, 6), comb(25, 6))
N_growth_6 = Fraction(42, 11) * Fraction(7, 6) ** 6
assert B_growth_6 == Fraction(105183, 11500)
assert N_growth_6 == Fraction(823543, 85536)
assert N_growth_6 > B_growth_6
m = 6 * k - 32
excess_6 = (k - 4) * comb(m, 5) + comb(m, 4) - comb(m + 2, 6)
assert excess_6 == comb(m, 5) // 6 and comb(m, 5) % 6 == 0

# Seventh-last diagonal: r=7, n0=8(k-6), k>=11.
values = {}
for k in (11, 12):
    n = 8 * (k - 6)
    N = comb(n, k)
    B = sum(comb(k, j) * comb(n - k, j) for j in range(8))
    values[k] = (N, B)
assert values[11] == (2311801440, 797844840)
assert values[12] == (69668534468, 8740470820)
assert values[11][0] > 2 * values[11][1]
assert Fraction(values[12][0], values[11][0]) == Fraction(1905803, 63240)
assert Fraction(values[12][1], values[11][1]) == Fraction(437023541, 39892242)
assert Fraction(values[12][0], values[11][0]) > Fraction(values[12][1], values[11][1])
B_growth_7 = Fraction(13, 6) * Fraction(comb(43, 7), comb(36, 7))
N_growth_7 = Fraction(56, 13) * Fraction(8, 7) ** 7
assert B_growth_7 == Fraction(209456741, 25043040)
assert N_growth_7 == Fraction(16777216, 1529437)
assert N_growth_7 > B_growth_7
m = 7 * 11 - 44
excess_7 = (11 - 5) * comb(m, 6) + comb(m, 5) - comb(m + 2, 7)
assert excess_7 == comb(m, 6) // 7 and comb(m, 6) % 7 == 0

print("r=6: N10=183579396, B10=53526011; exact growth comparison and obstruction PASS")
print("r=7: N11=2311801440, B11=797844840; N12/B12 bridge, growth comparison and obstruction PASS")


# Eighth-last diagonal: r=8, n0=9(k-7), k>=12.
values = {}
for k in (12, 13, 14):
    n = 9 * (k - 7)
    N = comb(n, k)
    B = sum(comb(k, j) * comb(n - k, j) for j in range(9))
    values[k] = (N, B)
assert values[12] == (28760021745, 11488973145)
assert values[13] == (1108176102180, 170305398693)
assert values[14] == (37387265592825, 1695127819617)
assert values[12][0] > 2 * values[12][1]
for k in (12, 13):
    assert Fraction(values[k + 1][0], values[k][0]) > Fraction(values[k + 1][1], values[k][1])
B_growth_8 = Fraction(15, 7) * Fraction(comb(57, 8), comb(49, 8))
N_growth_8 = Fraction(24, 5) * Fraction(9, 8) ** 8
assert B_growth_8 == Fraction(250365375, 31887338)
assert N_growth_8 == Fraction(129140163, 10485760)
assert N_growth_8 > B_growth_8
m = 8 * 12 - 58
excess_8 = (12 - 6) * comb(m, 7) + comb(m, 6) - comb(m + 2, 8)
assert excess_8 == comb(m, 7) // 8 and comb(m, 7) % 8 == 0

print("r=8: N12=28760021745, B12=11488973145; two bridge ratios, growth comparison and obstruction PASS")


# Ninth-last diagonal: r=9, n0=10(k-8), k>=13.
values = {}
for k in (13, 14, 15, 16):
    n = 10 * (k - 8)
    N = comb(n, k)
    B = sum(comb(k, j) * comb(n - k, j) for j in range(10))
    values[k] = (N, B)
assert values[13] == (354860518600, 160903965600)
assert values[14] == (17345898649800, 3203955813365)
assert values[15] == (721480692460864, 41120699309284)
assert values[16] == (26958221130508525, 379770626906385)
assert values[13][0] > 2 * values[13][1]
for k in (13, 14, 15):
    assert Fraction(values[k + 1][0], values[k][0]) > Fraction(values[k + 1][1], values[k][1])
B_growth_9 = Fraction(17, 8) * Fraction(comb(73, 9), comb(64, 9))
N_growth_9 = Fraction(90, 17) * Fraction(10, 9) ** 9
assert B_growth_9 == Fraction(1650394364905, 220324676096)
assert N_growth_9 == Fraction(10000000000, 731794257)
assert N_growth_9 > B_growth_9
m = 9 * 13 - 74
excess_9 = (13 - 7) * comb(m, 8) + comb(m, 7) - comb(m + 2, 9)
assert excess_9 == comb(m, 8) // 9 and comb(m, 8) % 9 == 0

print("r=9: N13=354860518600, B13=160903965600; three bridge ratios, growth comparison and obstruction PASS")


# Tenth-last diagonal: r=10, n0=11(k-9), k>=15.
values = {}
for k in (15, 16):
    n = 11 * (k - 9)
    N = comb(n, k)
    B = sum(comb(k, j) * comb(n - k, j) for j in range(11))
    values[k] = (N, B)
assert values[15] == (268367258592576, 58538367350606)
assert values[16] == (13670731806006660, 963891027929907)
assert values[15][0] > 2 * values[15][1]
assert Fraction(values[16][0], values[15][0]) == Fraction(175833871045, 3451757712)
assert Fraction(values[16][1], values[15][1]) == Fraction(87626457084537, 5321669759146)
assert Fraction(values[16][0], values[15][0]) > Fraction(values[16][1], values[15][1])
B_growth_10 = Fraction(17, 7) * Fraction(comb(71, 10), comb(61, 10))
N_growth_10 = Fraction(88, 17) * Fraction(11, 10) ** 10
assert B_growth_10 == Fraction(3920852596, 315304791)
assert N_growth_10 == Fraction(285311670611, 21250000000)
assert N_growth_10 > B_growth_10
m = 10 * 15 - 92
excess_10 = (15 - 8) * comb(m, 9) + comb(m, 8) - comb(m + 2, 10)
assert excess_10 == comb(m, 9) // 10 and comb(m, 9) % 10 == 0

print("r=10: N15=268367258592576, B15=58538367350606; bridge ratio, growth comparison and obstruction PASS")


# Eleventh-last diagonal: r=11, n0=12(k-10), k>=16.
values = {}
for k in (16, 17, 18):
    n = 12 * (k - 10)
    N = comb(n, k)
    B = sum(comb(k, j) * comb(n - k, j) for j in range(12))
    values[k] = (N, B)
assert values[16] == (4116305022165108, 1043427493260603)
assert values[17] == (255485622301674660, 21943152500716020)
assert values[18] == (13677886187371180080, 312591704767902080)
assert values[16][0] > 2 * values[16][1]
for k in (16, 17):
    assert Fraction(values[k + 1][0], values[k][0]) > Fraction(values[k + 1][1], values[k][1])
B_growth_11 = Fraction(19, 8) * Fraction(comb(89, 11), comb(78, 11))
N_growth_11 = Fraction(108, 19) * Fraction(12, 11) ** 11
assert B_growth_11 == Fraction(89509010313, 8027534060)
assert N_growth_11 == Fraction(80244904034304, 5420921741609)
assert N_growth_11 > B_growth_11
m = 11 * 16 - 112
excess_11 = (16 - 9) * comb(m, 10) + comb(m, 9) - comb(m + 2, 11)
assert excess_11 == comb(m, 10) // 11 and comb(m, 10) % 11 == 0

print("r=11: N16=4116305022165108, B16=1043427493260603; two bridge ratios, growth comparison and obstruction PASS")
