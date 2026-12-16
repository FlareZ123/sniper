#!/usr/bin/env python3
"""Exact certificate: A15's 981-bit cofactor has no sixth-power prime divisor.
No external libraries, probabilistic primality tests, or full factorization.
The prime-order and Lucas congruence arguments are in the companion note.
"""
from math import gcd, isqrt, lcm, prod

C = 14988387633294898846248416184785329682333752545872402193259746473481959110434031545716232445170548362798342760528273081635967084906945879586717948072580598805813985447360788191259774018967684983576471508800931596301099613974282703443959810294964694518707036641604872363801104891080173449157946889
P0 = 4646118447151
P1 = 18795234122991601675617311
N = C // (P0 * P1)
assert C == P0 * P1 * N
assert gcd(P0, P1) == gcd(P0, N) == gcd(P1, N) == 1
assert 12000000**6 > max(P0, P1)
# A15's independent complete sieve excludes primes <= 12000000 from C.
# Reproduce this fact here too, using an exact Eratosthenes sieve.
lim = 12000000
sieve = bytearray(b'\x01') * (lim + 1)
sieve[:2] = b'\x00\x00'
for p in range(2, isqrt(lim) + 1):
    if sieve[p]:
        sieve[p*p::p] = b'\x00' * ((lim-p*p)//p+1)
assert all(C % p for p in range(2, lim+1) if sieve[p])

# Fully verified small prime powers dividing N-1 and N+1, respectively.
fm = {2: (3, 3), 257: (1, 2), 8329: (1, 2), 4567: (1, 2), 48413: (1, 2)}
fp = {2: 1, 3: 1, 5: 2, 7: 2, 1001563: 1, 6666449: 1, 18137359: 1}
for q in set(fm) | set(fp):
    assert q >= 2 and all(q % d for d in range(2, isqrt(q)+1))
A = prod(q**e for q, (e, _) in fm.items())
B = prod(q**e for q, e in fp.items())
assert A == 3786247323524504 and (N-1) % A == 0
assert B == 890090614506281766617550 and (N+1) % B == 0
# Every prime r|N satisfies r=1 mod A (multiplicative order).
for q, (e, a) in fm.items():
    assert pow(a, N-1, N) == 1
    assert gcd(pow(a, (N-1)//q, N)-1, N) == 1

# Lucas sequence U_0=0, U_1=1, U_k=P U_{k-1}-Q U_{k-2}.
# Binary matrix exponentiation modulo N, with lower-left entry U_k.
def matmul(a, b):
    return ((a[0]*b[0]+a[1]*b[2])%N, (a[0]*b[1]+a[1]*b[3])%N,
            (a[2]*b[0]+a[3]*b[2])%N, (a[2]*b[1]+a[3]*b[3])%N)

def lucas(k, p=1, q=28):
    a, r = (p%N, -q%N, 1, 0), (1, 0, 0, 1)
    while k:
        if k & 1:
            r = matmul(r, a)
        a = matmul(a, a)
        k >>= 1
    return r[2]

P, Q, D = 1, 28, -111
assert D == P*P-4*Q and gcd(2*Q*D,N) == 1
assert lucas(N+1) == 0
for q in fp:
    assert gcd(lucas((N+1)//q), N) == 1
# Every prime r|N satisfies r=+1 or -1 mod B (root-ratio order).
L = lcm(A, B)
assert L == 1685051603434345196605206132018310722600
bound = 7454802631623611664351925186831970383222381
assert bound**6 <= N < (bound+1)**6
# Enumerate ALL integers >=2 in the two CRT classes up to the exact sixth root.
g = gcd(A,B)
count = 0
for sign in (1, -1):
    assert (sign-1) % g == 0
    k = ((sign-1)//g * pow(A//g,-1,B//g)) % (B//g)
    r = 1+A*k
    assert 0 < r <= L and (r-1)%A == (r-sign)%B == 0
    assert r == (1 if sign == 1 else 293472415133635707392761858211732986049)
    if r < 2:
        r += L
    for d in range(r, bound+1, L):
        assert N % d**6 != 0
        count += 1
assert count == 8848
print('PASS: C has no sixth-power prime divisor; 8848 CRT candidates checked.')
