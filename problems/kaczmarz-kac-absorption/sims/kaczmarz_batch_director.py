#!/usr/bin/env python3
"""Exact support-schedule diagnostics for the batched absorption proof."""
from collections import Counter
from itertools import combinations_with_replacement
from math import log, factorial, comb
from random import Random


def batch_sizes(N):
    q = 1
    while N:
        t = min(q, N)
        yield t
        N -= t
        q *= 2


def check(r, masks, initial=None):
    counts = [1] * r if initial is None else list(initial)
    m = sum(counts) + len(masks)
    groups = Counter(masks)
    batches = []
    steps = 0
    for mask, n in sorted(groups.items()):
        S = [i for i in range(r) if mask >> i & 1]
        s = len(S)
        assert s >= 2
        N, R = divmod(n, s)
        schedule = [(q, S) for q in batch_sizes(N)] + [(1, S[:R])] * bool(R)
        done = 0
        ent = 0.0
        for q, targets in schedule:
            assert all(counts[i] >= q for i in S)
            for i in targets:
                live = mask
                for d in S:
                    if d == i:
                        continue
                    assert counts[d] >= q and live >> d & 1
                    live ^= 1 << d
                    assert live >> i & 1
                    steps += q
                assert live == 1 << i
                counts[i] += q
                done += q
                batches.append((q, s))
                ent += q * log(n / q)
        assert done == n
        assert ent <= n * (log(s) + 5 + log(2)) + 1e-8
    assert sum(counts) == m
    assert steps == sum(mask.bit_count() - 1 for mask in masks)
    assert steps <= (m-r)*(r-1)
    B = (r+1)*log(2)+log(r)+5
    H = sum(q*log(m/q) for q, s in batches)
    assert H <= m*B + 1e-8
    # Compare exact word-count product against the state-specific logarithmic bound.
    if m <= 22 and masks:
        words = 1
        for q, s in batches:
            words *= (factorial(q)*q**q)**(s-1)
        assert words >= 1
        M = m*(m-1)
        log_inv_p = steps*log(M)-log(words)
        assert log_inv_p <= (r-1)*(len(masks)+2*H)+1e-8
    return steps


def coupon_check(m,k):
    # Inclusion-exclusion expectation of geometric tail; exact rationals.
    from fractions import Fraction
    M=m*(m-1)
    x=sum(Fraction((-1)**(j+1)*comb(k,j)*M,2*j) for j in range(1,k+1))
    y=sum(Fraction(M,2*j) for j in range(1,k+1))
    assert x==y


def main():
    exact=0
    for r in range(2,5):
        avail=[i for i in range(1,1<<r) if i.bit_count()>=2]
        for n in range(6):
            for masks in combinations_with_replacement(avail,n):
                check(r,masks)
                exact+=1
    rng=Random(20261203)
    random_count=0
    for r in range(2,11):
        avail=[i for i in range(1,1<<r) if i.bit_count()>=2]
        for _ in range(200):
            n=rng.randrange(1001)
            # Both sparse and highly concentrated distributions.
            chosen=rng.sample(avail,min(len(avail),rng.randrange(1,21)))
            masks=rng.choices(chosen,k=n)
            check(r,masks,[rng.randrange(1,11) for _ in range(r)])
            random_count+=1
    coupon=0
    for m in range(2,61):
        for k in range(1,m//2+1):
            coupon_check(m,k)
            coupon+=1
    print(f'PASS: {exact} exhaustive support multisets, {random_count} seeded profiles, {coupon} exact coupon identities')


if __name__=='__main__':
    main()
