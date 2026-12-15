#!/usr/bin/env python3
"""Exact rank/factorization certificate for D=2047 in the k=5 3/5 strip."""
from math import gcd, isqrt, prod

D, Q, H = 2047, 1 << 9, 9
assert 23 * 89 == D
assert all((1 << (h + 2)) < D for h in (1, 3, 5, 7))
assert 1 + D == 1 << (H + 2)
N_D = prod(v + 1 for v in (0, 0))
assert N_D == 1

# alpha=(1+sqrt(-D))/2 has trace 1 and norm 512.
L = [0, 1]
for _ in range(2, 46):
    L.append(L[-1] - Q * L[-2])
assert [L[n] for n in (3, 9, 15, 45)] == [
    -511, 67381228033, -8723387700510988799,
    218984415906920914155983879634337161706775322477943118342657,
]
assert L[9] % L[3] == 0
assert (L[45] * L[3]) % (L[15] * L[9]) == 0
P9 = abs(L[9] // L[3])
P45 = abs((L[45] * L[3]) // (L[15] * L[9]))
PAIR = P9 * P45
assert P9 == 131861503
assert P45 == 190375042357612625549364185518081
assert PAIR == 25103139218963464296715362196784994335743
assert PAIR == abs(L[45] // L[15])

FACTORS_9 = (17, 7756559)
FACTORS_45 = (4591, 32873311, 7996049, 157755251359169)
assert prod(FACTORS_9) == P9 and prod(FACTORS_45) == P45

# Deterministic Miller-Rabin bases for all n < 2^64.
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

def exact_rank(q):
    for r in range(1, 46):
        if L[r] % q == 0:
            return r
    return 0

rows = []
for rank, factors in ((9, FACTORS_9), (45, FACTORS_45)):
    for q in factors:
        assert q < 1 << 64 and prime64(q) and gcd(q, D) == 1
        assert exact_rank(q) == rank
        dchi, ndchi = legendre(D, q), legendre(-D, q)
        assert q % (2 * rank) == ndchi % (2 * rank)
        rows.append((rank, q, dchi, ndchi, q % (2 * rank)))

# Reduced primitive positive definite forms of discriminant -2047.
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
assert len(forms) == 18
K_D = len(forms) // (H * 2)
eta_D = K_D % 2
assert K_D == eta_D == 1

O9 = len(FACTORS_9) % 2
J9 = sum(legendre(D, q) == -1 for q in FACTORS_9) % 2
O45 = len(FACTORS_45) % 2
J45 = sum(legendre(D, q) == -1 for q in FACTORS_45) % 2
positive = sum(legendre(D, q) == 1 for q in FACTORS_9 + FACTORS_45) % 2
assert (O9, J9, O45, J45) == (0, 1, 0, 0)
assert (N_D * (O9 + eta_D * J9 + O45 + eta_D * J45)) % 2 == 1
assert positive == 1

print("D=2047 SEMIPRIME STRIP WITNESS: PASS")
print("h_D=9; H(-D)=18; K_D=1; N_D=1; eta_D=1")
print("L3,L9,L15,L45:", *(L[n] for n in (3, 9, 15, 45)))
print("P_D(9) =", P9, "=", FACTORS_9)
print("P_D(45) =", P45, "=", FACTORS_45)
print("paired product =", PAIR)
for row in rows:
    print("rank,q,(D/q),(-D/q),q mod 2rank:", *row)
print("(O9,J9,O45,J45) =", (O9, J9, O45, J45))
print("paired B-correction parity = 1")
print("positive-increment prime-factor parity =", positive)
