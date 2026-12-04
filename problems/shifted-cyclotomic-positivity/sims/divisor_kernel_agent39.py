#!/usr/bin/env python3
"""Exact diagnostics for divisor-kernel-agent39.md; no bounded search in proofs."""
from itertools import combinations, combinations_with_replacement
from math import gcd
from functools import reduce
from random import Random


def regular(C, w):
    return all(sum((C-v) % t == 0 for v in w) >= sum(v % t == 0 for v in w)
               for t in range(2, max(w, default=1)+1))


def split(C, w):
    return ([v for v in w if C % v], [v for v in w if not C % v])


def constraints(C, E):
    # Labeled subsets: equal numerical weights are separate occurrences.
    return [(reduce(gcd, S), s) for s in range(1, len(E)+1)
            for S in combinations(E, s) if C % reduce(gcd, S)]


def gcd_regular(C, E, D):
    return all(sum((C-v) % g == 0 for v in E+D) >= s
               for g, s in constraints(C, E))


def greedy(C, E, D):
    chosen = []
    unused = list(D)
    for g, s in constraints(C, E):
        n = sum((C-v) % g == 0 for v in E+chosen)
        if n < s:
            assert n == s-1
            j = next(j for j,v in enumerate(unused) if (C-v) % g == 0)
            chosen.append(unused.pop(j))
    return chosen


def smallest_core(C, E, D):
    for r in range(len(D)+1):
        for A in combinations(D, r):
            if gcd_regular(C, E, list(A)):
                return list(A)
    return None


def coefficients(C, w):
    # Polynomial degree n*C-2*sum(w); extra terms explicitly checked.
    degree = len(w)*C - 2*sum(w)
    assert degree >= 0
    top = degree + 2*C
    a = [1] + [0]*top
    for v in w:
        for j in range(top, C-v-1, -1):
            a[j] -= a[j-(C-v)]
        for j in range(v, top+1):
            a[j] += a[j-v]
    assert all(x == 0 for x in a[degree+1:])
    assert a[0] == a[degree] == 1 and a[:degree+1] == a[:degree+1][::-1]
    return a[:degree+1]


def c2(C, w):
    for s in range(1,len(w)+1):
        for S in combinations(w, s):
            rep = [True] + [False]*(C-1)
            for v in S:
                for j in range(v,C):
                    rep[j] |= rep[j-v]
            if sum(rep[C-v] for v in w) < s:
                return False
    return True


def good_collision(C, E, w):
    for x,y in combinations(E,2):
        if C % gcd(x,y) and any((C-v)%x == (C-v)%y == 0 for v in w):
            return False
    return True


def full_matching(C, E, w):
    # Small diagnostic instances; backtrack over labeled targets.
    def go(i, used):
        if i == len(E):
            return True
        return any(go(i+1, used | (1 << j)) for j,v in enumerate(w)
                   if not (used >> j)&1 and (C-v)%E[i] == 0)
    return go(0,0)


def run():
    tested = regs = subtests = coeffs = c2tests = matchingtests = 0
    maxcores = [0]*4
    for C in range(2,18):
        for n in range(1,7):
            for W in combinations_with_replacement(range(1,C),n):
                E,D = split(C,W)
                if len(E)>3:
                    continue
                a = regular(C,W)
                assert a == gcd_regular(C,E,D), (C,W)
                tested += 1
                if not a:
                    continue
                regs += 1
                A = greedy(C,E,D)
                assert regular(C,E+A) and len(A) <= (1<<len(E))-1
                B = smallest_core(C,E,D)
                assert B is not None and regular(C,E+B)
                k = len(E)
                assert len(B) <= [0,1,2,4][k]
                maxcores[k] = max(maxcores[k],len(B))
                for r in range(len(D)+1):
                    for S in combinations(D,r):
                        assert regular(C,E+list(S)) == gcd_regular(C,E,list(S))
                        subtests += 1
                if k<=2 or full_matching(C,E,W):
                    cs = coefficients(C,W)
                    assert min(cs)>=0
                    coeffs += len(cs)
                    matchingtests += 1
                if good_collision(C,E,W):
                    assert c2(C,list(W))
                    c2tests += 1
    # Sharp k=3 core: pair divisors 5,7,11, triple gcd 1.
    C = 8856
    E = [35,55,77]
    D = [1,6,8,12]
    assert regular(C,E+D) and smallest_core(C,E,D) == D
    assert c2(C,E+D)
    cs = coefficients(C,E+D)
    assert min(cs)>=0
    coeffs += len(cs)
    # A true shared-target deficient-pair example outside C2, including padding.
    C = 81
    E,D = [10,16],[1,27]
    assert regular(C,E+D) and not c2(C,E+D)
    assert smallest_core(C,E,D) == D
    cs = coefficients(C,E+D)
    assert min(cs)>=0
    coeffs += len(cs)
    rng = Random(3912802)
    large = 0
    for _ in range(2500):
        C = rng.randrange(3,350)
        divisors = [d for d in range(1,C) if C%d==0]
        exceptions = [d for d in range(1,C) if C%d]
        if not exceptions:
            continue
        E = [rng.choice(exceptions) for _ in range(rng.randrange(1,8))]
        D = [rng.choice(divisors) for _ in range(rng.randrange(2,25))]
        a = regular(C,E+D)
        assert a == gcd_regular(C,E,D)
        if a:
            A = greedy(C,E,D)
            assert regular(C,E+A) and len(A)<(1<<len(E))
            large += 1
    print('PASS: exhaustive systems', tested, 'regular', regs,
          'subcore tests', subtests, 'small-box/C2 tests', c2tests,
          'positive systems checked', matchingtests, 'coefficients', coeffs,
          'observed max cores', maxcores, 'random regular larger systems', large,
          'sharp witness C=8856 core=4')


if __name__ == '__main__':
    run()
