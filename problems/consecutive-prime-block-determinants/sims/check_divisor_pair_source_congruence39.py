#!/usr/bin/env python3
"""Exact audit of relaxed and source-compatible Mersenne divisor pairs."""
from math import gcd, isqrt

checked = 0
reconstruction_checks = 0
relaxed = []
midpoint_compatible = []
exact_gap = []
for e in range(1, 21):
    a = 1 << e
    N = (1 << (2 * e)) - 1
    for x in range(1, isqrt(N) + 1):
        if N % x:
            continue
        y = N // x
        if x >= y:
            continue
        checked += 1
        z, rem = divmod(x + y - 2 * a, 2)
        assert rem == 0 and z >= 0
        v = (y - x) // 2
        assert x == a + z - v and y == a + z + v
        assert v * v == z * z + 1 + z * (1 << (e + 1))
        for sign in (-1, 1):
            pp = gcd(x, a + sign)
            nn = gcd(x, a - sign)
            mm = gcd(y, a + sign)
            qq = gcd(y, a - sign)
            assert x == nn * pp and y == mm * qq
            assert a + sign == mm * pp and a - sign == nn * qq
            assert x + y - 2 * a == (mm - nn) * (qq - pp)
            assert y - x == (mm + nn) * (qq - pp) + 2 * sign
            reconstruction_checks += 1
        if z == 0 or z % (4 * e):
            continue
        s = z // (4 * e)
        residue = (2 * s) % e
        if residue not in (1 % e, (-1) % e):
            continue
        t = 1 if residue == 1 % e else -1
        r, rem = divmod(2 * s - t, e)
        assert rem == 0 and r > 0 and r % 2 == 1
        p = gcd(x, a + t)
        n = gcd(x, a - t)
        m = gcd(y, a + t)
        q = gcd(y, a - t)
        assert x == n * p and y == m * q
        assert a + t == m * p and a - t == n * q
        assert x + y - 2 * a == (m - n) * (q - p)
        assert y - x == (m + n) * (q - p) + 2 * t
        row = (e, x, y, z, v, s, t, r, p, q)
        relaxed.append(row)
        if (v - t) % (2 * e) == 0:
            V = (v - t) // (2 * e)
            assert V > 0
            midpoint_compatible.append(row)
        if q - p == 2 * e:
            assert m - n == 4 * s
            assert (v - t) % (2 * e) == 0
            exact_gap.append(row)

assert checked == 594, checked
assert reconstruction_checks == 1188, reconstruction_checks
assert len(relaxed) == 8, len(relaxed)
assert len(midpoint_compatible) == 7, len(midpoint_compatible)
assert len(exact_gap) == 5, len(exact_gap)
assert all(row[0] % 2 == 1 for row in relaxed)
assert all(row[8] == 1 for row in relaxed)
assert [row[0] for row in relaxed if row not in exact_gap] == [7, 13, 19]
assert [row[0] for row in relaxed if row not in midpoint_compatible] == [7]
print(f"factor pairs checked: {checked}")
print(f"crossed reconstructions checked: {reconstruction_checks}")
print(f"relaxed s-congruence tuples: {len(relaxed)}")
print(f"also midpoint-compatible: {len(midpoint_compatible)}")
print(f"exact source-gap tuples: {len(exact_gap)}")
print("all relaxed tuples have reconstructed p=1")
for row in relaxed:
    e, x, y, z, v, s, t, r, p, q = row
    print(f"e={e}: x={x}, y={y}, z={z}, v={v}, s={s}, t={t}, r={r}, p={p}, q={q}, q-p={q-p}")

# Reproduce the explicit infinite p=1 family on a finite sample. Dirichlet's
# theorem, not this finite loop, supplies infinitely many Q == 11 (mod 12).
def is_prime(n):
    if n < 2:
        return False
    for d in range(2, isqrt(n) + 1):
        if n % d == 0:
            return False
    return True

family_samples = 0
for Q in range(11, 5000):
    if Q % 12 != 11 or not is_prime(Q):
        continue
    e = (Q - 1) // 2
    assert e % 2 == 1 and e % 3 != 0
    a = 1 << e
    residue = pow(2, e, Q)
    assert residue in (1, Q - 1)
    t = 1 if residue == 1 else -1
    n = (a - t) // Q
    assert (a - t) % Q == 0 and n > 0 and n % 2 == 1
    m = a + t
    p, q = 1, Q
    x, y = n * p, m * q
    z = e * (m - n)
    s = (e * n + t) // 2
    assert (e * n + t) % 2 == 0 and s > 0
    assert q - p == 2 * e
    assert m - n == 2 * e * n + 2 * t
    assert z == 4 * e * s
    assert x * y == a * a - 1
    assert x + y == 2 * (a + z)
    v = (y - x) // 2
    assert v == e * (m + n) + t
    assert (v - t) % (2 * e) == 0
    assert v * v == z * z + 1 + z * (1 << (e + 1))
    family_samples += 1
assert family_samples > 0
print(f"infinite p=1 family samples checked (Q<5000, Q=11 mod 12): {family_samples}")
