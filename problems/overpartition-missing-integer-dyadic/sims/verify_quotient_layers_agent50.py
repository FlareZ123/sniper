from math import gcd, isqrt


def factorization(n):
    out = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            out.append((p, e))
        p += 1
    if n > 1:
        out.append((n, 1))
    return out


def reduced_class_number(discriminant):
    D = int(discriminant)
    assert D < -4 and D % 4 == 1, D
    total = 0
    for a in range(1, isqrt((-D) // 3) + 1):
        for b in range(-a + 1, a + 1):
            numerator = b * b - D
            if numerator % (4 * a):
                continue
            c = numerator // (4 * a)
            if a > c or (a == c and b < 0):
                continue
            if gcd(a, gcd(abs(b), c)) == 1:
                total += 1
    return total


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def jacobi_symbol(a, n):
    """Jacobi symbol (a/n), for n positive and odd."""
    assert n > 0 and n % 2 == 1
    a %= n
    result = 1
    while a:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5):
                result = -result
        a, n = n, a
        if a % 4 == 3 and n % 4 == 3:
            result = -result
        a %= n
    return result if n == 1 else 0


def fundamental_class_number_character_sum(m):
    """Dirichlet's exact class-number formula for D=-m fundamental."""
    assert m % 8 == 7 and all(e == 1 for _, e in factorization(m))
    return -sum(a * jacobi_symbol(a, m) for a in range(1, m + 1)) // m


def lucas_u_mod(n, modulus):
    """U_n for alpha+beta=9, alpha*beta=512, modulo modulus."""
    previous, current = 0, 1
    for _ in range(n):
        previous, current = current, (9 * current - 512 * previous) % modulus
    return previous


def is_prime_trial(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    return all(n % d for d in range(3, isqrt(n) + 1, 2))


def ring_class_number_from_factorization(factors):
    """Exact ring-class formula for m == 7 (mod 8), D=-m."""
    d0 = 1
    conductor = 1
    for p, e in factors:
        if e & 1:
            d0 *= p
        conductor *= p ** (e // 2)
    assert d0 % 8 == 7
    fundamental_discriminant = -d0
    h0 = reduced_class_number(fundamental_discriminant)
    h = h0
    for p, e in factors:
        s = e // 2
        if s == 0:
            continue
        if e & 1:
            h *= p ** s
        else:
            chi = legendre(fundamental_discriminant, p)
            assert chi in (-1, 1)
            h *= p ** (s - 1) * (p - chi)
    return fundamental_discriminant, conductor, h


def check_fundamental_examples():
    expected = {-7: 1, -15: 2, -23: 3, -31: 3, -47: 5, -71: 7}
    for D, h in expected.items():
        assert reduced_class_number(D) == h, (D, reduced_class_number(D), h)


def main():
    check_fundamental_examples()
    checked = 0
    support_counts = {1: 0, 2: 0}
    for m in range(7, 100_008, 8):
        factors = factorization(m)
        if len(factors) > 2:
            continue
        D0, conductor, predicted_h = ring_class_number_from_factorization(factors)
        actual_h = reduced_class_number(-m)
        assert predicted_h == actual_h, (m, factors, D0, conductor, predicted_h, actual_h)
        omega = len(factors)
        genus_factor = 1 << (omega - 1)
        assert actual_h % genus_factor == 0
        support_counts[omega] += 1
        checked += 1

    # These are exact-order discriminants, not merely arbitrary m == 7 mod 8.
    witnesses = ((1967, 9, 9, 2), (32039, 13, 27, 4))
    for m, t, u, expected_K in witnesses:
        factors = factorization(m)
        assert m % 8 == 7 and all(e == 1 for _, e in factors)
        assert len(factors) == (2 if m == 1967 else 3)
        assert all(all(p % d for d in range(2, isqrt(p) + 1)) for p, _ in factors)
        assert u * u + m == 4 * (1 << t)
        h = reduced_class_number(-m)
        genus_factor = 1 << (len(factors) - 1)
        assert h % (t * genus_factor) == 0
        K = h // (t * genus_factor)
        v2_h = (h & -h).bit_length() - 1
        s = v2_h - (len(factors) - 1)
        odd_part = h >> v2_h
        u_odd = odd_part // t
        assert (h & -h) == (1 << (len(factors) - 1 + s))
        assert K == expected_K and K % 2 == 0, (m, h, t, K)
        assert K == (1 << s) * u_odd and u_odd == 1, (m, s, u_odd, K)
        assert fundamental_class_number_character_sum(m) == h
        # If a proper divisor d of t generated the prime above 2, then
        # x^2 + m*y^2 = 4*2^d with y != 0, forcing m <= 4*2^d.
        for d in range(1, t):
            if t % d == 0:
                assert m > 4 * (1 << d), (m, t, d)
                assert (d + 2) % 2 == 1

    # Explicit primitive divisors at the first mixed and pure target orders.
    # The infinite extension to all n>30 uses the Lucas primitive-divisor theorem.
    for n, q, expected_chi, expected_K in ((45, 1912681, 1, 42504), (81, 13121, -1, 162)):
        assert is_prime_trial(q)
        assert lucas_u_mod(n, q) == 0
        for d in range(1, n):
            if n % d == 0:
                assert lucas_u_mod(d, q) != 0, (n, q, d)
        chi = legendre(-1967, q)
        assert chi == expected_chi
        assert (q - chi) % n == 0
        K = (q - chi) // n
        assert K == expected_K and K % 2 == 0
        t = 9 * n
        assert t == (405 if n == 45 else 729)
        # h(-1967*q^2)=36*(q-chi), and omega(1967*q^2)=3.
        h_order = 36 * (q - chi)
        assert h_order // (t * 4) == K

    print(f"PASS: {checked} one/two-prime m == 7 mod 8 discriminants; ring class formula matches primitive reduced-form counts.")
    print(f"support_counts={support_counts}")
    print("EXACT_ODD_ORDER_WITNESSES: m=1967,t=9,h=36,K=2,s=1,u=1,omega=2; m=32039,t=13,h=208,K=4,s=2,u=1,omega=3")
    print("INFINITE_CONDUCTOR_FAMILY_WITNESSES: n=45,q=1912681,t=405,K=42504; n=81,q=13121,t=729,K=162")


if __name__ == "__main__":
    main()
