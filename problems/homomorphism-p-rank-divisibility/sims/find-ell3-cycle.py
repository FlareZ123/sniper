#!/usr/bin/env python3
"""Reproduce a small ell=3 prime-cycle search for target modulus 3.

No third-party packages are required. Primality uses deterministic
Miller-Rabin bases for n < 2**64. The output is computational evidence,
not a replacement for the Chebotarev proof.
"""
from math import isqrt

P = 37
M = 36
D = 108
R_START = 1333       # r = 37 (mod 108), r = 1 (mod 37)
R_STEP = 3996
R_LIMIT = 20_000_000
Q_MULTIPLES = 1000


def is_prime64(n: int) -> bool:
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n == p:
            return True
        if n % p == 0:
            return False
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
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


def distinct_prime_factors(n: int) -> list[int]:
    out = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            out.append(p)
            while n % p == 0:
                n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        out.append(n)
    return out


def primitive_root(p: int) -> int:
    factors = distinct_prime_factors(p - 1)
    for g in range(2, p):
        if all(pow(g, (p - 1) // f, p) != 1 for f in factors):
            return g
    raise RuntimeError("primitive root not found")


def multiplicative_order(a: int, p: int) -> int:
    d = p - 1
    for f in distinct_prime_factors(d):
        while d % f == 0 and pow(a, d // f, p) == 1:
            d //= f
    return d


def crt_inverse(a: int, m: int) -> int:
    return pow(a, -1, m)


def find_r() -> int:
    for r in range(R_START, R_LIMIT, R_STEP):
        if not is_prime64(r):
            continue
        if pow(P, (r - 1) // 3, r) == 1 and pow(P, (r - 1) // 9, r) != 1:
            return r
    raise RuntimeError("No r found within R_LIMIT")


def find_q(r: int) -> int:
    # The two nonidentity cube roots of unity modulo 37 have exact order 3.
    residues_p = [x for x in range(1, P) if pow(x, 3, P) == 1 and x != 1]
    g_r = primitive_root(r)
    residues_r = [pow(g_r, ((r - 1) // P) * j, r) for j in range(1, P)]
    inv_D_mod_p = crt_inverse(D, P)
    inv_Dp_mod_r = crt_inverse(D * P, r)
    modulus = D * P * r

    for a_p in residues_p:
        t = ((a_p - D) * inv_D_mod_p) % P
        base0 = D + D * t
        for a_r in residues_r:
            u = ((a_r - base0) * inv_Dp_mod_r) % r
            base = (base0 + D * P * u) % modulus
            if base < 3:
                base += modulus
            for n in range(Q_MULTIPLES):
                q = base + modulus * n
                if q in (P, r) or not is_prime64(q):
                    continue
                if pow(P, (q - 1) // M, q) != 1:
                    continue
                if pow(r, (q - 1) // 3, q) != 1:
                    continue
                if pow(r, (q - 1) // 9, q) == 1:
                    continue
                return q
    raise RuntimeError("No q found within Q_MULTIPLES")


def main() -> None:
    r = find_r()
    q = find_q(r)
    orders = {
        "ord_q(p)": multiplicative_order(P, q),
        "ord_r(q)": multiplicative_order(q, r),
        "ord_p(r)": multiplicative_order(r, P),
        "ord_p(q)": multiplicative_order(q, P),
        "ord_q(r)": multiplicative_order(r, q),
        "ord_r(p)": multiplicative_order(P, r),
    }
    print(f"p={P}")
    print(f"q={q}")
    print(f"r={r}")
    print(f"M={M}, D={D}")
    print(f"q mod p={q % P}, q mod r={q % r}, q mod D={q % D}")
    print(f"r mod p={r % P}, r mod D={r % D}")
    print("orders:")
    for name, value in orders.items():
        print(f"  {name}={value}")
    print("factorizations:")
    print(f"  q-1={distinct_prime_factors(q - 1)}")
    print(f"  r-1={distinct_prime_factors(r - 1)}")
    print("residue tests:")
    print(f"  p^((q-1)/36) mod q = {pow(P, (q - 1) // 36, q)}")
    print(f"  r^((q-1)/3) mod q = {pow(r, (q - 1) // 3, q)}")
    print(f"  r^((q-1)/9) mod q = {pow(r, (q - 1) // 9, q)}")
    print(f"  p^((r-1)/3) mod r = {pow(P, (r - 1) // 3, r)}")
    print(f"  p^((r-1)/9) mod r = {pow(P, (r - 1) // 9, r)}")


if __name__ == "__main__":
    main()
