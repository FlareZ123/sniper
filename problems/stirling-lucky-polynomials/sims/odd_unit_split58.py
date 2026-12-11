"""Literal reverse-history audit of odd-unit split-chain bound. Python 3, no deps."""
from collections import Counter
from itertools import product, combinations
from math import factorial, prod
import sys


def carries(c):
    q, h, occ = [], 0, set()
    for j, v in enumerate(c):
        if h + v:
            occ.add(j)
        h = max(0, h + v - 1)
        q.append(h)
    e = h
    while h:
        occ.add(len(q))
        h -= 1
        q.append(h)
    return q, e, occ


def histories(c):
    if not any(c):
        yield ()
        return
    q, _, _ = carries(c)
    top = max((i for i, v in enumerate(c) if v == 1), default=-1)
    for j, v in enumerate(c):
        if j != top and not (v == 2 and j > top):
            continue
        b = j
        while q[b]:
            b += 1
        if (b-j) % 2 and b-j != 1:
            continue
        a = list(c)
        a[j] -= 1
        for tail in histories(tuple(a)):
            yield ((j, b),) + tail


def chains(A, E):
    stack, rows, forced = [], [], set()
    for j in sorted(A | E):
        if j in A and j in E:
            if stack:
                stack[-1].append(j)
            else:
                forced.add(j)
        elif j in A:
            stack.append([j])
        else:
            if not stack:
                return None
            row = stack.pop() + [j]
            if (row[-1]-row[0]) % 2:
                return None
            forced.update(x for x in row[1:-1] if (x-row[0]) % 2)
            rows.append([x for x in row if (x-row[0]) % 2 == 0])
    if stack:
        return None
    return rows, forced


def matching(rows, forced, omit):
    result = {x:x for x in forced | omit}
    for row in rows:
        v = [x for x in row if x not in omit]
        result.update(zip(v, v[1:]))
    return result


def run(n):
    stats = Counter()
    for c in product(range(3), repeat=n):
        q, e, occ = carries(c)
        if any(v == 1 and q[j] > 0 and q[j] % 2 == 0 for j,v in enumerate(c)):
            continue
        A = {j for j,v in enumerate(c) if v == 2 or v == 1 and q[j] % 2 == 0}
        L = {j for j,v in enumerate(c) if v == 2 or v == 1 and q[j] % 2 == 1}
        E = occ - {j+1 for j in L}
        base = chains(A,E)
        fibers = Counter()
        for h in histories(c):
            stats['histories'] += 1
            assert {j+1 for j in L} <= occ and len(A) == len(E)
            assert base is not None, (c,h)
            rows, forced = base
            even = {j:b for j,b in h if (b-j)%2 == 0}
            assert set(even) == A and set(even.values()) == E
            omit = {j for j,b in even.items() if j == b} - forced
            assert forced <= {j for j,b in even.items() if j == b}
            assert matching(rows,forced,omit) == even, (c,h,base)
            ext = [b-j for j,b in even.items() if b >= n]
            assert len(ext) == len(set(ext))
            a, aa, ll, ee = list(c), set(A), set(L), set(E)
            for j,b in h:
                qq, _, oo = carries(a)
                assert oo == ee | {i+1 for i in ll}
                Q = [sum(i <= x for i in aa)-sum(i <= x for i in ee) for x in range(n+e+1)]
                assert all(v >= 0 for v in Q)
                assert all((qq[x] if x < len(qq) else 0) == v+(x in ll) for x,v in enumerate(Q))
                if (b-j)%2:
                    assert b == j+1 and j in ll
                    ll.remove(j)
                else:
                    assert j in aa and b in ee and Q[b] == 0
                    assert all(Q[x] > 0 for x in range(j,b))
                    if b > j:
                        assert Q[j] == 1
                    aa.remove(j); ee.remove(b)
                a[j] -= 1
            fibers[tuple(b-j for j,b in h)] += 1
        if not fibers:
            continue
        stats['states'] += 1
        rows, forced = base
        optional = sorted(x for row in rows for x in row[1:-1])
        k, f = sum(x < n for x in E), len(forced)
        configs = Counter()
        for s in range(len(optional)+1):
            for subset in combinations(optional,s):
                mm = matching(rows,forced,set(subset))
                key = tuple(sorted(b-j for j,b in mm.items()))
                configs[key] += 1
                ext = [b-j for j,b in mm.items() if b >= n]
                assert len(ext) == len(set(ext))
        for w, count in fibers.items():
            stats['fibers'] += 1
            evenword = tuple(sorted(d for d in w if d%2==0))
            upper = configs[evenword]*prod(factorial(v) for v in Counter(evenword).values())
            assert count <= upper, (c,w,count,upper)
            z = w.count(0)
            stats[f'optional_{z-f}'] += 1
            if z-f <= 1:
                assert upper <= factorial(k), (c,w,upper,k,f,base)
                assert count <= factorial((sum(c)-e+1)//2)
            elif upper > factorial(k):
                stats['larger_relaxed'] += 1
    return stats


if __name__ == '__main__':
    total = Counter()
    for n in range(1, int(sys.argv[1]) + 1 if len(sys.argv)>1 else 9):
        stats = run(n)
        total.update(stats)
        print(n, dict(sorted(stats.items())), flush=True)
    print('TOTAL', dict(sorted(total.items())))
