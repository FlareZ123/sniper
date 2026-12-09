#!/usr/bin/env python3
"""Exact diagnostics for the multi-outlier descent (not a proof premise)."""
from itertools import combinations_with_replacement
from math import gcd
from random import Random


def margin(C, ws, e):
    return sum((C-w) % e == 0 for w in ws) - sum(w % e == 0 for w in ws)


def regular(C, ws):
    return all(margin(C, ws, e) >= 0 for e in range(1, max(ws, default=1)+1))


def criterion(D, core, bs):
    return all(D % e == 0 or margin(D, core, e) >= sum(b % e == 0 for b in bs)
               for e in range(2, max(bs, default=1)+1))


def subsets(bs):
    for mask in range(1 << len(bs)):
        yield mask, tuple(b for j, b in enumerate(bs) if mask >> j & 1)


def series(C, ws, cutoff):
    a = [1] + [0]*cutoff
    for w in ws:
        for n in range(w, cutoff+1):
            a[n] += a[n-w]
    for w in ws:
        for n in range(cutoff, C-w-1, -1):
            a[n] -= a[n-C+w]
    return a


def polynomial(C, ws):
    if C in ws:  # boundary factor (1-q^0)/(1-q^C)=0
        return [0]
    assert all(0 < w < C for w in ws) and regular(C, ws)
    deg = len(ws)*C - 2*sum(ws)
    assert deg >= 0
    a = series(C, ws, deg+C)
    assert a[deg] == 1 and not any(a[deg+1:])
    return a[:deg+1]


def add_box(a, step, length, shift, cutoff):
    ans = [0]*(cutoff+1)
    for j in range(length):
        off = shift+j*step
        for k, c in enumerate(a[:cutoff+1-off]):
            if c:
                ans[k+off] += c
    return ans


def check_decomposition(v, D, core, bs):
    C = v*D
    ws = tuple(v*w for w in core)+bs
    assert regular(C, ws) and criterion(D, core, bs)
    deg = len(ws)*C - 2*sum(ws)
    want = polynomial(C, ws)
    result = [0]*(deg+1)
    for mask, sub in subsets(bs):
        f = polynomial(D, core+sub)
        z = [0]*(deg+1)
        for i, c in enumerate(f):
            if c:
                assert v*i <= deg
                z[v*i] = c
        for j, b in enumerate(bs):
            if mask >> j & 1:
                z = add_box(z, b, v, 0, deg)
            else:
                z = add_box(z, b, v-1, v*(D-b), deg)
        for i, c in enumerate(z):
            result[i] += c
    assert result == want
    return deg+1


def deficient_pair(C, a, b, ws):
    r = [False]*(C+1)
    r[0] = True
    for w in (a,b):
        for k in range(w,C+1):
            r[k] |= r[k-w]
    return tuple(C-w for w in ws if r[C-w])


def main():
    rng = Random(20261204)
    all_subset_checks = decompositions = coefficients = repeated = distinct = boundary = 0
    # Unrestricted small core regularity, plus deliberately generated geometric cores.
    for _ in range(7000):
        D = rng.randrange(3,43)
        k = rng.randrange(1,5)
        if rng.randrange(2):
            divisors = tuple(w for w in range(1,D) if D%w==0)
            core = tuple(rng.choice(divisors) for _ in range(k))
        else:
            core = tuple(rng.randrange(1,D) for _ in range(k))
        if not regular(D, core):
            continue
        v = rng.choice((2,3,5))
        choices = tuple(b for b in range(1,D) if gcd(v,b)==1)
        n = rng.randrange(1,4)
        if rng.randrange(2):
            bs = (rng.choice(choices),)*n
        else:
            bs = tuple(rng.choice(choices) for _ in range(n))
        exact = all(regular(D,core+sub) for _, sub in subsets(bs))
        cond = criterion(D,core,bs)
        assert exact == cond
        all_subset_checks += 1
        C = v*D
        ws = tuple(v*w for w in core)+bs
        if len(set(bs)) == 1 and regular(C,ws):
            assert cond  # equal-outlier corollary
        if cond:
            assert regular(C,ws)  # polynomial identity from polynomial summands
            coefficients += check_decomposition(v,D,core,bs)
            decompositions += 1
            repeated += len(set(bs))==1
            distinct += len(set(bs))>1
    for v in (2,3,5,7):
        D=11
        if gcd(v,D)==1:
            coefficients += check_decomposition(v,D,(1,1),(D,D))
            boundary += 1
    # Regular six-weight example with a genuine cross cancellation: the naive
    # claim that original regularity implies all compressed subsets is false.
    assert regular(10,(2,2,2,2,1,3))
    assert not criterion(5,(1,1,1,1),(1,3))
    assert not regular(5,(1,1,1,1,3))
    # The size bound b<=D also fails in the presence of cross cancellation.
    assert regular(15,(3,3,3,3,1,7))
    # Non-C2 family, with repeated nonunit outliers and nontrivial cancellation.
    D=81
    core=(1,10,16,27,27,27)
    bs=(2,2)
    assert regular(D,core) and criterion(D,core,bs)
    for v in (3,5,7,9,11):
        C=v*D
        ws=tuple(v*w for w in core)+bs
        assert deficient_pair(C,10*v,16*v,ws)==(80*v,)
        coefficients += check_decomposition(v,D,core,bs)
        assert min(polynomial(C,ws))>=0
    print(dict(all_subset_checks=all_subset_checks,decompositions=decompositions,
               repeated=repeated,distinct=distinct,boundary=boundary,
               non_C2_family=5,coefficients=coefficients,status='PASS'))

if __name__ == '__main__':
    main()
