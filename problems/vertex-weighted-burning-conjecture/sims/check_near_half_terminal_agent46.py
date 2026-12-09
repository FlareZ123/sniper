#!/usr/bin/env python3
"""Deterministic constructive diagnostic for the near-half terminal theorem.

No numerical optimization or third-party libraries.  All verification is on the
literal directed departure-weight path, not on rounded proxy radii.
"""
from random import Random
from itertools import accumulate
from heapq import heappop, heappush
from functools import lru_cache


def pack(starts, width, q):
    out = []
    for i in starts:
        if not out or i >= out[-1] + width:
            out.append(i)
            if len(out) == q:
                return out
    return None


def construct(w, L, c):
    n = len(w)
    B = 2 * L + c
    assert n > 0 and c >= 1 and L >= 2 * (c + 2)**2
    assert min(w) >= 1 and all(v >= L for v in w[:-1])
    assert sum(w[:-1]) <= B * B - 1
    if n <= B:
        return [(i, i, i, i + 1) for i in range(n)], 'singleton'
    if n == B + 1:
        i = next(i for i in range(n - 1) if w[i] < B)
        plan = [(B - 1, i, i, i + 2)]
        plan.extend((r, v, v, v + 1) for r, v in enumerate(
            j for j in range(n) if j not in (i, i + 1)))
        return plan, 'pair'

    plan = []
    occupied = [False] * n

    def add(radius, center, start, end):
        assert 0 <= start <= center < end <= n
        assert not any(occupied[start:end])
        occupied[start:end] = [True] * (end - start)
        plan.append((radius, center, start, end))

    if n <= 2 * B + 1:
        m = 0
        branch = 'medium-window'
    else:
        x = n - 2 * B
        q, odd = divmod(x, 2)
        u = c - q
        assert 1 <= q <= c and 0 <= u
        # p[i] is the sum of excesses at i+1 and i+2, i.e. the
        # four-block starting at i. No terminal excess is used.
        p = [w[i+1] + w[i+2] - 2 * L for i in range(n - 3)]
        if not odd:
            starts = pack((i for i, v in enumerate(p) if v <= u), 4, q)
            assert starts is not None
            m = q
            for j, i in enumerate(starts):
                add(B - 1 - j, i + 1, i, i + 4)
            branch = 'even-quads'
        else:
            starts = pack((i for i, v in enumerate(p) if v < u), 4, q + 1)
            if starts is not None:
                m = q + 1
                for j, i in enumerate(starts):
                    add(B - 1 - j, i + 1, i, i + 4)
                branch = 'odd-quads'
            else:
                starts = pack((i for i in range(len(p)-1)
                               if max(p[i], p[i+1]) <= u), 5, q)
                assert starts is not None
                m = q
                for j, i in enumerate(starts):
                    add(B - 1 - j, i + 2, i, i + (5 if j == 0 else 4))
                branch = 'odd-quints'

    Bp = B - m
    left = n - sum(occupied)
    d = left - Bp
    T = (d + 1) // 2
    e = 2 * T - d
    assert d > 0 and e in (0, 1)
    cand = [(i, i-1, i+2) for i in range(1, n-1)
            if not any(occupied[i-1:i+2])]
    if e:
        i = next(i for i in range(n-1)
                 if not occupied[i] and not occupied[i+1]
                 and (i == 0 or occupied[i-1]))
        cand.append((i, i, i+2))
    cand.sort()
    # Within each class any two centers differ by at least 3. The possible
    # left-endpoint pair is also disjoint from any triple at distance >=3.
    for phase in range(3):
        chosen = sorted(cand[phase::3], key=lambda v: w[v[0]])[:T]
        if len(chosen) == T and all(w[i] <= Bp-T+j for j, (i,_,_) in enumerate(chosen)):
            for j, (i, lo, hi) in enumerate(chosen):
                add(Bp-T+j, i, lo, hi)
            break
    else:
        raise AssertionError(('no Hall match', n, L, c, branch))
    rest = [i for i in range(n) if not occupied[i]]
    assert len(rest) <= Bp-T
    for r, i in enumerate(rest):
        add(r, i, i, i+1)
    return plan, branch


def verify(w, B, plan, simulate=True):
    n = len(w)
    p = [0] + list(accumulate(w))
    def dist(i, j):
        return p[j] - p[i] if i <= j else p[i+1] - p[j+1]
    radii = [r for r, _, _, _ in plan]
    assert len(radii) <= B and len(radii) == len(set(radii))
    assert all(0 <= r < B for r in radii)
    covered = [False] * n
    for r, i, lo, hi in plan:
        assert 0 <= lo <= i < hi <= n
        for j in range(lo, hi):
            assert not covered[j] and dist(i, j) <= r
            covered[j] = True
    assert all(covered)
    if simulate:
        # Shortest arrival times from proposed sources; skipped sources already
        # burning never improve arrival times, so this is a valid schedule.
        times = [B + max(w) + 1] * n
        heap = []
        for r, i, _, _ in plan:
            t = B-r
            if t < times[i]:
                times[i] = t
                heappush(heap, (t, i))
        while heap:
            t, i = heappop(heap)
            if t != times[i]:
                continue
            for j in (i-1, i+1):
                if 0 <= j < n and t+w[i] < times[j]:
                    times[j] = t+w[i]
                    heappush(heap, (times[j], j))
        assert max(times) <= B


def excesses(rng, E, k, style):
    if k == 0:
        return []
    a = [0] * k
    if style == 0:
        return a
    if style == 1:
        a[rng.randrange(k)] = E
        return a
    if style == 2:
        return [E//k + (i < E % k) for i in range(k)]
    if style == 3:
        # Exact weak composition, chosen uniformly by stars and bars.
        bars = [-1] + sorted(rng.sample(range(E+k-1), k-1)) + [E+k-1]
        return [y-x-1 for x, y in zip(bars, bars[1:])]
    if style == 4:
        chosen = list(range(rng.randrange(2), k, 2)) or [0]
    elif style == 5:
        chosen = sorted(rng.sample(range(k), max(1, k//5)))
    else:
        chosen = list(range(max(1, k//5)))
    for j, i in enumerate(chosen):
        a[i] = E//len(chosen) + (j < E % len(chosen))
    return a


def check_deque_obstruction():
    # Independent exhaustive literal interval oracle on the small witness.
    w = [1,1,4,1,1,3,1,1,1,3,1,1,4,1,5]
    B = 5
    assert sum(w[:-1]) == B*B-1
    p = [0] + list(accumulate(w))
    n = len(w)
    def dist(i,j):
        return p[j]-p[i] if i<=j else p[i+1]-p[j+1]
    balls = [[(min(j for j in range(n) if dist(i,j)<=r),
               max(j for j in range(n) if dist(i,j)<=r)+1)
              for i in range(n)] for r in range(B)]
    def right(s,r):
        return max(hi for lo,hi in balls[r] if lo<=s<hi)
    def left(t,r):
        return min(lo for lo,hi in balls[r] if lo<t<=hi)
    @lru_cache(None)
    def extreme(s,t,a,b):
        if s>=t: return True
        if a>b: return False
        return any(extreme(right(s,r),t,aa,bb) or
                   extreme(s,left(t,r),aa,bb)
                   for r,aa,bb in ((a,a+1,b),(b,a,b-1)))
    assert not extreme(0,n,0,B-1)
    s=0
    for r in (1,0,3,4,2):
        s=right(s,r)
    assert s==n


def main():
    check_deque_obstruction()
    rng = Random(46061206)
    counts = {}
    max_n = 0
    for c in range(1, 17):
        for L in (2*(c+2)**2, 2*(c+2)**2 + rng.randrange(1, 15)):
            B = 2*L+c
            orders = [1, B, B+1, B+2, 2*B-1, 2*B, 2*B+1]
            orders += [2*B+x for x in range(2, 2*c+2)]
            for n in orders:
                E = B*B-1-L*(n-1)
                assert E >= 0
                for style in range(7):
                    w = [L+v for v in excesses(rng, E, n-1, style)]
                    w += [[1, L, B*B+1][(n+style)%3]]
                    plan, branch = construct(w, L, c)
                    verify(w, B, plan)
                    counts[branch] = counts.get(branch, 0) + 1
                    max_n = max(max_n, n)
    print('PASS', sum(counts.values()), 'literal covers / timed arrival checks;', counts, 'max order', max_n)


if __name__ == '__main__':
    main()
