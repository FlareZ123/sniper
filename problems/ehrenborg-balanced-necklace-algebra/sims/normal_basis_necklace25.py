"""Independent exact regression for the F4 normal-basis interpretation of A060165.

No floating point is used.  The general theorem is proved in the review note;
this checks word counts through length 8 and normal-basis orbits through 5.
"""
from itertools import product
from math import comb

def mul4(a, b):
    a0, a1 = a & 1, (a >> 1) & 1
    b0, b1 = b & 1, (b >> 1) & 1
    return ((a0 & b0) ^ (a1 & b1)) | (((a0 & b1) ^ (a1 & b0) ^ (a1 & b1)) << 1)

INV4 = (0, 1, 3, 2)

def trim(a):
    while a and a[-1] == 0: a.pop()
    return a

def pmul(a, b):
    if not a or not b: return []
    z = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): z[i+j] ^= mul4(x, y)
    return trim(z)

def padd(a, b):
    z = [0] * max(len(a), len(b))
    for i, x in enumerate(a): z[i] ^= x
    for i, x in enumerate(b): z[i] ^= x
    return trim(z)

def pdivmod(a, b):
    a = a[:]
    if not b: raise ZeroDivisionError
    q = [0] * max(0, len(a) - len(b) + 1)
    inv = INV4[b[-1]]
    while len(a) >= len(b):
        c, k = mul4(a[-1], inv), len(a) - len(b)
        q[k] = c
        for j, x in enumerate(b): a[k+j] ^= mul4(c, x)
        trim(a)
    return trim(q), a

def prem(a, b): return pdivmod(a, b)[1]

def pgcd(a, b):
    while b: a, b = b, prem(a, b)
    if not a: return []
    c = INV4[a[-1]]
    return [mul4(c, x) for x in a]

def ppowmod(a, n, f):
    out = [1]
    while n:
        if n & 1: out = prem(pmul(out, a), f)
        a = prem(pmul(a, a), f)
        n >>= 1
    return out

def prime_divisors(n):
    out, p, x = [], 2, n
    while p*p <= x:
        if x % p == 0:
            out.append(p)
            while x % p == 0: x //= p
        p += 1
    if x > 1: out.append(x)
    return out

def irreducible_f4(f, d):
    x = [0, 1]
    if ppowmod(x, 4**d, f) != prem(x, f): return False
    return all(pgcd(padd(ppowmod(x, 4**(d//p), f), x), f) == [1]
               for p in prime_divisors(d))

def find_modulus(d):
    for low in product(range(4), repeat=d):
        f = list(low) + [1]
        if irreducible_f4(f, d): return f
    raise AssertionError("no irreducible polynomial found")

def digits(x, d): return [(x >> (2*i)) & 3 for i in range(d)]
def pack(xs): return sum(x << (2*i) for i, x in enumerate(xs))

def kmul(a, b, f, d):
    aa, bb = digits(a, d), digits(b, d)
    z = [0] * (2*d - 1)
    for i, x in enumerate(aa):
        for j, y in enumerate(bb): z[i+j] ^= mul4(x, y)
    for k in range(2*d-2, d-1, -1):
        c = z[k]
        if c:
            for j in range(d): z[k-d+j] ^= mul4(c, f[j])
    return pack(z[:d])

def kpow(a, n, f, d):
    out = 1
    while n:
        if n & 1: out = kmul(out, a, f, d)
        a = kmul(a, a, f, d)
        n >>= 1
    return out

def kscalar(a, c, d):
    return pack([mul4(x, c) for x in digits(a, d)])

def rank_f4(vectors, d):
    pivots, rank = [None] * d, 0
    for value in vectors:
        row = digits(value, d)
        for col in range(d):
            if row[col] == 0: continue
            if pivots[col] is None:
                inv = INV4[row[col]]
                pivots[col] = [mul4(x, inv) for x in row]
                rank += 1
                break
            factor = row[col]
            row = [x ^ mul4(factor, y) for x, y in zip(row, pivots[col])]
    return rank

def normal_generator(f, d):
    for beta in range(1, 4**d):
        conj = [kpow(beta, 4**i, f, d) for i in range(d)]
        if rank_f4(conj, d) == d: return beta, conj
    raise AssertionError("normal basis generator not found")

def word_to_field(word, conjugates, d):
    out = 0
    for c, beta_i in zip(word, conjugates): out ^= kscalar(beta_i, c, d)
    return out

def shift(word): return (word[-1],) + word[:-1]

def shift_n(word, n):
    x = word
    for _ in range(n): x = shift(x)
    return x

def primitive(word):
    x = word
    for _ in range(1, len(word)):
        x = shift(x)
        if x == word: return False
    return True

def mobius(n):
    if n == 1: return 1
    sign, p, x = 1, 2, n
    while p*p <= x:
        if x % p == 0:
            x //= p
            sign = -sign
            if x % p == 0: return 0
        p += 1
    return -sign if x > 1 else sign

def a060165(n):
    return sum(mobius(n//e) * comb(2*e, e)
               for e in range(1, n+1) if n % e == 0) // n

def word_count(n):
    return sum(1 for w in product(range(4), repeat=n)
               if w.count(0) == w.count(1))

def check_finite_field(d):
    f = find_modulus(d)
    beta, conjugates = normal_generator(f, d)
    seen_elements, balanced_orbits = {}, set()
    for w in product(range(4), repeat=d):
        alpha = word_to_field(w, conjugates, d)
        assert alpha not in seen_elements or seen_elements[alpha] == w
        seen_elements[alpha] = w
        assert kpow(alpha, 4, f, d) == word_to_field(shift(w), conjugates, d)
        orbit, x = [], alpha
        while x not in orbit:
            orbit.append(x)
            x = kpow(x, 4, f, d)
        if primitive(w):
            assert len(orbit) == d
            if w.count(0) == w.count(1):
                balanced_orbits.add(min(shift_n(w, k) for k in range(d)))
        else:
            assert len(orbit) < d
    assert len(seen_elements) == 4**d
    assert len(balanced_orbits) == a060165(d)
    return beta, len(balanced_orbits)

def main():
    for d in range(1, 9):
        got, expected = word_count(d), comb(2*d, d)
        assert got == expected, (d, got, expected)
        print(f"word-count d={d}: {got} = C({2*d},{d}); A060165={a060165(d)}")
    for d in range(1, 6):
        beta, count = check_finite_field(d)
        print(f"F4 normal-basis d={d}: beta={beta}, qualifying irreducibles={count}")

if __name__ == "__main__": main()
