"""Independent literal carry-one reconstruction and active-row occupancy audit.

No imports from the author certificates.  Run with a maximum entry length.
Only finite regression evidence; the all-order proof is in the review note.
"""
from collections import defaultdict, deque, Counter
from functools import lru_cache
from itertools import product
from math import comb, factorial
import json
import sys


def entry_data(c):
    q, occ, h = [], [], 0
    for j in range(len(c) + sum(c) + 1):
        z = c[j] if j < len(c) else 0
        if h + z:
            occ.append(j)
        h = max(0, h + z - 1)
        q.append(h)
    return q, set(occ)


def literal_histories(c):
    if not any(c):
        yield ()
        return
    q, _ = entry_data(c)
    single = max((j for j, z in enumerate(c) if z == 1), default=-1)
    labels = ([single] if single >= 0 else []) + [j for j, z in enumerate(c) if z == 2 and j > single]
    for j in labels:
        b = j
        while q[b]:
            b += 1
        d = b - j
        if d % 2 and q[j] != 1:
            continue
        cc = list(c)
        cc[j] -= 1
        for tail in literal_histories(tuple(cc)):
            yield ((j, b, d, q[j]),) + tail


def rows(A, E, c):
    live = deque()
    out = []
    owner = {}
    for x in sorted(A | E):
        aa, ee = x in A, x in E
        if aa and not ee:
            r = len(out)
            out.append({'birth': x, 'end': None, 'normal': c[x] == 2, 'vertices': [x], 'forced': set()})
            owner[x] = r
            if c[x] == 2:
                live.appendleft(r)
            else:
                live.append(r)
        elif ee and not aa:
            assert live
            r = live.popleft()
            out[r]['end'] = x
            out[r]['vertices'].append(x)
        elif live:
            r = live[0]
            out[r]['vertices'].append(x)
            owner[x] = r
            if c[x] == 1:
                out[r]['forced'].add(x)
                live.rotate(-1)
    assert not live
    return out, owner


@lru_cache(None)
def stirling(n, k):
    if n == 0:
        return int(k == 0)
    if k <= 0 or k > n:
        return 0
    return stirling(n - 1, k - 1) + k * stirling(n - 1, k)


def falling(n, k):
    return factorial(n) // factorial(n-k) if 0 <= k <= n else 0


def occupancy_count(n, R, M, t):
    if not (0 <= t <= M <= R):
        return 0
    return sum(comb(M, R-j) * factorial(j) * stirling(n, j)
               for j in range(max(0, R-t), min(n, R)+1))


def audit_entry(c, stats):
    n = len(c)
    q0, O = entry_data(c)
    A = {j for j,z in enumerate(c) if z == 2 or (z == 1 and q0[j] % 2 == 0)}
    L = {j for j,z in enumerate(c) if z == 2 or (z == 1 and q0[j] % 2 == 1)}
    E0 = O - {j+1 for j in L}
    k0 = sum(x < n for x in E0)
    grouped = {}
    for hist in literal_histories(c):
        if not hist:
            continue
        stats['histories'] += 1
        w = tuple(event[2] for event in hist)
        J = sum(d > 1 and d % 2 == 1 for d in w)
        z = w.count(0)
        u = sum(d == 1 for d in w)
        m = k0 - z + J
        assert m >= 0 and u+z+m == sum(x<n for x in O)+int(n-1 in L)
        marked_starts = {j+1 for j,b,d,q in hist if d > 1 and d % 2}
        assert len(marked_starts) == J
        virtual = []
        for time, (j,b,d,q) in enumerate(hist):
            if d % 2:
                if d > 1:
                    assert c[j+1] == 2
                    virtual.append((time, j+1, b, d-1, True))
            elif not (d == 0 and j in marked_starts):
                virtual.append((time,j,b,d,False))
        assert {j for tm,j,b,d,mark in virtual} == A
        assert {b for tm,j,b,d,mark in virtual} == E0
        assert sum(d==0 for tm,j,b,d,mark in virtual) == z-J
        # Check the literal-to-virtual interval identity at every actual time.
        state = list(c)
        for tm, event in enumerate(hist):
            qq, _ = entry_data(state)
            pending_odd = {j for j,b,d,q in hist[tm:] if d % 2}
            for x in range(len(qq)):
                vv = sum(j <= x < b for t,j,b,d,mk in virtual if t >= tm)
                assert qq[x] == vv + int(x in pending_odd)
            state[event[0]] -= 1
        # The inherited exterior prefix in virtual-event order is forced.
        prefix = []
        cut = 0
        while cut < len(virtual):
            v = virtual[cut]
            if c[v[1]] == 1 and v[2] >= n:
                assert not v[4] and v[3] > 0
                prefix.append(v)
                cut += 1
            else:
                break
        residual = virtual[cut:]
        assert not any(c[j] == 1 and b >= n for tm,j,b,d,mk in residual)
        AA = A - {v[1] for v in prefix}
        EE = E0 - {v[2] for v in prefix}
        rr, owner = rows(AA, EE, c)
        ext = {b:(tm,j,b,d,mk) for tm,j,b,d,mk in residual if b >= n}
        e = tuple((b,v[0]) for b,v in sorted(ext.items()))
        B = [r['end'] if r['end'] < n else ext[r['end']][1] for r in rr]
        active = [r for r in range(len(rr)) if B[r] > rr[r]['birth']]
        active_set = set(active)
        R = len(active)
        M = sum(rr[r]['normal'] for r in active)
        internal = [(tm,j,b,d,mk) for tm,j,b,d,mk in residual if b < n and d > 0]
        assert len(internal) == m and R <= m
        marks = [v for v in internal if v[4]]
        ordinary = [v for v in internal if not v[4]]
        t = len(marks)
        assert t == J - sum(v[4] for v in ext.values())
        assert t <= M
        mark_rows = tuple(owner[j] for tm,j,b,d,mk in marks)
        ord_rows = tuple(owner[j] for tm,j,b,d,mk in ordinary)
        assert len(set(mark_rows)) == t
        assert set(mark_rows) <= active_set and set(ord_rows) <= active_set
        assert active_set - set(ord_rows) <= set(mark_rows)
        # Every selected row segment has exactly the canonical row vertices/cuts.
        for tm,j,b,d,mk in residual:
            if d:
                r = owner[j]
                assert b in rr[r]['vertices']
                assert not any(j < f < b for f in rr[r]['forced'])
                if mk:
                    assert j == rr[r]['birth'] and rr[r]['normal']
        # Suffix decoder uses only e and the ordinary-token row map.
        endpoint = list(B)
        for tm,j,b,d,mk in ordinary:
            r = owner[j]
            assert endpoint[r] == b
            endpoint[r] -= d
            assert endpoint[r] == j
        residual_lengths = [endpoint[r] - rr[r]['birth'] for r in active]
        assert all(x >= 0 for x in residual_lengths)
        assert Counter(x for x in residual_lengths if x) == Counter(v[3] for v in marks)
        assert sum(x > 0 for x in residual_lengths) == t
        oddcode = (mark_rows, tuple(j for j,b,d,q in hist if d == 1))
        evencode = (ord_rows, tuple(j for j,b,d,q in hist if d == 0))
        fiber = grouped.setdefault(w, {'prefix': tuple(prefix), 'classes': {}})
        assert fiber['prefix'] == tuple(prefix)
        g = fiber['classes'].setdefault(e, {'R':R,'M':M,'t':t,'m':m,'u':u,'z':z,'odd':set(),'even':set(),'count':0})
        assert (g['R'],g['M'],g['t']) == (R,M,t)
        assert oddcode not in g['odd'] and evencode not in g['even']
        g['odd'].add(oddcode); g['even'].add(evencode); g['count'] += 1
    stats['fibers'] += len(grouped)
    for fiber in grouped.values():
        for g in fiber['classes'].values():
            R,M,t,m,u,z = (g[k] for k in ['R','M','t','m','u','z'])
            old = min(falling(R,t)*factorial(u), R**(m-t)*factorial(z))
            new = min(falling(M,t)*factorial(u), occupancy_count(m-t,R,M,t)*factorial(z))
            assert g['count'] <= new <= old
            stats['exterior_classes'] += 1
            stats['strict_occupancy_improvements'] += int(new < old)
            stats['strict_even_improvements'] += int(occupancy_count(m-t,R,M,t) < R**(m-t))
            stats['strict_normal_birth_improvements'] += int(falling(M,t) < falling(R,t))


def main():
    maximum = int(sys.argv[1]) if len(sys.argv)>1 else 6
    stats = Counter()
    for n in range(1,maximum+1):
        before = stats['histories']
        for c in product(range(3), repeat=n):
            if any(c):
                audit_entry(c, stats)
        print(json.dumps({'n':n, 'new_histories':stats['histories']-before, 'cumulative':dict(stats)}), flush=True)
    print('PASS ' + json.dumps(dict(stats), sort_keys=True), flush=True)


if __name__ == '__main__':
    main()
