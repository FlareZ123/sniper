#!/usr/bin/env python3
"""Exact semiprime rank/factorization witnesses for the k=5 3/5 strip."""
from math import gcd, isqrt, prod

MR = (2, 325, 9375, 28178, 450775, 9780504, 1795265022)
SMALL = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37)

def prime64(n):
    if n < 2 or n >= 1 << 64:
        return False
    for p in SMALL:
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for base in MR:
        a = base % n
        if not a:
            continue
        x = pow(a, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True

def legendre(a, q):
    x = pow(a % q, (q - 1) // 2, q)
    return 0 if x == 0 else (1 if x == 1 else -1)

def lucas(U, Q, nmax):
    L = [0, 1]
    for _ in range(2, nmax + 1):
        L.append(U * L[-1] - Q * L[-2])
    return L

def class_number(D):
    forms = []
    for a in range(1, isqrt(D // 3) + 2):
        for b in range(-a, a + 1):
            num = b * b + D
            if num % (4 * a):
                continue
            c = num // (4 * a)
            if a > c or gcd(a, gcd(b, c)) != 1:
                continue
            if (abs(b) == a or a == c) and b < 0:
                continue
            forms.append((a, b, c))
    return len(forms)

def check_factor_data(D, L, rank_factors):
    rows = []
    for rank, factors in rank_factors:
        for q in factors:
            assert q < 1 << 64 and prime64(q) and gcd(q, D) == 1
            first = next((r for r in range(1, rank + 1) if L[r] % q == 0), 0)
            assert first == rank
            dchi, ndchi = legendre(D, q), legendre(-D, q)
            assert q % (2 * rank) == ndchi % (2 * rank)
            rows.append((rank, q, dchi, ndchi, q % (2 * rank)))
    return rows

# D=119=7*17: h_D=5 from 3^2+119=2^7.
D119, h119 = 119, 5
assert 7 * 17 == D119 and D119 % 8 == 7
assert all((1 << (h + 2)) < D119 for h in (1, 3))
assert 3 * 3 + D119 == 1 << (h119 + 2)
L119 = lucas(3, 1 << 5, 9)
assert [L119[n] for n in (3, 9)] == [-23, -813119]
P119_9 = abs(L119[9] // L119[3])
assert P119_9 == 35353 and P119_9 == prod((35353,))
H119 = class_number(D119)
assert H119 == 10
K119 = H119 // (h119 * 2)
N119 = prod(v + 1 for v in (0, 0))
assert K119 == N119 == 1
rows119 = check_factor_data(D119, L119, ((9, (35353,)),))
O119 = 1
J119 = int(legendre(D119, 35353) == -1)
assert (O119, J119, K119 % 2) == (1, 0, 1)
assert (O119 + (K119 % 2) * J119) % 2 == 1

# D=2047=23*89: h_D=9 from 1^2+2047=2^11.
D2047, h2047 = 2047, 9
assert 23 * 89 == D2047 and D2047 % 8 == 7
assert all((1 << (h + 2)) < D2047 for h in (1, 3, 5, 7))
assert 1 + D2047 == 1 << (h2047 + 2)
L2047 = lucas(1, 1 << 9, 45)
assert [L2047[n] for n in (3, 5, 9, 15, 45)] == [
    -511, 260609, 67381228033, -8723387700510988799,
    218984415906920914155983879634337161706775322477943118342657,
]
P5 = abs(L2047[5])
P9 = abs(L2047[9] // L2047[3])
P45 = abs((L2047[45] * L2047[3]) // (L2047[15] * L2047[9]))
PAIR = P9 * P45
FACTORS_5 = (260609,)
FACTORS_9 = (17, 7756559)
FACTORS_45 = (4591, 32873311, 7996049, 157755251359169)
assert P5 == 260609 and P9 == 131861503
assert P45 == 190375042357612625549364185518081
assert PAIR == 25103139218963464296715362196784994335743
assert PAIR == abs(L2047[45] // L2047[15])
assert prod(FACTORS_5) == P5 and prod(FACTORS_9) == P9 and prod(FACTORS_45) == P45
H2047 = class_number(D2047)
assert H2047 == 18
K2047 = H2047 // (h2047 * 2)
N2047 = prod(v + 1 for v in (0, 0))
assert K2047 == N2047 == 1
rows2047 = check_factor_data(D2047, L2047, (
    (5, FACTORS_5), (9, FACTORS_9), (45, FACTORS_45)))

# At a=1,j=0, D=2047 contributes 0 across relative ranks 1 and 5.
O5 = len(FACTORS_5) % 2
J5 = sum(legendre(D2047, q) == -1 for q in FACTORS_5) % 2
assert (O5, J5) == (1, 1)
assert (O5 + K2047 % 2 * J5) % 2 == 0
# At a=1,j=1, it contributes 1 across relative ranks 9 and 45.
O9 = len(FACTORS_9) % 2
J9 = sum(legendre(D2047, q) == -1 for q in FACTORS_9) % 2
O45 = len(FACTORS_45) % 2
J45 = sum(legendre(D2047, q) == -1 for q in FACTORS_45) % 2
positive2047 = sum(legendre(D2047, q) == 1 for q in FACTORS_9 + FACTORS_45) % 2
assert (O9, J9, O45, J45) == (0, 1, 0, 0)
assert (O9 + K2047 % 2 * J9 + O45 + K2047 % 2 * J45) % 2 == 1
assert positive2047 == 1

# D=959=7*137: h_D=9 from 33^2+959=2^11.
D959, h959 = 959, 9
assert 7 * 137 == D959 and D959 % 8 == 7
assert all((1 << (h + 2)) < D959 for h in (1, 3, 5, 7))
assert 33 * 33 + D959 == 1 << (h959 + 2)
L959 = lucas(33, 1 << 9, 45)
assert [L959[n] for n in (3, 9, 15, 45)] == [
    577, 48106955521, -12840231768190069823,
    352379479590507691236266308467285971682640398127593298392961,
]
P959_9 = abs(L959[9] // L959[3])
P959_45 = abs((L959[45] * L959[3]) // (L959[15] * L959[9]))
FACTORS_959_9 = (17, 4904369)
FACTORS_959_45 = (991, 52011993689, 6385994369281565641)
assert P959_9 == 83374273 and P959_45 == 329158964143564766635477658492159
assert prod(FACTORS_959_9) == P959_9 and prod(FACTORS_959_45) == P959_45
H959 = class_number(D959)
assert H959 == 36
K959 = H959 // (h959 * 2)
N959 = prod(v + 1 for v in (0, 0))
assert K959 == 2 and N959 == 1
rows959 = check_factor_data(D959, L959, ((9, FACTORS_959_9), (45, FACTORS_959_45)))
O959_9 = len(FACTORS_959_9) % 2
J959_9 = sum(legendre(D959, q) == -1 for q in FACTORS_959_9) % 2
O959_45 = len(FACTORS_959_45) % 2
J959_45 = sum(legendre(D959, q) == -1 for q in FACTORS_959_45) % 2
assert (O959_9, J959_9, O959_45, J959_45) == (0, 0, 1, 0)
assert (O959_9 + K959 % 2 * J959_9 + O959_45 + K959 % 2 * J959_45) % 2 == 1

print("SEMIPRIME 3/5 STRIP WITNESSES: PASS")
print("D=119: h=5,H=10,K=1,N=1; P_D(9)=35353; (D/q)=+1; correction at t=45 is 1")
for row in rows119:
    print("D=119 rank,q,(D/q),(-D/q),q mod 2rank:", *row)
print("D=2047: h=9,H=18,K=1,N=1")
print("P_D(5)=", P5, "P_D(9)=", P9, "P_D(45)=", P45)
print("paired product P_D(9)P_D(45)=", PAIR)
for row in rows2047:
    print("D=2047 rank,q,(D/q),(-D/q),q mod 2rank:", *row)
print("D=2047 pair correction at a=1,j=0 (ranks 1,5)=0")
print("D=2047 pair correction at a=1,j=1 (ranks 9,45)=1")
print("D=959: h=9,H=36,K=2,N=1; P9=", P959_9, "P45=", P959_45)
for row in rows959:
    print("D=959 rank,q,(D/q),(-D/q),q mod 2rank:", *row)
print("D=959 pair correction at a=1,j=1 (eta=0, ranks 9,45)=1")
