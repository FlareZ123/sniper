#!/usr/bin/env python3
"""Finite regression for the unrestricted-diameter mutual-sink line bound.
No third-party packages. Run: python3 interval_sink_agent14.py
These tests support, but do not replace, the analytic proof.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations
from random import Random

stats = Counter()

def distances(adj, start, banned=None):
    d = {start: 0}
    q = deque([start])
    while q:
        x = q.popleft()
        for y in adj[x]:
            if y != banned and y not in d:
                d[y] = d[x] + 1
                q.append(y)
    return d

def check_graph(adj, markings):
    v = len(adj)
    D = [distances(adj, x) for x in range(v)]
    if len(D[0]) != v:
        return
    stats['connected bases'] += 1
    diam = max(max(row.values()) for row in D)
    pairs = list(combinations(range(v), 2))
    def line(x, y):
        d = D[x][y]
        return frozenset(z for z in range(v)
                         if D[x][z] + D[y][z] == d
                         or abs(D[x][z] - D[y][z]) == d)
    lines = {pair: line(*pair) for pair in pairs}
    def L(x, y):
        return lines[tuple(sorted((x, y)))]
    sink = {(r, t): all(D[r][c] == D[r][t]-1 for c in adj[t])
            for r in range(v) for t in range(v) if r != t}
    cut = {t for t in range(v)
           if len(distances(adj, next(x for x in range(v) if x != t), t)) < v-1}
    for T in markings:
        T = frozenset(T)
        if not T or any(adj[t] & T for t in T):
            continue
        R = set(range(v)) - T
        s = len(R)
        if not s:
            continue
        stats['independent markings'] += 1
        stats['diameter >= 6 markings'] += diam >= 6
        p = 2*s
        # All rich blobs have size two. This formula counts every blowup line.
        tr_lines = {L(x,y) for x,y in combinations(T,2)}
        ell = {r: len({L(r,t) for t in T}) for r in R}
        total = p*(p-1)//2 + 2*sum(ell.values()) + len(tr_lines)
        K = {t for t in T if any(u != t and adj[u] <= adj[t] for u in T)}
        delta = max(len(adj[r] & T) for r in R)
        F = T - K - cut
        F = {t for t in F if len(adj[t]) >= 2}
        assert len(F) >= len(T)-len(K)-2*s+1
        assert p*max(0, len(K)-s-delta) <= total
        overlaps = [(x,y) for x,y in combinations(F,2) if adj[x] & adj[y]]
        assert len({L(x,y) for x,y in overlaps}) == len(overlaps)
        for x,y in overlaps:
            assert all(L(x,y) != L(z,w) for z,w in combinations(T,2)
                       if {x,y} != {z,w} and D[z][w] == 2)
        degree = Counter(t for pair in overlaps for t in pair)
        f = len(F)
        if not f:
            continue
        U = {t for t in F if degree[t]*f <= 4*len(overlaps)}
        assert 2*len(U) >= f
        du = max(len(adj[r] & U) for r in R)
        assert (du-1)*f <= 4*len(overlaps)
        bad_r = 0
        for r in R:
            unique = set()
            for c in R:
                pred = [z for z in adj[c] if D[r][z] == D[r][c]-1]
                if len(pred) == 1 and pred[0] in T:
                    unique.add(pred[0])
            assert len(unique) <= s
            S = T - unique - adj[r]
            groups = defaultdict(list)
            for t in S:
                groups[L(r,t)].append(t)
            for group in groups.values():
                if len(group) > 1:
                    assert all(sink[r,t] and t not in K for t in group)
                    assert all(D[x][y] == D[r][x]+D[r][y]
                               for x,y in combinations(group,2))
                    stats['mixed collision pairs'] += len(group)*(len(group)-1)//2
            bad_r += sum(not sink[r,t] for t in U)
            assert sum(not sink[r,t] for t in U) <= ell[r]+s+len(adj[r]&U)
        assert bad_r <= sum(ell.values())+s*s+s*du
        B = {tuple(sorted((x,y))) for x,y in combinations(U,2)
             if not (sink[x,y] and sink[y,x])}
        for x,y in B:
            for a,b in [(x,y),(y,x)]:
                if not sink[a,b]:
                    assert any(D[r][b]+1 == D[a][b] and not sink[r,b]
                               for r in adj[a])
                    stats['directed nonsink witnesses'] += 1
        assert len(B) <= du*bad_r
        db = Counter(t for pair in B for t in pair)
        W = {t for t in U if db[t]*len(U) <= 4*len(B)}
        assert 2*len(W) >= len(U)
        DW = max((sum(z in W and tuple(sorted((t,z))) in B for z in W if z!=t)
                  for t in W), default=0)
        good = defaultdict(list)
        for x,y in combinations(W,2):
            if tuple(sorted((x,y))) in B:
                continue
            interval = frozenset(z for z in range(v) if D[x][z]+D[y][z]==D[x][y])
            assert L(x,y) == interval
            assert max(D[z][w] for z in interval for w in interval) == D[x][y]
            good[interval].append((x,y))
        charges = Counter()
        for group in good.values():
            endpoints = [t for pair in group for t in pair]
            assert len(set(endpoints)) == len(endpoints)
            for (x,y),(z,w) in combinations(group,2):
                stats['interval collision pairs'] += 1
                stats['diameter >= 6 interval collision pairs'] += diam >= 6
                assert D[x][y] == D[z][w]
                for a,b in [(x,z),(x,w),(y,z),(y,w)]:
                    assert not sink[a,b] and not sink[b,a]
                    edge = tuple(sorted((a,b)))
                    assert edge in B
                    charges[edge] += 1
        for (x,y),c in charges.items():
            dx = sum(z in W and tuple(sorted((x,z))) in B for z in W if z!=x)
            dy = sum(z in W and tuple(sorted((y,z))) in B for z in W if z!=y)
            assert c <= min(dx,dy)
        P = sum(len(g) for g in good.values())
        sq = sum(len(g)**2 for g in good.values())
        assert 2*sq <= 2*P+len(B)*DW
        assert not ({L(x,y) for x,y in overlaps} & set(good))
        assert len(tr_lines) >= len(overlaps)+len(good)
        assert len(good)*(2*P+len(B)*DW) >= 2*P*P
        assert 2*bad_r <= total-len(overlaps)-len(good)+s+2*s*du
        stats['finite inequalities'] += 1

def exhaustive():
    for v in range(2,8):
        all_markings = [set(i for i in range(v) if (mask>>i)&1)
                        for mask in range(1,1<<v)]
        for a in range(1,v//2+1):
            edges = [(x,y) for x in range(a) for y in range(a,v)]
            for mask in range(1<<len(edges)):
                adj = [set() for _ in range(v)]
                for i,(x,y) in enumerate(edges):
                    if (mask>>i)&1:
                        adj[x].add(y); adj[y].add(x)
                check_graph(adj, all_markings)

def random_cases():
    rng = Random(20261201)
    for _ in range(650):
        a,b = rng.randint(2,7),rng.randint(2,8)
        v = a+b
        density = rng.choice([.2,.35,.5,.75])
        adj = [set() for _ in range(v)]
        for x in range(a):
            for y in range(a,v):
                if rng.random() < density:
                    adj[x].add(y); adj[y].add(x)
        marks = [set(range(a)),set(range(a,v))]
        for _ in range(15):
            mark = set()
            order = list(range(v)); rng.shuffle(order)
            for t in order:
                if not (adj[t]&mark) and rng.random()<.75:
                    mark.add(t)
            marks.append(mark)
        check_graph(adj, marks)
    # Even cycle plus a long pendant path at a rich vertex: nonuniversal
    # coincident intervals generated by antipodal singleton pairs.
    for cycle in range(8,21,4):
        for path in range(1,9):
            adj = [set() for _ in range(cycle+path)]
            for x,y in [(i,(i+1)%cycle) for i in range(cycle)] + [(1,cycle)] + [(i,i+1) for i in range(cycle,cycle+path-1)]:
                adj[x].add(y); adj[y].add(x)
            check_graph(adj, [set(range(0,cycle,2))])

if __name__ == '__main__':
    exhaustive()
    random_cases()
    for key in sorted(stats):
        print(f'{key}: {stats[key]}')
    print('PASS')
