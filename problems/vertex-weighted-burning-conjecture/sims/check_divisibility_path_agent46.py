#!/usr/bin/env python3
"""Constructive weighted-path burning for a descending divisibility chain.

The proof is in divisibility-chain-total-mass-agent46.md. The tests below
independently compute literal outgoing distances; they are not the theorem.
"""
from random import Random


def potential(a, r):
    u = r % a
    return u * (a - u)


def chain_cover(weights, B):
    """Return (center, radius) pairs, or None if greedy leaves a suffix.

    Weights must be positive and w[i+1] must divide w[i]. For a path in
    opposite orientation reverse the weights and reflect the centers.
    """
    assert all(w > 0 for w in weights)
    assert all(x % y == 0 for x, y in zip(weights, weights[1:]))
    n = len(weights)
    s = 0
    covered_mass = 0
    ans = []
    for r in range(B):
        if s == n:
            return ans
        i = s
        left = 0
        while i + 1 < n and left + weights[i + 1] <= r:
            i += 1
            left += weights[i]
        j = i
        right = 0
        while j + 1 < n and right + weights[j] <= r:
            right += weights[j]
            j += 1
        ans.append((i, r))
        mass = sum(weights[s:j+1])
        if j+1 < n:
            b, c, d, a = weights[s], weights[i], weights[j], weights[j+1]
            assert r-left == r%c and r-right == r%d
            assert mass+c+r%c+r%d == 2*r+b+d
            assert mass+potential(b,r) >= 2*r+1+potential(a,r+1)
            assert covered_mass+mass >= (r+1)**2+potential(a,r+1)
        covered_mass += mass
        s = j+1
    return ans if s == n else None


def literal_check(weights, schedule, B):
    n = len(weights)
    if schedule is None:
        return False
    assert len({r for _,r in schedule}) == len(schedule)
    assert all(0 <= r < B and 0 <= i < n for i,r in schedule)
    prefix = [0]
    for w in weights:
        prefix.append(prefix[-1]+w)
    covered = set()
    for i,r in schedule:
        for j in range(n):
            d = prefix[j]-prefix[i] if i < j else prefix[i+1]-prefix[j+1]
            if d <= r:
                covered.add(j)
    return len(covered) == n


def partitions_from(s, allowed, i=0):
    """All nonincreasing partitions using the allowed (ascending) weights."""
    if s == 0:
        yield ()
        return
    for j in range(i, len(allowed)):
        a = allowed[j]
        if a > s:
            continue
        for tail in partitions_from(s-a, allowed, j):
            yield tail + (a,)


def main():
    count = 0
    for B in range(1, 13):
        for w in partitions_from(B*B, [1,2,4,8,16,32,64,128]):
            assert literal_check(w, chain_cover(w,B), B), (B,w)
            count += 1
    print('powers-of-two exact-square partitions:', count)
    rng = Random(461205)
    count = 0
    for _ in range(10000):
        B = rng.randrange(1, 120)
        g = rng.randrange(1, 20)
        total = B*B+potential(g,B)
        levels = [g]
        while levels[-1] <= total:
            levels.append(levels[-1]*rng.randrange(2,7))
        w = []
        remain = total
        for a in levels[::-1]:
            cap = min(remain//a, 12)
            c = rng.randrange(cap+1)
            w.extend([a]*c)
            remain -= a*c
        # Keep tests small, sometimes fill to the exact sharp mass boundary.
        if rng.randrange(5)==0 and remain//g <= 500:
            w.extend([g]*(remain//g))
        if not w:
            w = [g]
        assert sum(w) <= total
        assert literal_check(w, chain_cover(w,B), B), (B,w)
        count += 1
    print('mixed-divisor sharp-mass tests:', count)
    for B in range(1,50):
        for g in range(1,25):
            n = sum(2*(r//g)+1 for r in range(B))
            assert g*n == B*B+potential(g,B)
            assert chain_cover([g]*(n+1),B) is None
    print('uniform sharpness checks:', 49*24)
    print('PASS')


if __name__ == '__main__':
    main()
