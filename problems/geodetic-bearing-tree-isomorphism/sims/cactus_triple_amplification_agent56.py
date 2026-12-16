#!/usr/bin/env python3
"""Exact seed certificate for three-tree odd-cactus entropy amplification."""
from functools import lru_cache
from math import comb

SEEDS = (
    '((((()()))())(()()))',
    '((((()()))())((())()))',
    '((((((()()))()))())(((()()))()))',
)
EXPECTED = (
    (10, 12, (0, 0, 12, 0, 2)),
    (11, 16, (0, 0, 16, 4, 2)),
    (16, 68, (0, 0, 64, 0, 24, 0, 4)),
)

def pair(t, s):
    return tuple(sorted((t, s)))

def parse(s):
    stack = []
    for i, ch in enumerate(s):
        if ch == '(':
            stack.append([])
        elif ch == ')':
            assert stack
            t = tuple(sorted(stack.pop()))
            assert len(t) <= 2
            if stack:
                stack[-1].append(t)
            else:
                assert i + 1 == len(s)
                return t
        else:
            raise ValueError(ch)
    raise ValueError(s)

@lru_cache(None)
def size(t):
    return 1 + sum(map(size, t))

@lru_cache(None)
def profile(t):
    if not t:
        return 1, (1,)
    if len(t) == 1:
        a, b = profile(t[0])
        return a, (a,) + b
    s, t = t
    a, b = profile(s)
    c, e = profile(t)
    m = max(len(b), len(e))
    b += (0,) * (m - len(b))
    e += (0,) * (m - len(e))
    if s == t:
        return (comb(a + 1, 2) + sum(comb(z + 1, 2) for z in b),
                (0,) + tuple(a * z for z in b))
    return (a * c + sum(z * w for z, w in zip(b, e)),
            (0,) + tuple(c * z + a * w for z, w in zip(b, e)))

def score(t, d):
    a, b = profile(t)
    return a + (b[d] if d < len(b) else 0)

def main():
    ts = tuple(map(parse, SEEDS))
    assert len(set(ts)) == 3
    assert tuple((size(t), *profile(t)) for t in ts) == EXPECTED
    d = 2
    p = 1
    mass = sum(size(t) + 1 for t in ts)
    for t in ts:
        p *= score(t, d)
    assert p == 101376 and mass == 40
    assert p * 3**mass > 4**mass
    # Finite examples of the universal recurrence, not an exhaustive proof.
    for k in range(5):
        assert len(set(ts)) == 3
        assert sum(size(t) + 1 for t in ts) == mass * 2**k
        product = 1
        for t in ts:
            product *= score(t, d+k)
        assert product >= p**(2**k)
        x,y,z = ts
        ts = pair(x,y), pair(x,z), pair(y,z)
    print('PASS: exact three seed profiles, strict 4/3 comparison, five amplification levels')
    print('lower bound = 101376^(1/40)')

if __name__ == '__main__':
    main()
