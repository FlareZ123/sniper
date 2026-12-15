"""Construct and check Javaheri reversal witnesses and exact integer pairs."""
from collections import Counter
import argparse

def cyclic_sums(a):
    return [a[i] + a[(i + 1) % len(a)] for i in range(len(a))]

def construct(n):
    assert n >= 5 and n % 2 == 1
    m = (n - 1) // 2
    x = (m + 1) // 2
    v = [m - i // 2 if i % 2 == 0 else (i + 1) // 2
         for i in range(m)][::-1]
    u = []
    sign = 1
    for i, t in enumerate(v):
        if i and abs(v[i - 1] - t) != x:
            sign = -sign
        u.append(sign * t)
    r = [-x, 0] + u + [-t for t in reversed(u[1:])]
    j = m + 1
    a = r[:]
    a[j], a[j + 1] = 2 * x, -2 * x
    b = [a[0]] + list(reversed(a[2:j + 1])) + a[j + 1:]
    return r, a, b, j

def check(n):
    r, a, b, j = construct(n)
    mod = lambda arr: sorted(t % n for t in arr)
    assert len(r) == len(a) == n and len(b) == n - 1
    assert mod(r) == mod(a) == list(range(n))
    assert mod(cyclic_sums(r)) == mod(cyclic_sums(a)) == list(range(n))
    assert r[1] == 0 and 3 <= j <= n - 2
    assert (r[j] - r[2] + r[0]) % n == 0
    assert (r[j + 1] + r[2] - r[0]) % n == 0
    assert sum(a) == sum(b) == 0
    assert mod(b) == mod(cyclic_sums(b)) == list(range(1, n))
    assert b[0] == a[0] and b[-1] == a[-1]
    assert Counter(b) == Counter(a) - Counter({0: 1})
    assert Counter(cyclic_sums(b)) == Counter(cyclic_sums(a)) - Counter({0: 1})
    m = (n - 1) // 2
    assert max(map(abs, a)) <= m + m % 2

if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--max-n", type=int, default=4001)
    args = parser.parse_args()
    for n in range(5, args.max_n + 1, 2):
        check(n)
    print(f"PASS: reversal and exact integer pair checks at {len(range(5, args.max_n + 1, 2))} odd lengths (5..{args.max_n})")
