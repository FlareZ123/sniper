#!/usr/bin/env python3
"""Order-90 P-cell deficit/one-star certificate, Agent120.

Kinds 3=2+2+2, 4=2+4, 5=6 (component orders, not exact edge count).
No graph or port matrix enumeration, no floating point or solver status.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product

N = 12
FULL = (1 << N) - 1
ZERO = ((0, 0, 0), (0, 0, 0), 0, (0, 0, 0))
PAIRS = list(combinations(range(3), 2))


def row_types(kinds, t):
    slack = t - 3
    assert slack in (0, 1) and kinds[0] == 3
    rows = []
    for h in product(range(t + 1), repeat=3):
        if not any(h):
            continue
        for delta0 in range(3 * slack + 1):
            b = 2 * h[0] - delta0
            r = tuple(b + hi for hi in h)
            if min(r) < 0 or max(r) > 6 or 2 + b + sum(h) > 11:
                continue
            options = []
            for k, hi in zip(kinds, h):
                if k == 3:
                    di = 2 * hi - b
                    opts = [di] if (0 <= di <= 3 * slack and hi <= 2 + slack and (not di or hi > 0) and (hi <= 2 or di == 3)) else []
                elif k == 4:
                    opts = [eta for eta in range(slack + 1) if 0 <= hi - eta <= 2 and 0 <= b + eta <= 4]
                else:
                    opts = [0]
                options.append(opts)
            for defects in product(*options):
                mins = [hi - int(di > 0) if k == 3 else hi - di if k == 4 else None for k, hi, di in zip(kinds, h, defects)]
                if any(mins[j] + mins[k] < b for j, k in PAIRS if kinds[j] < 5 and kinds[k] < 5):
                    continue
                rows.append((h, defects, b, r))
    return sorted(set(rows))


def profiles(kinds, t):
    types = row_types(kinds, t)
    goal = (t,) * 3 + tuple((t - 3) * (3 if k == 3 else 1 if k == 4 else 0) for k in kinds)

    def visit(start, remaining, rs):
        if not any(remaining):
            yield tuple(rs)
            return
        if len(rs) == N:
            return
        for i in range(start, len(types)):
            h, ds, b, r = types[i]
            rem = tuple(a - v for a, v in zip(remaining, h + ds))
            if min(rem) < 0:
                continue
            yield from visit(i, rem, rs + [types[i]])

    yield from visit(0, goal, [])


def parity_profiles(p, s):
    p = tuple(p) + (ZERO,) * (N - len(p))
    seen = set()
    for odd in combinations(range(N), s):
        odd = set(odd)
        q = tuple(sorted((row, int(i in odd)) for i, row in enumerate(p)))
        if q not in seen:
            seen.add(q)
            yield q


def shape(q):
    g = [tuple(2*x + e for x in h) for (h, defs, b, r), e in q]
    d = [2 + e + b + sum(h) for (h, defs, b, r), e in q]
    return g, d


def precheck(q):
    g, d = shape(q)
    if max(d) > 11:
        return 'degree'
    allowed = [sum(1 << j for j in range(N) if i != j and all(x+y > 0 for x, y in zip(g[i], g[j]))) for i in range(N)]
    for i in range(N):
        if d[i] > allowed[i].bit_count():
            return 'support'
        for j in range(3):
            if g[i][j] <= 2 and d[i] > sum(v[j] > 0 for v in g):
                return 'support'
    for j in range(3):
        z = [i for i in range(N) if g[i][j] == 0]
        if sum(d[i] for i in z) > sum(min(d[i], len(z) if g[i][j] >= 3 else 1) for i in range(N) if g[i][j] > 0):
            return 'zero_capacity'
    return None


def cut_caps(q, kinds):
    """U[C] is a necessary upper bound on the number of internal P edges of C."""
    _, d = shape(q)
    need = [0] * (FULL + 1)
    degree = [0] * (FULL + 1)
    for C in range(1, FULL + 1):
        n = C.bit_count()
        h, de, r, b = [0]*3, [0]*3, [0]*3, 0
        for i, ((hi, di, bi, ri), _) in enumerate(q):
            if C >> i & 1:
                for j in range(3):
                    h[j] += hi[j]
                    de[j] += di[j]
                    r[j] += ri[j]
                b += bi
                degree[C] += d[i]
        comps = []
        for j, k in enumerate(kinds):
            if k == 3:
                comps.append([(2, h[j])]*(3-de[j]) + [(2, h[j]-1)]*de[j])
            elif k == 4:
                comps.append([(2, h[j]-de[j]), (4, b+de[j])])
            else:
                comps.append([(6, r[j])])
        for l in range(3):
            choices = [(0, 0)]
            for j in range(3):
                if j == l:
                    continue
                for size, capture in comps[j]:
                    choices += [(z+size, w+capture) for z, w in choices]
            for lim, offset in ((15-n, 0), (9-n, r[l])):
                if lim >= 0:
                    u = max(w for z, w in choices if z <= lim)
                    need[C] = max(need[C], (3*n+1)//2-sum(r)+2*(u+offset))
    return [(degree[C]-max(need[C], need[FULL^C]))//2 for C in range(FULL+1)]


@lru_cache(None)
def subsets_of_size(mask, k):
    return tuple(sum(1 << i for i in c) for c in combinations([i for i in range(N) if mask >> i & 1], k))


def one_star_obstruction(q, kinds):
    g, d = shape(q)
    U = cut_caps(q, kinds)
    if min(U) < 0:
        return 'negative_cap'
    for i in range(N):
        allowed = sum(1 << j for j in range(N) if i != j and all(x+y > 0 for x, y in zip(g[i], g[j])))
        bad = [(1<<j)|(1<<k) for j, k in combinations([u for u in range(N) if allowed >> u & 1], 2) if min(g[i][s]+g[j][s]+g[k][s] for s in range(3)) < 3]
        caps = {}
        for C in range(FULL+1):
            if C >> i & 1:
                continue
            cap, m = U[C|(1<<i)], C & allowed
            if cap < min(d[i], m.bit_count()):
                caps[m] = min(cap, caps.get(m, N))
        gates = sorted(caps.items(), key=lambda x: x[1]-x[0].bit_count())
        # Every actual graph supplies one such N(v); independent stars need not fit together.
        if not any(all(s&m != m for m in bad) and all((s&m).bit_count() <= cap for m, cap in gates) for s in subsets_of_size(allowed, d[i])):
            return 'one_star'
    return None


def run(kinds, t, s):
    counts, survivors = Counter(), []
    for p in profiles(kinds, t):
        counts['row_profiles'] += 1
        for q in parity_profiles(p, s):
            counts['parity_profiles'] += 1
            why = precheck(q)
            if not why:
                why = one_star_obstruction(q, kinds)
            if why:
                counts[why] += 1
            else:
                survivors.append(q)
    return counts, survivors


# Expected counts guard accidental loss of branches. The zero survivor
# assertion is the actual exclusion; all necessary gates are derived in the note.
EXPECTED = {
    ('333',4,3):(8,70,9), ('334',4,3):(28,317,21),
    ('335',4,3):(530,8449,19), ('344',4,3):(162,2200,97),
    ('333',4,1):(8,30,0), ('334',4,1):(28,119,0),
    ('335',4,1):(530,2536,0), ('344',4,1):(162,748,2),
    ('345',4,1):(2389,12424,3),
    ('333',3,3):(1,4,1), ('334',3,3):(1,4,1),
    ('335',3,3):(21,191,1), ('344',3,3):(1,4,1), ('345',3,3):(21,191,1),
}


if __name__ == '__main__':
    import sys
    tasks = [(k,int(t),int(s)) for k,t,s in (arg.split(':') for arg in sys.argv[1:])] if len(sys.argv)>1 else list(EXPECTED)
    for k,t,s in tasks:
        counts, survivors = run(tuple(map(int,k)), t, s)
        print(k, t, s, dict(counts), 'survivors', len(survivors), flush=True)
        if (k,t,s) in EXPECTED:
            assert (counts['row_profiles'], counts['parity_profiles'], counts['one_star']) == EXPECTED[k,t,s]
            assert not survivors
    print('All requested registered exclusions PASS', flush=True)
