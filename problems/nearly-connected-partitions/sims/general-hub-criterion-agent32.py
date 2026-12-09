#!/usr/bin/env python3
"""Independent exact regression for the arbitrary-degree hub criteria."""
from functools import lru_cache
from itertools import combinations, combinations_with_replacement


def hall(arms, r, D):
    a = sorted(arms, reverse=True)
    if (1 + sum(a)) % r:
        return False
    for j, x in enumerate(a):
        if 2*x <= D:
            break
        t = D-x
        lhs = r-x + sum(max(0, r-y+t) for y in a[:j])
        rhs = 1+sum(min(y, t) for i, y in enumerate(a) if i != j)
        if lhs > rhs:
            return False
    return True


@lru_cache(None)
def pack(a, r):
    if not a:
        return True
    if sum(a) % r:
        return False
    for k in range(min(len(a)-1, r-1)+1):
        for I in combinations(range(1, len(a)), k):
            if a[0]+sum(a[i] for i in I) == r:
                excluded = set(I) | {0}
                if pack(tuple(x for i, x in enumerate(a) if i not in excluded), r):
                    return True
    return False


def near(arms, r):
    a = tuple(sorted((x for x in arms if x), reverse=True))
    if (1+sum(a)) % r:
        return False
    for k in range(min(len(a), r-1)+1):
        for I in combinations(range(len(a)), k):
            s = sum(a[i] for i in I)
            if s > r-1:
                continue
            J = set(I)
            b = tuple(x for i, x in enumerate(a) if i not in J)
            if s == r-1 and pack(b, r):
                return True
            if s < r-1:
                L = r-s
                if L in b:
                    j = b.index(L)
                    if pack(b[:j]+b[j+1:]+(1,), r):
                        return True
    return False


def exact_cover(arms, r, D, nearly=False):
    v = [(-1, 0)] + [(i, j) for i, L in enumerate(arms) for j in range(1, L+1)]
    n = len(v)
    if n % r:
        return False
    adj = [sum(1 << y for y, (k, t) in enumerate(v)
               if y != x and (abs(j-t) if i == k else j+t) <= D)
           for x, (i, j) in enumerate(v)]

    def legal(mask):
        if not nearly:
            return True
        pts = [v[i] for i in range(n) if mask >> i & 1]
        if len({i for i, _ in pts}) == 1:
            return max(j for _, j in pts)-min(j for _, j in pts)+1 <= r+1
        return 1+sum(max(j for i, j in pts if i == a)
                     for a in {i for i, _ in pts}) <= r+1

    @lru_cache(None)
    def cover(mask):
        if not mask:
            return True
        if mask.bit_count() == r:
            return legal(mask) and all((mask ^ (1 << i)) & ~adj[i] == 0
                                       for i in range(n) if mask >> i & 1)
        b = min((i for i in range(n) if mask >> i & 1), key=lambda i: (adj[i]&mask).bit_count())

        def group(cand, chosen, rem):
            if not rem:
                return legal(chosen) and cover(mask ^ chosen)
            while cand.bit_count() >= rem:
                x = cand & -cand
                cand ^= x
                if group(cand & adj[x.bit_length()-1], chosen | x, rem-1):
                    return True
            return False
        return group(adj[b] & mask, 1 << b, r-1)
    return cover((1 << n)-1)


def main():
    power_cases = near_cases = upper_cases = 0
    for r in range(2, 8):
        for D in range(r, 2*r-1):
            for d in range(1, 5):
                for a in combinations_with_replacement(range(D+1), d):
                    if (sum(a)+1) % r:
                        continue
                    h = hall(a, r, D)
                    assert h == exact_cover(a, r, D), (r, D, a)
                    if h:
                        assert hall([x % r for x in a], r, D), (r, D, a)
                    power_cases += 1
        for d in range(1, 6):
            for a in combinations_with_replacement(range(r+1), d):
                if (sum(a)+1) % r:
                    continue
                q = exact_cover(a, r, r, nearly=True)
                if all(x < r for x in a):
                    assert q == near(a, r), (r, a)
                if q:
                    assert near([x % r for x in a], r), (r, a)
                near_cases += 1
    for r in range(2, 15):
        g = r//2
        D = r+max(0, (g-1)//2)
        # enumerate two exceptional incidences and multiset of good ones
        for d in range(0, 7):
            for small in combinations_with_replacement(range(g+1), d):
                for b in range(3):
                    for large in combinations_with_replacement(range(g+1, r), b):
                        a = small+large
                        if (sum(a)+1) % r == 0:
                            assert hall(a, r, D), (r, D, a)
                            upper_cases += 1
    print('power exact-cover / normalization:', power_cases)
    print('nearly-connected exact-cover / normalization:', near_cases)
    print('two-exception upper-bound profiles:', upper_cases)
    a = (2,2,2,4,4)
    assert hall(a,5,5) and not near(a,5)
    print('strict local gap:', a)


if __name__ == '__main__':
    main()
