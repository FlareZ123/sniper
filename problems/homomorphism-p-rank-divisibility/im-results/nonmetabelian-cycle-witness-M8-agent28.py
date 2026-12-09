#!/usr/bin/env python3
"""Reproduce the M=8 prime triple and alternating-tree arithmetic."""

from math import gcd, lcm

P, R, MODULUS, LIMIT = 17, 137, 8, 2_000_000

def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True

def powmod(a, e, m):
    out = 1
    a %= m
    while e:
        if e & 1:
            out = out * a % m
        a = a * a % m
        e >>= 1
    return out

def prime_factors(n):
    out = []
    d = 2
    while d * d <= n:
        if n % d == 0:
            out.append(d)
            while n % d == 0:
                n //= d
        d += 1
    if n > 1:
        out.append(n)
    return out

def order_mod(a, m):
    d = m - 1
    for ell in prime_factors(d):
        while d % ell == 0 and powmod(a, d // ell, m) == 1:
            d //= ell
    return d

assert is_prime(P) and is_prime(R)
assert P % MODULUS == R % MODULUS == 1 and R % P == 1
ord_r_p = order_mod(P, R)
ord_p_r = order_mod(R, P)
assert ord_p_r == 1 and ord_r_p % 2 == 0

found = None
for q in range(R + 2, LIMIT + 1, 2):
    if q % MODULUS != 1 or q % P != P - 1 or not is_prime(q):
        continue
    f = order_mod(q, R)
    ord_q_p = order_mod(P, q)
    ord_p_q = order_mod(q, P)
    ord_q_r = order_mod(R, q)
    if f % 2 == 1 and ord_q_p % 2 == 1 and ord_p_q == 2 and ord_q_r % 2 == 0:
        found = (q, f, ord_q_p, ord_p_q, ord_q_r)
        break

assert found is not None, "No witness found within the stated bound"
q, f, ord_q_p, ord_p_q, ord_q_r = found
ord_r_q = order_mod(q, R)

weights = [
    lcm(ord_r_p, ord_q_p),
    lcm(ord_p_q, ord_r_q),
    lcm(ord_p_r, ord_q_r),
    ord_p_q * ord_p_r,
    ord_q_p * ord_q_r,
    ord_r_p * ord_r_q,
]
tree_ideal = MODULUS
for w in weights:
    tree_ideal = gcd(tree_ideal, w)

assert f == 17 and tree_ideal == 2
assert q % MODULUS == P % MODULUS == R % MODULUS == 1
print({
    "p": P, "q": q, "r": R, "f": f,
    "orders": {
        "ord_q(p)": ord_q_p, "ord_r(q)": ord_r_q, "ord_p(r)": ord_p_r,
        "ord_p(q)": ord_p_q, "ord_q(r)": ord_q_r, "ord_r(p)": ord_r_p,
    },
    "tree_weights": weights,
    "tree_ideal_mod_8": tree_ideal,
    "lambda_mod_8": f % 8,
})
