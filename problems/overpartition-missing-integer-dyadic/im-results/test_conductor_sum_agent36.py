import math
import random
from itertools import product

def primes_up_to(n):
    sieve = [True] * (n + 1)
    sieve[0] = sieve[1] = False
    for p in range(2, math.isqrt(n) + 1):
        if sieve[p]:
            for k in range(p * p, n + 1, p):
                sieve[k] = False
    return [p for p, ok in enumerate(sieve) if ok]

PRIMES = [p for p in primes_up_to(500) if p % 8 in (1, 7)]

def v2(n):
    assert n > 0
    return (n & -n).bit_length() - 1

def geom(p, n):
    return sum(p ** j for j in range(n))

def lcm(a, b):
    return a // math.gcd(a, b) * b

def direct_excess(omega_D, K_D, ramified, nonramified, kJ):
    total = 0
    for ep in product(*[range(a + 1) for _, a in ramified]):
        R = math.prod(p ** e for (p, _), e in zip(ramified, ep))
        for eq in product(*[range(1, a + 1) for _, _, a, _ in nonramified]):
            G = R
            for (q, chi, _, _), e in zip(nonramified, eq):
                G *= q ** (e - 1) * (q - chi)
            den = 2 ** len(nonramified) * kJ
            assert G % den == 0
            K_m = K_D * (G // den)
            total += 2 ** (omega_D + len(nonramified) - 1) * (K_m - 1)
    return total

def closed_excess(omega_D, K_D, ramified, nonramified, kJ):
    R = math.prod(geom(p, a + 1) for p, a in ramified)
    N = math.prod(a + 1 for _, a in ramified)
    A = math.prod(a for _, _, a, _ in nonramified)
    Ls = [
        ((q - chi) // 2) * geom(q, a)
        for q, chi, a, _ in nonramified
    ]
    product_L = math.prod(Ls)
    assert product_L % kJ == 0
    return 2 ** (omega_D + len(nonramified) - 1) * (
        K_D * R * (product_L // kJ) - N * A
    )

def legendre(a, p):
    x = pow(a % p, (p - 1) // 2, p)
    return 1 if x == 1 else -1

rng = random.Random(360215)
for _ in range(5000):
    omega_D = rng.choice((1, 2, 3))
    j = rng.randrange(0, 4 - omega_D)
    K_D = rng.randrange(1, 100)
    ramified = []
    used = set()
    for __ in range(omega_D):
        p = rng.choice([x for x in PRIMES if x not in used])
        used.add(p)
        ramified.append((p, rng.randrange(0, 5)))
    nonramified = []
    for __ in range(j):
        q = rng.choice([x for x in PRIMES if x not in used])
        used.add(q)
        chi = rng.choice((-1, 1))
        divisors = [d for d in range(1, q - chi + 1, 2) if (q - chi) % d == 0]
        r = rng.choice(divisors)
        nonramified.append((q, chi, rng.randrange(1, 5), r))
    kJ = 1
    for _, _, _, r in nonramified:
        kJ = lcm(kJ, r)
    assert direct_excess(omega_D, K_D, ramified, nonramified, kJ) == \
           closed_excess(omega_D, K_D, ramified, nonramified, kJ)

for q in PRIMES:
    for D in range(1, 500):
        if D % q == 0:
            continue
        eps = legendre(D, q)
        chi = legendre(-D, q)
        split = eps == 1
        delta = v2(q - chi) - 1
        assert (delta >= 2) == split
        for a in range(1, 13):
            L = ((q - chi) // 2) * geom(q, a)
            if split:
                assert L % 4 == 0
                assert L % 2 == 0
            else:
                assert L % 2 == a % 2
                if q % 8 == 1:
                    assert L % 4 == a % 4
                else:
                    assert L % 4 == 3 * (a % 2) % 4

for p in PRIMES:
    for a in range(20):
        R = geom(p, a + 1)
        expected = (a + 1) % 8 if p % 8 == 1 else (1 if a % 2 == 0 else 0)
        assert R % 8 == expected

print("PASS: 5,000 conductor-sum identities; split/inert local residues; ramified sums modulo 8")
