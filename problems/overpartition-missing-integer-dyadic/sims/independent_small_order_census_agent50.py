#!/usr/bin/env python3
"""Independent direct norm-row / reduced-form census for the level-165 parity errata."""
from math import gcd, isqrt
from itertools import product

PRIMES = (3, 5, 11)
SECTORS = tuple(product((1, -1), repeat=3))
DELTA = (0, 0, 0, 0, 0, 0, 1, 0)
E = (1, 1, 1, 0, 0, 1, 0, 0)
A = (1, 1, 1, 1, 0, 0, 0, 0)
B = (1, 1, 1, 1, 1, 1, 1, 1)

def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1)//2, p) == 1 else -1

def proper_class_number(m):
    total = 0
    for a in range(1, isqrt(m//3) + 1):
        for b in range(-a, a + 1):
            z = b*b + m
            if z % (4*a):
                continue
            c = z // (4*a)
            if c < a or gcd(gcd(a, abs(b)), c) != 1:
                continue
            if b < 0 and (abs(b) == a or a == c):
                continue
            total += 1
    return total

def cumulative(t):
    rhs = 1 << (t + 2)
    sums = [0] * 8
    rows = 0
    for v in range(1, isqrt(rhs//7) + 1, 2):
        vv = v*v
        for u in range(1, isqrt(rhs - 7*vv) + 1, 2):
            rem = rhs - u*u
            if rem % vv:
                continue
            m = rem // vv
            if m < 7 or m % 8 != 7:
                continue
            assert gcd(u, v) == 1
            e = tuple(legendre(-m, p) for p in PRIMES)
            assert all(x in (-1, 1) for x in e)
            sums[SECTORS.index(e)] += proper_class_number(m)
            rows += 1
    return tuple(x % 2 for x in sums), rows, sum(sums), tuple(x % 8 for x in sums)

def is_prime(n):
    if n < 2:
        return False
    return all(n % p for p in range(2, isqrt(n) + 1))

def prime_field_counts(t):
    rhs = 1 << (t + 2)
    counts = [0] * 8
    for v in range(1, isqrt(rhs//7) + 1, 2):
        vv = v*v
        for u in range(1, isqrt(rhs - 7*vv) + 1, 2):
            rem = rhs - u*u
            if rem % vv:
                continue
            m = rem // vv
            if m <= 7 or m % 8 != 7 or not is_prime(m):
                continue
            # For prime m>7, the norm row has order 17 and h_m cannot be 1.
            assert proper_class_number(m) == 17, (m, proper_class_number(m))
            e = tuple(legendre(-m, p) for p in PRIMES)
            a_D = 0
            z = v
            while z % m == 0:
                z //= m
                a_D += 1
            if a_D % 2 == 0:
                counts[SECTORS.index(e)] += 1
    return tuple(counts)

def squarefree(n):
    p = 2
    while p*p <= n:
        if n % (p*p) == 0:
            return False
        p += 1
    return True

def exact(t, cache):
    out = [0]*8
    for d, v in cache.items():
        if t % d == 0 and squarefree(t//d):
            out = [x ^ y for x,y in zip(out,v)]
    return tuple(out)

def xor_vectors(*vectors):
    out = [0]*8
    for v in vectors:
        out = [x ^ y for x,y in zip(out,v)]
    return tuple(out)

def old_field_boundary_check():
    rhs = 1 << 9
    witness = None
    for v in range(1, isqrt(rhs//7) + 1, 2):
        for u in range(1, isqrt(rhs - 7*v*v) + 1, 2):
            rem = rhs - u*u
            if rem % (v*v) == 0 and rem // (v*v) == 343:
                witness = (u, v)
    assert witness == (13, 1), witness
    assert proper_class_number(7) == 1
    assert proper_class_number(343) == 7
    assert tuple(legendre(-343, p) for p in PRIMES) == (-1, -1, 1)
    # D=7 has a_D=v_7(1)=0; its one exact-order lift at t=7 is old.
    print("PASS: D=7 old-field boundary m=343 occurs once in sector (--+) at t=7.")

def mobius_formula_regression():
    zero = (0,) * 8
    for t in range(3, 10000, 2):
        primes = []
        exponents = []
        n = t
        p = 2
        while p*p <= n:
            if n % p == 0:
                primes.append(p)
                e = 0
                while n % p == 0:
                    n //= p
                    e += 1
                exponents.append(e)
            p += 1
        if n > 1:
            primes.append(n)
            exponents.append(1)
        cumulative_bits = [0] * 8
        for mask in range(1 << len(primes)):
            d = t
            for i, p in enumerate(primes):
                if (mask >> i) & 1:
                    d //= p
            if d == 1:
                vd = DELTA
            else:
                a = int(d % 8 in (3, 7))
                b = int(d % 8 in (5, 7))
                vd = xor_vectors(DELTA, E, *([A] if a else []), *([B] if b else []))
            cumulative_bits = [x ^ y for x, y in zip(cumulative_bits, vd)]
        squarefree_t = all(e == 1 for e in exponents)
        if squarefree_t:
            expected = E
            if len(primes) == 1:
                a = int(primes[0] % 8 in (3, 7))
                b = int(primes[0] % 8 in (5, 7))
                expected = xor_vectors(expected, *([A] if a else []), *([B] if b else []))
        elif len(primes) == 1:
            a = int(primes[0] % 8 in (3, 7))
            b = int(primes[0] % 8 in (5, 7))
            expected = xor_vectors(*([A] if a else []), *([B] if b else []))
        else:
            expected = zero
        assert tuple(cumulative_bits) == expected, (t, tuple(cumulative_bits), expected)
    print("PASS: exact Mobius formula agrees with the printed two-indicator formula for every odd t <= 9999.")

def main():
    ts = (1,3,5,7,9,15,17)
    cache = {}
    expected_rows = {1:1, 3:3, 5:6, 7:12, 9:25, 15:197, 17:381}
    for t in ts:
        v, rows, total, mod8 = cumulative(t)
        assert rows == expected_rows[t], (t, rows, expected_rows[t])
        assert total == (1 << t) - 1, (t, total)
        cache[t] = v
        print(f"t={t}: rows={rows}, class_sum={total}, V={v}, U_mod8={mod8}")
    expected_v = {
        1: DELTA,
        3: xor_vectors(DELTA,E,A),
        5: xor_vectors(DELTA,E,B),
        7: xor_vectors(DELTA,E,A,B),
        9: xor_vectors(DELTA,E),
        15: xor_vectors(DELTA,E,A,B),
        17: xor_vectors(DELTA,E),
    }
    assert cache == expected_v, (cache, expected_v)
    expected_r = {
        1: DELTA,
        3: xor_vectors(E,A),
        5: xor_vectors(E,B),
        7: xor_vectors(E,A,B),
        9: A,
        15: E,
        17: E,
    }
    for t in ts:
        got = exact(t, cache)
        print(f"R({t})={got}")
        assert got == expected_r[t], (t, got, expected_r[t])
    assert cache[17] == (1,1,1,0,0,1,1,0)
    assert exact(15, cache) == E and exact(17, cache) == E
    mobius_formula_regression()
    old_field_boundary_check()
    fields = prime_field_counts(17)
    assert fields == (9,5,7,14,16,19,26,26), fields
    assert tuple(x % 2 for x in fields) == E
    assert is_prime((1 << 19) - 1)
    print(f"Prime fundamental fields with even a_D at t=17: {fields}")
    print("PASS: direct norm-row census independently confirms both corrected identities and all eight new-field sectors.")
if __name__ == "__main__":
    main()
