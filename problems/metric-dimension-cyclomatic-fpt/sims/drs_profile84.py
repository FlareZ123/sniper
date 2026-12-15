#!/usr/bin/env python3
"""Exact regression of affine thread profiles and the rank <= 2 collision test.
Only standard library. Tests literal BFS against compressed profiles; not an
implementation of the symbolic arrangement / integer-programming optimizer.
"""
from collections import deque
from itertools import combinations
import random


def bfs(g):
    out = []
    for r in range(len(g)):
        d = [-1] * len(g)
        d[r] = 0
        q = deque([r])
        while q:
            x = q.popleft()
            for y in g[x]:
                if d[y] < 0:
                    d[y] = d[x] + 1
                    q.append(y)
        out.append(d)
    return out


def threads(g):
    B = {v for v in range(len(g)) if len(g[v]) != 2} or {0}
    paths, used = [], set()
    for v in sorted(B):
        for w in sorted(g[v]):
            if tuple(sorted((v, w))) in used:
                continue
            p = [v, w]
            used.add(tuple(sorted((v, w))))
            while p[-1] not in B:
                x, = g[p[-1]] - {p[-2]}
                edge = tuple(sorted((p[-1], x)))
                assert edge not in used
                used.add(edge)
                p.append(x)
            paths.append(p)
    assert 2 * len(used) == sum(map(len, g))
    loc = {v: (-1, v) for v in B}
    for i, p in enumerate(paths):
        for j, v in enumerate(p[1:-1], 1):
            assert v not in loc
            loc[v] = (i, j)
    assert len(loc) == len(g)
    return B, paths, loc


def routes(P, loc, D, qt, mark):
    """Return endpoint-route lines (slope, intercept), and optional abs kink."""
    mt, s = loc[mark]
    if mt < 0:
        ends = [(s, 0)]
    else:
        p = P[mt]
        ends = [(p[0], s), (p[-1], len(p)-1-s)]
    if qt[0] < 0:
        return [(0, D[qt[1]][b]+off) for b, off in ends], None
    t = qt[0]
    p = P[t]
    lines = [(a, base+D[e][b]+off)
             for a, base, e in [(1, 0, p[0]), (-1, len(p)-1, p[-1])]
             for b, off in ends]
    return lines, s if t == mt else None


def pieces(g, D, marks):
    B, P, loc = threads(g)
    out = []
    types = [((-1, v), [v], 0, 0) for v in sorted(B)]
    types += [((t, 0), p, 1, len(p)-2) for t, p in enumerate(P) if len(p)>2]
    for qt, vertices, lo, hi in types:
        R = [routes(P, loc, D, qt, s) for s in marks]
        cuts = {lo, hi+1}
        for lines, kink in R:
            all_lines = lines if kink is None else lines+[(1,-kink),(-1,kink)]
            for (a,b),(c,d) in combinations(all_lines,2):
                if a != c:
                    cut = (d-b)//(a-c)+1
                    if lo < cut <= hi:
                        cuts.add(cut)
        cuts = sorted(cuts)
        for l, stop in zip(cuts, cuts[1:]):
            h = stop-1
            chosen = []
            for lines, kink in R:
                avail = lines if kink is None else lines+([(-1,kink)] if l<=kink else [(1,-kink)])
                chosen.append(min(avail, key=lambda ab: ab[0]*l+ab[1]))
            a0,b0 = chosen[0]
            v = tuple(a-a0 for a,b in chosen[1:])
            z = tuple(b-b0 for a,b in chosen[1:])
            assert set(v) <= {0,2} or set(v) <= {0,-2}
            for x in range(l,h+1):
                u = vertices[x]
                assert tuple(a*x+b for a,b in zip(v,z)) == tuple(D[u][s]-D[u][marks[0]] for s in marks[1:])
            out.append((l,h,v,z))
    assert sum(h-l+1 for l,h,v,z in out) == len(g)
    return out


def collision(P, Q):
    l,h,v,z = P
    L,H,w,Z = Q
    rows = []
    for a,b,s,t in zip(v,w,z,Z):
        if (t-s)%2:
            return False
        rows.append((a//2,-b//2,(t-s)//2))
    nonzero = [(a,b,r) for a,b,r in rows if a or b]
    if any(r for a,b,r in rows if not a and not b):
        return False
    if not nonzero:
        return True
    a,b,r = nonzero[0]
    for c,d,s in nonzero[1:]:
        det = a*d-b*c
        if det:
            assert abs(det) == 1
            x,y = (r*d-b*s)//det, (a*s-r*c)//det
            return l<=x<=h and L<=y<=H and all(u*x+v*y==z for u,v,z in rows)
    # All coefficient rows parallel. Check consistency before the box.
    if any(a*s!=c*r or b*s!=d*r for c,d,s in rows):
        return False
    if not b:
        return l<=a*r<=h
    if not a:
        return L<=b*r<=H
    vals = [b*(r-a*l), b*(r-a*h)]
    return max(min(vals),L) <= min(max(vals),H)


def verify(g, marks, D, counts):
    expected = len({tuple(D[x][s]-D[x][marks[0]] for s in marks[1:]) for x in range(len(g))}) == len(g)
    P = pieces(g,D,marks)
    # Every interval pair is checked independently, even after a collision.
    bad = False
    for i,(l,h,v,z) in enumerate(P):
        bad |= l<h and not any(v)
        for Q in P[i+1:]:
            L,H,w,Z = Q
            actual = any(tuple(a*x+b for a,b in zip(v,z)) == tuple(a*y+b for a,b in zip(w,Z))
                         for x in range(l,h+1) for y in range(L,H+1))
            assert collision((l,h,v,z),Q) == actual
            counts['pairs'] += 1
            bad |= actual
    assert expected == (not bad)
    counts['sets'] += 1
    counts['pieces'] += len(P)


def graph(n, edges):
    g = [set() for _ in range(n)]
    for u,v in edges:
        assert u!=v
        g[u].add(v)
        g[v].add(u)
    return g


def main():
    counts = dict(graphs=0, sets=0, pieces=0, pairs=0)
    for n in range(3,6):
        E = list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            g = graph(n,[e for j,e in enumerate(E) if mask>>j&1])
            if min(map(len,g))<2:
                continue
            D=bfs(g)
            if -1 in D[0]:
                continue
            counts['graphs']+=1
            for s in range(1,1<<n):
                verify(g,[i for i in range(n) if s>>i&1],D,counts)
    rng=random.Random(84020261215)
    # Subdivided cycles with chords: long threads, loops, parallel threads,
    # and marks near kinks; include pure cycles.
    for trial in range(600):
        n=rng.randrange(3,10)
        E={tuple(sorted((i,(i+1)%n))) for i in range(n)}
        for _ in range(rng.randrange(0,7)):
            E.add(tuple(sorted(rng.sample(range(n),2))))
        edges=[]
        N=n
        for a,b in sorted(E):
            for _ in range(rng.randrange(0,5)):
                edges.append((a,N)); a=N; N+=1
            edges.append((a,b))
        g=graph(N,edges); D=bfs(g)
        counts['graphs']+=1
        for _ in range(8):
            verify(g,rng.sample(range(N),rng.randrange(1,min(9,N)+1)),D,counts)
    print(counts)
    print('PASS: literal BFS, every affine piece and every rank <= 2 collision test')


if __name__=='__main__':
    main()
