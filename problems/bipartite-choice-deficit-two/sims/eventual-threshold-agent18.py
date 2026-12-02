#!/usr/bin/env python3
"""Independent exact finite diagnostics for the five incidence patterns.
Not a premise of the asymptotic bounded-defect proof."""
from collections import defaultdict, Counter
from fractions import Fraction
from itertools import combinations
from math import prod


def instance(s, pattern):
    B = [set(range(i*s, (i+1)*s)) for i in range(s)]
    A = {i*s for i in range(s)}
    D = {i*s+1 for i in range(s)}
    ea, ed = s*s, s*s+1
    if pattern in ('outside-A', 'outside-both-same', 'outside-both-distinct'):
        A.remove(0)
        A.add(ea)
    if pattern == 'outside-both-same':
        D.remove(1)
        D.add(ed)
    if pattern == 'outside-both-distinct':
        D.remove(s+1)
        D.add(ed)
    if pattern == 'repeat-A':
        A.remove(0)
        A.add(s+2)
    return B, A, D, ea, ed


def minimal_transversals(lists):
    colors = sorted(set.union(*lists))
    mask = {c: sum(1 << i for i, L in enumerate(lists) if c in L) for c in colors}
    target = (1 << len(lists))-1
    result = set()
    def dfs(covered, chosen):
        if covered == target:
            for i, c in enumerate(chosen):
                rest = 0
                for d in chosen[:i] + chosen[i+1:]:
                    rest |= mask[d]
                if rest == target:
                    return
            result.add(tuple(sorted(chosen)))
            return
        k = ((target ^ covered) & -(target ^ covered)).bit_length()-1
        for c in sorted(lists[k]):
            dfs(covered | mask[c], chosen + (c,))
    dfs(0, ())
    return result


def kind(T, s, ea, ed):
    if len(T) == s:
        return 'F'
    if ea in T and ed in T:
        assert len(T) == s+2
        return 'AD'
    assert len(T) == s+1
    if ea in T:
        return 'A'
    if ed in T:
        return 'D'
    return 'I'


def dual_weight(T, s, pattern, ea, ed):
    k = kind(T, s, ea, ed)
    if k == 'F':
        return Fraction(1)
    if k == 'I':
        denom = {'canonical': s-2, 'outside-A': s-1,
                 'outside-both-same': s, 'outside-both-distinct': s-1,
                 'repeat-A': s-1}[pattern]
        return Fraction(1, denom)
    if pattern == 'outside-A':
        assert k == 'A'
        d0 = 1 in T
        other_d = any(i*s+1 in T for i in range(1, s))
        if d0:
            return Fraction(0) if other_d else Fraction(1, s-2)
        assert other_d
        return Fraction(1, s-1)
    if k in ('A', 'D'):
        return Fraction(1, s)
    assert k == 'AD'
    return Fraction(1, s*(s-2) if pattern == 'outside-both-same' else s*s)


def upper_right(T, s, pattern, ea, ed):
    k = kind(T, s, ea, ed)
    if k == 'F':
        return T
    if k == 'I':
        counts = Counter(c//s for c in T)
        double, = (i for i in counts if counts[i] == 2)
        omit = (0 if pattern != 'canonical' else next(i for i in range(s) if i != double))
        return tuple(c for c in T if c//s != omit)
    if pattern == 'outside-A':
        assert k == 'A'
        omit = 0 if any(i*s+1 in T for i in range(1, s)) else 1
    elif k in ('A', 'D'):
        assert pattern == 'outside-both-same'
        omit = 0
    else:
        assert k == 'AD' and pattern == 'outside-both-same'
        return tuple(c for c in T if c//s not in (0, 1))
    return tuple(c for c in T if c//s != omit)


def check(s, pattern):
    B, A, D, ea, ed = instance(s, pattern)
    T = minimal_transversals(B+[A,D])
    weights = {t: dual_weight(t, s, pattern, ea, ed) for t in T}
    loads = defaultdict(Fraction)
    for t, w in weights.items():
        for r in combinations(t, s):
            loads[r] += w
    assert max(loads.values()) <= 1
    q, r = s-1, s-2
    U = s**s - 2*q**s + r**s + s*r**(s-2)
    lower = sum(weights.values(), Fraction(0))
    if pattern in ('canonical', 'outside-A', 'outside-both-same'):
        rights = {upper_right(t, s, pattern, ea, ed) for t in T}
        assert all(len(rr) == s for rr in rights)
        assert len(rights) == lower == U
        assert all(any(rr in rights for rr in combinations(t,s)) for t in T)
    elif pattern == 'repeat-A':
        assert lower == U + q**(s-2) - 2*r**(s-2) > U
    else:
        assert pattern == 'outside-both-distinct'
        assert lower == U + Fraction(s*s-4*s+1,s*s)*r**(s-2) > U
    print('PASS', s, pattern, 'transversals', len(T), 'dual', lower, 'U', U)

if __name__ == '__main__':
    for s in (4,5,6):
        for pattern in ('canonical','outside-A','outside-both-same','outside-both-distinct','repeat-A'):
            check(s,pattern)
