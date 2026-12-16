#!/usr/bin/env python3
"""Exact diagnostics for the one-nonroot forest type theorem.
Run: python3 one_nonroot79.py [max_length=8] [seeded_trials=1000].
The literal recursion is independent of the forest catalogue.
"""
from collections import Counter, defaultdict
from itertools import product
from math import factorial, prod
import random
import sys


def forest(c):
    n = len(c)
    stack, par, end = [], {}, {}
    for i, x in enumerate(tuple(c) + (0,) * n):
        if x == 2:
            par[i] = stack[-1] if stack else None
            stack.append(i)
        elif stack:
            end[stack.pop()] = i
    assert not stack
    return par, end


def moves(c):
    """Literal legal first-zero deletion, no forest assumptions."""
    n = len(c)
    q, carry = [], 0
    for x in c:
        carry = max(0, carry + x - 1)
        q.append(carry)
    q.extend(range(carry - 1, -1, -1))
    b = [0] * len(q)
    endpoint = len(q) - 1
    for i in reversed(range(len(q))):
        if q[i] == 0:
            endpoint = i
        b[i] = endpoint
    h = max((i for i, x in enumerate(c) if x == 1), default=-1)
    for j in range(max(0, h), n):
        if (j == h and c[j] == 1) or (j > h and c[j] == 2):
            cc = c[:j] + (c[j] - 1,) + c[j+1:]
            yield j, b[j]-j, (c[j] == 2 and q[j] > 1), cc


def catalogue(c):
    """All (exceptional label, active root) type signatures."""
    par, end = forest(c)
    sizes = {j: (b-j+1)//2 for j, b in end.items()}
    out = defaultdict(list)
    for j in par:
        r = par[j]
        while r is not None:
            removed = []
            v = par[r]
            while v is not None:
                removed.append(v)
                v = par[v]
            cc = tuple(0 if i in removed else x for i, x in enumerate(c))
            a = next(m for m in moves(cc) if m[0] == j)
            b = next(m for m in moves(a[3]) if m[0] == j)
            assert a[2] and a[1] > b[1] > 0 and (a[1]+b[1]) % 2 == 1
            _, ee = forest(b[3])
            typ = {v: sizes[v] if v in removed else (ee[v]-v+1)//2
                   for v in par if v != j}
            odd = a[1] if a[1] % 2 else b[1]
            even = b[1] if a[1] % 2 else a[1]
            typ[j] = (odd+1)//2
            key = even, tuple(sorted(Counter(typ.values()).items()))
            M = sum(s > 1 for s in sizes.values())
            K = sum(s > 1 for s in typ.values())
            assert M <= K+1
            assert all(k <= len(par)//s+1 for s, k in key[1] if s > 1)
            out[key].append((j, r, a[1], b[1], typ))
            r = par[r]
    return out


def catalogue_bounds(c, cat):
    """Check every algebraic bound and characterize sparse exceptions."""
    par, end = forest(c)
    t = len(par)
    M = sum(b-j > 1 for j, b in end.items())
    count = 0
    for (even, types), cs in cat.items():
        K = sum(k for s, k in types if s > 1)
        mult = prod(factorial(k) for _, k in types)
        assert len(cs) <= 2*M <= 2*(K+1)
        if K == 0:
            assert len(cs) == 1
        elif K == 1 and len(cs) > 1:
            assert len(cs) == 2 and M == 2
            assert par[cs[0][1]] is None and par[cs[1][1]] is None
            for j, r, a, b, typ in cs:
                assert a == even and b == 1 and typ[j] == typ[r] == 1
                assert par[j] == r
            assert 2*(mult//2) == factorial(t-1)
        elif K >= 2 and t >= 13:
            assert len(cs)*mult <= factorial(t-1)
        count += len(cs)
    return count


def literal(c, cat):
    """Exhaustive one-nonroot histories; validate exact per-label odd types."""
    found = Counter()
    count = 0
    def rec(cc, exceptional, word, oddtypes):
        nonlocal count
        if not any(cc):
            if exceptional is None:
                return
            ev = next(d for d in word if d > 0 and d % 2 == 0)
            key = ev, tuple(sorted(Counter(oddtypes.values()).items()))
            assert any(j == exceptional and typ == oddtypes
                       for j, r, a, b, typ in cat[key])
            found[word] += 1
            count += 1
            return
        for j, d, new_exception, nxt in moves(cc):
            if new_exception and exceptional is not None:
                continue
            if d % 2:
                assert j not in oddtypes
                oddtypes[j] = (d+1)//2
            rec(nxt, j if new_exception else exceptional, word+(d,), oddtypes)
            if d % 2:
                del oddtypes[j]
    rec(c, None, (), {})
    e = 0
    for x in c:
        e = max(0, e+x-1)
    t = sum(x == 2 for x in c)
    assert all(v <= factorial(t-e//2) for v in found.values())
    return count, len(found)


def main(maxlen=8, trials=1000):
    states = histories = fibers = classes = 0
    for n in range(1, maxlen+1):
        for c in product((0,2), repeat=n):
            cat = catalogue(c)
            classes += catalogue_bounds(c, cat)
            h, f = literal(c, cat)
            histories += h
            fibers += f
            states += 1
        print('n', n, 'cumulative histories', histories, 'fibers', fibers, flush=True)
    rng = random.Random(20261209)
    large = 0
    for _ in range(trials):
        n = rng.randint(24, 80)
        c = tuple(2 if rng.random() < rng.uniform(.2,.8) else 0 for _ in range(n))
        large += catalogue_bounds(c, catalogue(c))
    print('PASS', states, 'pure states,', histories, 'one-nonroot histories,', fibers,
          'fibers,', classes, 'small catalogue classes,', large, 'seeded large classes')

if __name__ == '__main__':
    main(*(int(x) for x in sys.argv[1:]))
