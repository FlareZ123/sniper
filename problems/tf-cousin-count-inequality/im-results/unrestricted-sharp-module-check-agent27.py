#!/usr/bin/env python3
"""Exhaustive exact checks for every proper ideal of F2[C2^k], k<=3."""
from collections import deque

def basis_insert(B, x):
    B = list(B)
    for b in B:
        x = min(x, x ^ b)
    if not x:
        return tuple(B)
    B = [min(b, b ^ x) for b in B]
    B.append(x)
    return tuple(sorted(B, reverse=True))

def reduce_mod(B, x):
    for b in B:
        x = min(x, x ^ b)
    return x

def translate(x, q):
    y = 0
    while x:
        b = x & -x
        x ^= b
        y ^= 1 << ((b.bit_length() - 1) ^ q)
    return y

def parity(x):
    return x.bit_count() & 1

def all_ideals(k):
    n = 1 << k
    evens = [x for x in range(1, 1 << n) if not parity(x)]
    todo = deque([()])
    seen = {()}
    while todo:
        I = todo.popleft()
        yield I
        for x in evens:
            if not reduce_mod(I, x):
                continue
            J = I
            for q in range(n):
                J = basis_insert(J, translate(x, q))
            if J not in seen:
                seen.add(J)
                todo.append(J)

def check(k):
    n = 1 << k
    ideals = residual = mixed = admissible = 0
    max_frac = 0.0
    for I in all_ideals(k):
        ideals += 1
        red = lambda x: reduce_mod(I, x)
        U = set(map(red, range(1 << n)))
        act = lambda u, q: red(translate(u, q))
        diff = lambda u, q: u ^ act(u, q)
        S = {red(1 << q) for q in range(n)}
        odd = {u for u in U if parity(u)}
        if S == odd:
            continue
        residual += 1
        L = {z for z in U if {s ^ z for s in S} == S}
        QL = {q for q in range(n) if all(diff(u, q) in L for u in U)}
        assert len(QL) * 4 <= n
        assert len(S) == len(L) * n // len(QL)
        bad = set()
        for a in range(n):
            for b in range(n):
                if not diff(diff(red(1), a), b):
                    continue
                mixed += 1
                bad.add((a, b, a ^ b))
                D = {diff(diff(u, a), b): parity(u) for u in U}
                assert all(D[diff(diff(u, a), b)] == parity(u) for u in U)
                mask = next(m for m in range(1 << n)
                            if all(parity(m & v) == p for v, p in D.items()))
                lam = lambda u: parity(mask & u)
                f = lambda u: (lam(diff(diff(u, a), b)) |
                               (lam(diff(u, b)) << 1) |
                               (lam(diff(u, a)) << 2) |
                               (lam(u) << 3))
                assert {f(u) for u in U} == set(range(16))
                for u in U:
                    assert f(u) & 1 == parity(u)
                    assert f(diff(u, a)) == ((f(u) & 1) << 1) | ((f(u) & 4) << 1)
                    assert f(diff(u, b)) == ((f(u) & 1) << 2) | ((f(u) & 2) << 2)
        for mask in range(1, 1 << n, 2):
            if any(all(mask & (1 << q) for q in triple) for triple in bad):
                continue
            admissible += 1
            assert mask.bit_count() * 4 <= 3 * n
            max_frac = max(max_frac, mask.bit_count() / n)
    print(f'k={k}: proper ideals={ideals}; non-affine={residual}; '
          f'mixed ordered pairs={mixed}; eligible sets={admissible}; max fraction={max_frac:g}')

if __name__ == '__main__':
    for k in range(1, 4):
        check(k)
