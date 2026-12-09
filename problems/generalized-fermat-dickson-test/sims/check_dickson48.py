"""Exact standard-library replay of MO 311457 higher-exponent witnesses.
Discovery may use probable-prime tests; this verifier does not.
"""
from math import gcd

# n, b, a proper divisor p, and modular exponent seeds in p and N/p.
WITNESSES = (
    (3, 546, 257, 3, 6),
    (4, 2655466, 1376257, 5, 3),
    (5, 178481526078, 184683593729, 3, 3),
    (6, 1256553494684964508934, 461168601842738790401, 3, 5),
)


def jacobi(a, n):
    assert n > 0 and n % 2 == 1
    a %= n
    s = 1
    while n != 1 and a:
        if a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                s = -s
        else:
            if a % 4 == n % 4 == 3:
                s = -s
            a, n = n % a, a
    return s if n == 1 else 0


def dickson(k, a, n):
    # Maintain (D_j(a), D_(j+1)(a)) and read binary digits of k.
    a %= n
    u, v = 2 % n, a
    for bit in bin(k)[2:]:
        x, y, z = (u*u-2) % n, (u*v-a) % n, (v*v-2) % n
        u, v = (y, z) if bit == '1' else (x, y)
    return u


def linear(k, a, n):
    u, v = 2 % n, a % n
    for _ in range(k):
        u, v = v, (a*v-u) % n
    return u


def witness(n, b, p, g1, g2):
    m = 1 << n
    N = b**m + 1
    assert b > 0 and b % 4 == 2 and n >= 2 and 1 < p < N and N % p == 0
    q = N // p
    H = 1 << m
    assert (p-1) % H == (q-1) % H == 0 and gcd(p, q) == 1
    z1, z2 = pow(g1, (p-1)//H, p), pow(g2, (q-1)//H, q)
    z = z2 + q*((z1-z2)*pow(q, -1, p) % p)
    w = pow(z, -1, N)
    a = (z+w) % N
    assert 2 < a < N and (z*w) % N == 1
    assert pow(z, H//2, N) == N-1
    assert jacobi(a-2, N) == jacobi(a+2, N) == -1
    r = dickson(b//2, dickson(b//2, a, N), N)
    if n == 3:
        assert r == linear(b//2, linear(b//2, a, N), N)
    for _ in range(m-2):
        r = dickson(b, r, N)
    assert r == 0
    if n == 3:
        s = linear(b//2, linear(b//2, a, N), N)
        for _ in range(m-2):
            s = linear(b, s, N)
        assert s == 0 and a == 7220392228790861567530
    print(f'n={n} b={b} p={p} digits={len(str(N))}: exact PASS')
    return N, a, z, w

# Entry i corresponds to b=2*(i+1). Positive entry d is a bad proper divisor;
# negative entry -g is a Lucas primality certificate for N=b^8+1.
MIN3 = (
    -3, -3, 17, 97, 17, 17, 17, 641, 97, 17, 17, 17, 3617, 17, 337, 257, 47441, 353, 539089, 17, 113,
    17, 17, 17, 193, 977, 17, 17, 17, 353, 17, 193, 37057, 881, 97, 12110113, 17, 241, 17, 17, 17, 673,
    149921, 17, 17, 17, 593, 17, 1249, 353, 4159042961, 1201, 18049, 17, 487793, 17, 17, 17, -3, 285553,
    17, 17, 17, 257, 17, -15, 3697, 769, 8273, -11, 17, 153953, 17, 17, 17, -3, 13457, 17, 17, 17,
    578528833, 17, 193, 433, 1153, 16369, 460634561, 17, 113, 17, 17, 17, 97, 9590593, 17, 17, 17, 193,
    17, 52682401, 97, 1009, 97, -3, 17, 97, 17, 17, 17, 193, 40129, 17, 17, 17, 4129, 17, 6292177, 4177,
    433, -14, -3, 17, 11271521, 17, 17, 17, 401, 274177, 17, 17, 17, 97, 17, 113, 326257, 173398289,
    113, 4049, 17, 268721, 17, 17, 17, -31, -3, 17, 17, 17, 881, 17, 12734017, 113, -5, 36913, 16673,
    17, 8161, 17, 17, 17, 193, 30894471809, 17, 17, 17, 134081, 17, 193, 3361, 866161, 2753, 3041, 17,
    2113, 17, 17, 17, 241, 1201, 17, 17, 17, 4993441, 17, 97, 449, 113, 97, -5, 17, 12522593, 17, 17,
    17, 1409, -3, 17, 17, 17, 97, 17, 113, 97, 9521, 113, 113, 17, 3169, 17, 17, 17, 15601, -5, 17, 17,
    17, -5, 17, 241, 576881, -3, 2042129, 1777, 17, 193, 17, 17, 17, 97, 2609, 17, 17, 17, 1103873, 17,
    8849, 6689, 12721, 1889, 1217, 17, 449, 17, 17, 17, 113, 113, 17, 17, 17, 28753, 17, 577, -3, -23,
    97, 17729, 17, 35729, 17, 17, 17, 241, 337, 17, 17, 17, 3313, 17, -11, -5, 156833,
)


def prime_factors(x):
    d = 2
    while d*d <= x:
        if x % d == 0:
            yield d
            while x % d == 0:
                x //= d
        d += 1
    if x > 1:
        yield x


def check_minimum():
    assert len(MIN3) == 272
    primes = bad = 0
    for i, d in enumerate(MIN3, 1):
        b = 2*i
        N = b**8 + 1
        h = 8*((b & -b).bit_length()-1)
        if d > 0:
            assert 1 < d < N and N % d == 0 and d % (1 << h) != 1
            bad += 1
        else:
            g = -d
            assert pow(g, N-1, N) == 1
            for ell in prime_factors(b):
                assert gcd(pow(g, (N-1)//ell, N)-1, N) == 1
            primes += 1
    assert (primes, bad) == (21, 251)
    print('n=3 minimum: all 272 smaller even positive bases excluded (21 prime, 251 bad divisor)')


if __name__ == '__main__':
    for row in WITNESSES:
        witness(*row)
    check_minimum()
