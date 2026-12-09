#!/usr/bin/env python3
"""Independent exact checks for Agent8's parity-code review and cube-divisor theorem."""
from itertools import permutations, product
from math import gcd, isqrt


def distance(rows):
    return min(s.bit_count() + xor_rows(rows, s).bit_count() for s in range(1, 16))


def xor_rows(rows, s):
    x = 0
    for i, r in enumerate(rows):
        if s >> i & 1:
            x ^= r
    return x


def word(rows):
    return sum(r << (5*i) for i, r in enumerate(rows))


def rows(w):
    return tuple((w >> (5*i)) & 31 for i in range(4))


GOOD = {word(r) for r in permutations([a for a in range(32) if a.bit_count() >= 3], 4)
        if distance(r) >= 4}
assert len(GOOD) == 9960
assert all(distance(rows(w)) == 4 for w in GOOD)
assert all(word((25, 26, 28, 7+8*a+16*b)) in GOOD for a,b in product(range(2),repeat=2))


def ap_word(M, A, v):
    return sum((((A-j*v) % M) & 1) << (2*j) | 1 << (2*j+1) for j in range(10))


def class_reps(p, M):
    reps = {}
    for v in range(1, M):
        if v % p == 0:
            continue
        chi = pow(v, (p-1)//2, p)
        if chi in reps:
            continue
        for A in range(M):
            if ap_word(M, A, v) in GOOD:
                reps[chi] = (A, v)
                break
        if len(reps) == 2:
            return reps
    raise AssertionError((p, M, reps))


def primes(limit):
    return [p for p in range(3, limit, 2)
            if all(p % d for d in range(3, isqrt(p)+1, 2))]


ps = [p for p in primes(1000) if p != 5]
for p in ps:
    class_reps(p, p)
for p, M in [(3,9),(5,25),(7,49),(5,125)]:
    print('AP', p, M, class_reps(p, M))
print('PASS small-prime AP classes', 2*len(ps)+8)


def rec_word(n, d, a, b):
    w = (a & 1) | ((b & 1) << 1)
    for i in range(2, 20):
        a, b = b, (a-d*b*b) % n
        w |= (b & 1) << i
    return w


def seeds(n, d):
    mask = (1 << 64)-1
    state = (n << 32) | d
    def next64():
        nonlocal state
        state = (state + 0x9E3779B97F4A7C15) & mask
        z = state
        z = ((z ^ (z >> 30))*0xBF58476D1CE4E5B9) & mask
        z = ((z ^ (z >> 27))*0x94D049BB133111EB) & mask
        return z ^ (z >> 31)
    for _ in range(10000):
        yield next64() % n, next64() % n


def certify(n):
    count = tries = worst = 0
    for d in range(1, n):
        if gcd(d, n) != 1:
            continue
        for j, (a, b) in enumerate(seeds(n,d),1):
            w = rec_word(n,d,a,b)
            if w in GOOD:
                assert distance(rows(w)) == 4
                count += 1
                tries += j
                worst = max(worst,j)
                break
        else:
            raise AssertionError(('unresolved',n,d))
    return count, tries, worst


for n in [23,27,33,37,41,43,47,49,53,59,61,65,125,3125]:
    print('ROBUST', n, certify(n))
print('PASS code count, 18-bit cylinder, AP classes, and unitary-divisor witnesses')
