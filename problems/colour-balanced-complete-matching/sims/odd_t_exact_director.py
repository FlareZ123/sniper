#!/usr/bin/env python3
"""Construct the endpoint-aligned balanced coloring and exact matching."""
from collections import Counter, deque
from itertools import combinations

def edge(u, v):
    assert u != v
    return (min(u, v), max(u, v))

def construct(s, t):
    assert s >= 3 and s % 2 == t % 2 == 1 and t >= 1
    q = s*t
    k = (s*s+1)//2
    n = 2*k*t
    L = t*(n-1)
    groups = [list(range(i*q, (i+1)*q)) for i in range(s)]
    B = list(range(s*q, n))
    h = (s-1)//2
    m = min(s, t)
    r = (s-m)//2
    selected = list(range(m-1)) + [s-1]
    minus, plus = [], []
    for i in range(m-1, s-1, 2):
        if r % 2 and i == s-3:
            plus.extend([i, i+1])
        else:
            minus.append(i)
            plus.append(i+1)
    assert len(minus)%2 == len(plus)%2 == 0
    multiplicity = {ij:t for ij in combinations(range(s), 2)}
    for sign, xs in [(-1, minus), (1, plus)]:
        for i,j in zip(xs[::2], xs[1::2]):
            multiplicity[i,j] += sign
    avail = [deque(g) for g in groups]
    M = []
    for (i,j), x in multiplicity.items():
        for _ in range(x):
            M.append(edge(avail[i].popleft(),avail[j].popleft()))
    reserved = {}
    for b,i in zip(B, selected):
        e = edge(b,avail[i].popleft())
        M.append(e)
        reserved[e] = ('d', i//2 if i < s-1 and i % 2 == 0 else h)
    for u,v in zip(B[m::2], B[m+1::2]):
        e = edge(u,v)
        M.append(e)
        reserved[e] = ('d',h)
    for a in avail:
        assert len(a)%2 == 0
        while a:
            M.append(edge(a.popleft(),a.popleft()))
    assert sorted(v for e in M for v in e) == list(range(n))
    colors = dict(reserved)
    # Full cross blocks and endpoint-aligned fillers, avoiding the witness's B edges.
    pool = [deque(edge(u,b) for u in g for b in B if edge(u,b) not in reserved) for g in groups]
    for i,j in multiplicity:
        c = ('x',i,j)
        for u in groups[i]:
            for v in groups[j]:
                colors[edge(u,v)] = c
        for a in (i,j):
            for _ in range(t*(t-1)//2):
                e = pool[a].popleft()
                assert e not in colors
                colors[e] = c
    for i,g in enumerate(groups):
        c = ('d',i//2)
        for e in combinations(g,2):
            colors[e] = c
    counts = Counter(colors.values())
    remaining = deque(e for a in pool for e in a)
    remaining.extend(e for e in combinations(B,2) if e not in reserved)
    for i in range(h+1):
        c = ('d',i)
        assert counts[c] <= L
        for _ in range(L-counts[c]):
            e = remaining.popleft()
            assert e not in colors
            colors[e] = c
    assert not remaining
    assert len(colors) == n*(n-1)//2
    counts = Counter(colors.values())
    assert len(counts) == k and set(counts.values()) == {L}
    matched = Counter(colors[e] for e in M)
    discrepancy = sum(abs(matched[c]-t) for c in counts)
    assert discrepancy == 2*((r+1)//2)
    # Check that every cross-colored B edge is incident to a group of its color.
    for (u,v),c in colors.items():
        if c[0] == 'x' and v >= s*q:
            assert u < s*q and u//q in c[1:]
    return n, discrepancy


if __name__ == '__main__':
    cases = 0
    for s in range(3,10,2):
        for t in range(1,10,2):
            n,f = construct(s,t)
            print(f's={s:2d} t={t:2d} n={n:4d} min={f:2d}')
            cases += 1
    print(f'PASS: {cases} complete balanced colorings and matching witnesses')
