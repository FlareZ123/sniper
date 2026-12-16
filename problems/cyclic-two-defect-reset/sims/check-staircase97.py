#!/usr/bin/env python3
"""Independent exact diagnostics for the cyclic staircase/odd plateau theorem.
Run Python 3, no dependencies. Finite corroboration, not the general proof.
"""
from itertools import combinations
from math import gcd
from random import Random


def threshold(n, letters, all_seeds=False):
    """Literal original-frame inverse-image expansion closure, exact."""
    full = (1 << n) - 1
    seeds = range(n) if all_seeds else sorted({q for p, q in letters})
    best = None
    for seed in seeds:
        S, idle, R = 1 << seed, 0, 0
        while best is None or R < best:
            before = S
            while True:
                old = S
                for p, q in letters:
                    if (S >> q) & 1:
                        S |= 1 << p
                if S == old:
                    break
            if S == full:
                best = R
                break
            idle = idle + 1 if S == before else 0
            if idle >= n:  # no additions during an entire revolution
                break
            S = (S >> 1) | ((S & 1) << (n - 1))
            R += 1
    return None if best is None else n - 1 + best


def equal_dp(n, d, H):
    """Independent min-plus fixed-length path, no greedy assumption."""
    a = [0] * len(H)
    W = [[(r - d - s) % n for s in H] for r in H]
    for _ in range(n - 2):
        a = [min(a[i] + W[i][j] for i in range(len(H)))
             for j in range(len(H))]
    return n - 1 + min(a)


def block(n, H):
    H = set(H)
    return any(H == {(p + i) % n for i in range(len(H))} for p in H)


def stairs(n, c):
    return [(p, (p - c*l) % n) for l in range(1, (n-1)//c + 1)
            for p in range(c*l, n)]


def extremal_odd(n, E):
    k = n // 2
    by_step = {}
    for p, q in E:
        by_step.setdefault((q-p) % n, set()).add(p)
    if len(E) not in (k+1, k+2):
        return False
    if set(by_step) == {k+1} and len(E) == k+1:
        return block(n, by_step[k+1])
    if set(by_step) != {1, k+1} or len(by_step[1]) != 1:
        return False
    p = next(iter(by_step[1]))
    return by_step[k+1] <= {(p-j) % n for j in range(k+1)}


def main():
    count = 0
    for n in range(7, 14):
        for d in range(1, n):
            if gcd(n,d) != 1:
                continue
            for m in range(2,n):
                for h in combinations(range(1,n),m-1):
                    H = (0,) + h
                    t = equal_dp(n,d,H)
                    M = (n-1)*(n-m)
                    assert t <= M, (n,d,H,t,M)
                    if m <= n-2:
                        assert (t == M) == (d == m and block(n,H))
                    else:
                        assert t == n-1
                    count += 1
    print('equal-step exact DP:', count)

    count = 0
    for n in range(7, 43):
        for c in range(1,n):
            if gcd(n,c) != 1:
                continue
            E = stairs(n,c)
            q = (n-1)//c
            assert len(E) == q*n-c*q*(q+1)//2 == len(set(E))
            assert threshold(n,E) == c*(n-1), (n,c)
            count += 1
    print('staircase full witnesses:', count)

    count = eq = 0
    for d in range(1,7):
        for e in range(1,7):
            if d == e:
                continue
            for H in combinations(range(7),3):
                E = [(0,d)] + [(p,(p+e)%7) for p in H]
                t = threshold(7,E,True)
                assert t <= 18
                assert (t == 18) == extremal_odd(7,E), (E,t)
                count += 1
                eq += t == 18
    print('seven-state normalized rare class:', count, 'equality:', eq)

    count = 0
    for n in range(7,24,2):
        k=n//2
        for p in range(n):
            H = [(p-j)%n for j in range(k+1)]
            for omission in [None]+H:
                E=[(p,(p+1)%n)] + [(s,(s+k+1)%n) for s in H if s!=omission]
                assert threshold(n,E)==2*k*k
                count += 1
    print('all plateau mixed witnesses:', count)

    rng=Random(9702); count=0
    for n in range(7,24,2):
        k=n//2
        allE=[(p,q) for p in range(n) for q in range(n) if p!=q]
        for m in (k+1,k+2,k+3):
            for i in range(120):
                if i%2:
                    d,e=rng.sample(range(1,n),2)
                    a=rng.randrange(1,m)
                    E=[(p,(p+d)%n) for p in rng.sample(range(n),a)]
                    E += [(p,(p+e)%n) for p in rng.sample(range(n),m-a)]
                else:
                    E=rng.sample(allE,m)
                t=threshold(n,E)
                if t is not None:
                    assert t <= 2*k*k, (n,E,t)
                    assert (t==2*k*k) == extremal_odd(n,E), (n,E,t)
                count+=1
    print('seeded mixed diagnostics:', count)

if __name__ == '__main__':
    main()
