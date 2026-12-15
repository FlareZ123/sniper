#!/usr/bin/env python3
"""Exact finite reduction for n = 23^2 * q^e in the c=83 branch.

This script uses the prime-local criterion recorded in
exact-local-criteria-agent59.md.  It computes T_529(1+t) exactly in
Z[t]/(t^2-83), factors the two necessary gcds, and checks every resulting
prime q against the least-nonresidue and p-adic/order conditions.
Only the Python standard library is used.
"""
from math import gcd

C = 83
P = 23
P2 = P * P
D23 = 264
LOWER_PRIMES = (3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41,
                43, 47, 53, 59, 61, 67, 71, 73, 79)


def pair_mul(a, b, c, mod=None):
    u = a[0] * b[0] + c * a[1] * b[1]
    v = a[0] * b[1] + a[1] * b[0]
    if mod is not None:
        u %= mod
        v %= mod
    return (u, v)


def cheb_pair(n, c, mod=None):
    """Return (A,B) for T_n(1+t)=A+B*t, t^2=c."""
    if n < 1:
        if n == 0:
            return (1, 0)
        raise ValueError("n must be nonnegative")
    a = (1, 1)                 # T_1(1+t)
    b = (1 + 2 * c, 4)        # T_2(1+t)
    if mod is not None:
        a = (a[0] % mod, a[1] % mod)
        b = (b[0] % mod, b[1] % mod)
    for bit in bin(n)[3:]:
        aa = pair_mul(a, a, c, mod)
        ab = pair_mul(a, b, c, mod)
        bb = pair_mul(b, b, c, mod)
        even = (2 * aa[0] - 1, 2 * aa[1])
        odd = (2 * ab[0] - 1, 2 * ab[1] - 1)
        next_even = (2 * bb[0] - 1, 2 * bb[1])
        if mod is not None:
            even = (even[0] % mod, even[1] % mod)
            odd = (odd[0] % mod, odd[1] % mod)
            next_even = (next_even[0] % mod, next_even[1] % mod)
        if bit == "0":
            a, b = even, odd
        else:
            a, b = odd, next_even
    return a


def jacobi(a, n):
    if n <= 0 or n % 2 == 0:
        raise ValueError("Jacobi denominator must be positive and odd")
    a %= n
    sign = 1
    while a:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                sign = -sign
        a, n = n, a
        if a % 4 == 3 and n % 4 == 3:
            sign = -sign
        a %= n
    return sign if n == 1 else 0


def is_prime(n):
    if n < 2:
        return False
    small = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37)
    for p in small:
        if n % p == 0:
            return n == p
    d = n - 1
    s = 0
    while d % 2 == 0:
        s += 1
        d //= 2
    # Deterministic for all unsigned 64-bit integers.
    for a in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        a %= n
        if a == 0:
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


def pollard_rho(n):
    if n % 2 == 0:
        return 2
    if n % 3 == 0:
        return 3
    for c in range(1, 1000):
        x = 2 + c
        y = x
        divisor = 1
        while divisor == 1:
            x = (x * x + c) % n
            y = (y * y + c) % n
            y = (y * y + c) % n
            divisor = gcd(abs(x - y), n)
        if divisor != n:
            return divisor
    raise RuntimeError("Pollard-rho failed to split " + str(n))


def factorint(n):
    factors = {}
    def split(m):
        if m == 1:
            return
        if is_prime(m):
            factors[m] = factors.get(m, 0) + 1
            return
        d = pollard_rho(m)
        split(d)
        split(m // d)
    split(abs(n))
    return dict(sorted(factors.items()))


def least_c_is_83(q):
    if jacobi(C, q) != -1:
        return False
    for r in LOWER_PRIMES:
        if r == P or r == q:
            continue
        if jacobi(r, q) == -1:
            return False
    return True


def q_adic_cap(q, s, limit=80):
    """Largest e<=limit for which T_q(x)=1+s*t mod q^e."""
    cap = 0
    for e in range(1, limit + 1):
        modulus = q ** e
        value = cheb_pair(q, C, modulus)
        target = (1 % modulus, s % modulus)
        if value != target:
            break
        cap = e
    return cap


def smallest_order_exponent(q):
    """Smallest positive odd e with q^e = +/-23 (mod 264)."""
    if gcd(q, D23) != 1:
        return None
    value = q % D23
    for e in range(1, D23, 2):
        if value in (P % D23, (-P) % D23):
            return e
        value = value * q % D23
    return None


def main():
    # Cross-check the binary Chebyshev recurrence against the linear one.
    for c in (3, 83):
        for modulus in (23, 101):
            x = (1 % modulus, 1 % modulus)
            prev = (1, 0)
            cur = x
            for n in range(1, 40):
                assert cheb_pair(n, c, modulus) == cur
                nxt0 = (2 * pair_mul(x, cur, c, modulus)[0] - prev[0]) % modulus
                nxt1 = (2 * pair_mul(x, cur, c, modulus)[1] - prev[1]) % modulus
                prev, cur = cur, (nxt0, nxt1)

    # In F_23[t]/(t^2-83), lambda has order 264.
    assert cheb_pair(264, C, P) == (1, 0)
    for proper_prime_quotient in (132, 88, 24):
        assert cheb_pair(proper_prime_quotient, C, P) != (1, 0)

    a, b = cheb_pair(P2, C)
    g_plus = gcd(a - 1, b + 1)
    g_minus = gcd(a - 1, b - 1)
    print("T_529(1+t) coefficients:")
    print("A =", a)
    print("B =", b)
    print("G_plus =", g_plus, factorint(g_plus))
    print("G_minus =", g_minus, factorint(g_minus))

    candidate_primes = sorted(set(factorint(g_plus)) | set(factorint(g_minus)))
    survivors = []
    for q in candidate_primes:
        if q in (2, P, C) or not is_prime(q):
            continue
        s = jacobi(C, q)
        # For odd e, the q-local condition puts q in G_plus if s=+1,
        # and in G_minus if s=-1.
        relevant_gcd = g_plus if s == 1 else g_minus
        if relevant_gcd % q:
            continue
        if not least_c_is_83(q):
            continue
        e0 = smallest_order_exponent(q)
        if e0 is None:
            continue
        cap = q_adic_cap(q, s)
        if e0 > cap:
            continue
        n = P2 * (q ** e0)
        value = cheb_pair(n, C, n)
        passed = value == (1, n - 1)
        survivors.append({
            "q": q, "legendre_83": s, "e0": e0, "q_adic_cap": cap,
            "n": n, "full_identity": passed
        })

    print("Prime factors considered:", candidate_primes)
    print("Survivors after least-c and order filters:", survivors)
    if survivors:
        raise SystemExit("A candidate survives; inspect the full identity.")
    print("PASS: no n=23^2*q^e in this c=83 branch satisfies the necessary local conditions.")


if __name__ == "__main__":
    main()
