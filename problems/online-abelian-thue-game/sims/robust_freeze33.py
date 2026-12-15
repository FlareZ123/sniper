#!/usr/bin/env python3
"""Literal independent tests for horizon-aware frozen palette decomposition."""
from collections import Counter
from functools import lru_cache
from itertools import combinations

def bad(w, frozen=None):
    for i in range(len(w)):
        for k in range(1, (len(w) - i) // 2 + 1):
            u, v = w[i:i+k], w[i+k:i+2*k]
            if (frozen is None or any(x in frozen for x in u)) and Counter(u) == Counter(v):
                return True
    return False

def margin(w, frozen):
    ans = None
    for s, m, e in combinations(range(len(w)+1), 3):
        u, v = Counter(w[s:m]), Counter(w[m:e])
        if not any(u[x] for x in frozen) or any(u[x] != v[x] for x in frozen):
            continue
        d = sum(abs(u[x] - v[x]) for x in u.keys() | v.keys() if x not in frozen)
        ans = d if ans is None else min(ans, d)
    return ans

def margin_masks(w, q, h):
    subsets = [sum(1 << f for f in range(1 << q) if f & ~z == 0) for z in range(1 << q)]
    badsets = 0
    for s, m, e in combinations(range(len(w)+1), 3):
        u, v = Counter(w[s:m]), Counter(w[m:e])
        if sum(abs(u[x] - v[x]) for x in range(q)) > h:
            continue
        z = sum(1 << x for x in range(q) if u[x] == v[x])
        p = sum(1 << x for x in range(q) if u[x] == v[x] and u[x] > 0)
        badsets |= subsets[z] ^ subsets[z & ~p]
    return badsets

def insertions(w, active):
    for g in range(len(w) + 1):
        for x in active:
            yield w[:g] + (x,) + w[g:]

@lru_cache(None)
def reachable_frozen_square(w, frozen, active, h):
    if bad(w, frozen):
        return True
    return bool(h and any(reachable_frozen_square(v, frozen, active, h-1)
                          for v in set(insertions(w, active))))

@lru_cache(None)
def survive(w, active, h):
    if bad(w):
        return False
    if not h:
        return True
    return all(any(survive(w[:g]+(x,)+w[g:], active, h-1) for x in active)
               for g in range(len(w)+1))

def runs(w, frozen):
    out, start = [], 0
    for i, x in enumerate(w):
        if x in frozen:
            out.append((start, w[start:i]))
            start = i+1
    out.append((start, w[start:]))
    return out

def safe_words(q, n):
    ws = [()]
    for _ in range(n+1):
        yield from ws
        ws = [w+(x,) for w in ws for x in range(q) if not bad(w+(x,))]

def verify():
    w = (0, 1, 2, 3, 0)
    f = frozenset({0})
    assert not bad(w) and bad(tuple(x for x in w if x in f))
    assert margin(w, f) == 3
    assert not reachable_frozen_square(w, f, (1, 2, 3), 2)
    assert reachable_frozen_square(w, f, (1, 2, 3), 3)
    cases = formula_cases = decomp_cases = gap_cases = strict = 0
    for q, maxn in ((2, 6), (3, 5), (4, 4)):
        for w in safe_words(q, maxn):
            for h in range(3):
                masks = margin_masks(w, q, h)
                for fm in range(1, 1 << q):
                    f = frozenset(x for x in range(q) if fm >> x & 1)
                    a = tuple(x for x in range(q) if x not in f)
                    d = margin(w, f)
                    near = d is not None and d <= h
                    assert bool(masks >> fm & 1) == near
                    formula_cases += 1
                    assert reachable_frozen_square(w, f, a, h) == near
                    cases += 1
                    if near:
                        continue
                    if bad(tuple(x for x in w if x in f)) and h > 0:
                        strict += 1
                    rr = runs(w, f)
                    assert survive(w, a, h) == all(survive(v, a, h) for _,v in rr)
                    decomp_cases += 1
                    if h and all(survive(v, a, h-1) for _, v in rr):
                        for l, v in rr:
                            if survive(v, a, h):
                                for g in range(l,l+len(v)+1):
                                    assert any(survive(w[:g]+(x,)+w[g:], a, h-1) for x in a)
                                    gap_cases += 1
    print(f'PASS: {cases} literal reachability, {formula_cases} simultaneous-mask, '
          f'{decomp_cases} restricted-game equivalences, {gap_cases} gap certificates; '
          f'{strict} positive-horizon unsafe-projection cases.')
    print('Example 01230: freeze 0, projection 00, exact margin 3.')

if __name__ == '__main__':
    verify()
