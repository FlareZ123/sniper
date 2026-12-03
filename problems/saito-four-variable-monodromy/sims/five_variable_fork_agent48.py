#!/usr/bin/env python3
"""Finite diagnostics for the analytic five-variable theorem (not its proof).
Python 3 standard library; exact rational functional-graph weights and divisors.
Enumerates all unlabeled pointer maps, all exponents 2..6; additionally checks
constructive shared-root fork family and the denominator-480 witness.
"""
from fractions import Fraction as Q
from itertools import product, permutations
from math import gcd, lcm, prod
from collections import Counter


def weights(f, A):
    n = len(f)
    W = [None] * n
    for start in range(n):
        if W[start] is not None:
            continue
        path, seen = [], {}
        j = start
        while W[j] is None and j not in seen:
            seen[j] = len(path)
            path.append(j)
            j = f[j]
        if W[j] is None:
            # Compose the affine maps w_i = (1-w_f(i))/A_i on the cycle.
            k = seen[j]
            c, b = Q(0), Q(1)
            for i in path[k:]:
                c += b / A[i]
                b /= -A[i]
            W[j] = c / (1 - b)
        for i in reversed(path):
            if W[i] is None:
                W[i] = (1 - W[f[i]]) / A[i]
    assert all(0 < w < Q(1, 2) for w in W)
    assert all(A[i]*W[i]+W[f[i]] == 1 for i in range(n))
    return W


def canonical(f, perms):
    # p maps old labels to new labels.
    return min(tuple(p[f[p.index(i)]] for i in range(len(f))) for p in perms)


def factors(d):
    p = 2
    while p*p <= d:
        if d % p == 0:
            q = 1
            while d % p == 0:
                d //= p
                q *= p
            yield p, q
        p += 1
    if d > 1:
        yield d, d


def min_supports(T):
    d = lcm(*T)
    E = {}
    for p, q in factors(d):
        S = frozenset(i for i, t in enumerate(T) if t % q == 0)
        E.setdefault(S, p)
    H = {S: p for S, p in E.items() if not any(R < S for R in E)}
    return H


def classify_zero(W):
    T = [w.denominator for w in W]
    H = min_supports(T)
    if any(len(S) > 2 for S in H):
        return False
    pairs = {S: p for S, p in H.items() if len(S) == 2}
    for a,b,c,e in permutations(range(len(W)),4):
        target = {frozenset((a,b)), frozenset((b,c)), frozenset((c,e))}
        if set(pairs) != target:
            continue
        if pairs[frozenset((b,c))] == 2 and 2*W[b]+W[a] == 1 and 2*W[c]+W[e] == 1:
            return True
    return False


def coefficient(W, d, m):
    n = len(W)
    T = [w.denominator for w in W]
    V = [int(d*w) for w in W]
    # common denominator d*prod(V), with lcm of subset divides d
    num = 0
    for S in range(1 << n):
        L, pv, parity = 1, 1, 0
        for i in range(n):
            if (S >> i) & 1:
                L = lcm(L, T[i])
            else:
                pv *= V[i]
                parity += 1
        if L % m == 0:
            num += (-1)**parity * d**(n-parity) * pv * (d//L)
    return Q(num, d*prod(V))


def main():
    n = 5
    perms = list(permutations(range(n)))
    maps = sorted({canonical(f, perms) for f in product(range(n),repeat=n)})
    # Test every exact system in the stated finite box.
    counts = Counter()
    for f in maps:
        for A in product(range(2,7),repeat=n):
            W = weights(f,A)
            d = lcm(*(w.denominator for w in W))
            nu = coefficient(W,d,d)
            assert nu >= 0, (f,A,W,nu)
            if nu == 0:
                assert d % 2 == 0 and coefficient(W,d,d//2)>0
                assert classify_zero(W), (f,A,W)
                counts['zeros'] += 1
            else:
                assert not classify_zero(W), (f,A,W,nu)
            counts['systems'] += 1
    print('maps',len(maps),'counts',dict(counts),flush=True)
    P = [3,7,11,13,17,19,23,29,31]
    R = [5,7,11,13,17,19,23,29,31]
    k = 0
    for p,q in product(P,R):
        if p == q:
            continue
        W = [Q(1,16),Q(5,16*p),Q(16*p-5,32*p),Q(3,16*q),Q(16*q-3,32*q)]
        d = lcm(*(w.denominator for w in W))
        assert d == 32*p*q and coefficient(W,d,d)==0 and coefficient(W,d,d//2)==16
        assert 2*p*W[1]+2*q*W[3]==1
        k += 1
    print('fork family instances',k,'minimum d=480 coefficients',
          coefficient([Q(1,16),Q(5,48),Q(43,96),Q(3,80),Q(77,160)],480,480),
          coefficient([Q(1,16),Q(5,48),Q(43,96),Q(3,80),Q(77,160)],480,240),flush=True)
    print('PASS')

if __name__ == '__main__':
    main()
