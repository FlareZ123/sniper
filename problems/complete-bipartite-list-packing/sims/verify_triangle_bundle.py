#!/usr/bin/env python3
"""Exact small regression for triangle-bundle trail and switching lemmas.

No numerical optimization: exhaust coloured matching triples on 4 labels,
all subsets of degree-two vertices marked constrained, and the switching map.
The rational last inequality is checked for all positive a<=b<=c, sum<d<=60.
The manuscript proves the lemmas without finite-size restrictions.
"""
from fractions import Fraction
from itertools import combinations, product


def matchings(vertices):
    if not vertices:
        yield ()
        return
    x, *rest = vertices
    yield from matchings(rest)
    for y in rest:
        for m in matchings([z for z in rest if z != y]):
            yield ((x, y),) + m


def graph(ms, d):
    es = [e for m in ms for e in m]
    inc = [[] for _ in range(d)]
    for k, (u, v) in enumerate(es):
        inc[u].append(k)
        inc[v].append(k)
    return es, inc


def trail(es, p, v, e):
    start = v, e
    path = []
    while True:
        path.append((v, e))
        a, b = es[e]
        w = b if v == a else a
        if (w, e) not in p:
            return (w, e), path
        v, e = w, p[w, e]
        assert (v, e) != start


def pure_cycle(inc, es, j):
    reached = {j}
    todo = [j]
    while todo:
        u = todo.pop()
        if len(inc[u]) != 2:
            return False
        for k in inc[u]:
            a, b = es[k]
            v = b if u == a else a
            if v not in reached:
                reached.add(v)
                todo.append(v)
    return True


def pairing(ms, d, constrained):
    es, inc = graph(ms, d)
    p = {}
    def pair(v, e, f):
        p[v, e] = f
        p[v, f] = e
    def unpair(v, e, f):
        assert p.pop((v, e)) == f
        assert p.pop((v, f)) == e
    for v in constrained:
        pair(v, *inc[v][:2])
    relaxed = set()
    while True:
        bad = None
        for v in range(d):
            if v in constrained - relaxed or len(inc[v]) < 2:
                continue
            for e in inc[v]:
                end, path = trail(es, p, v, e)
                if end[0] == v:
                    bad = (v, path)
                    break
            if bad:
                break
        if not bad:
            break
        v, path = bad
        interior = path[1:]
        w, e = next(((w, e) for w, e in interior if len(inc[w]) == 3), interior[0])
        f = p[w, e]
        unpair(w, e, f)
        if len(inc[w]) == 3:
            g = next(k for k in inc[w] if k not in (e, f))
            assert (w, g) not in p
            pair(w, e, g)
        else:
            relaxed.add(w)
            assert pure_cycle(inc, es, w)
    for v in range(d):
        if v in constrained - relaxed:
            assert sum((v, e) in p for e in inc[v]) == 2
        else:
            assert all((v, e) not in p for e in inc[v])
            for e in inc[v]:
                end, _ = trail(es, p, v, e)
                assert end[0] != v
    return relaxed


def switching(ms, d, j, u):
    es, inc = graph(ms, d)
    assert pure_cycle(inc, es, j)
    m = ms[u]
    edge = next(e for e in m if j in e)
    k = next(x for x in edge if x != j)
    used = {x for e in m for x in e}
    for z in set(range(d)) - used:
        changed = tuple(sorted(tuple(sorted(e)) for e in m if e != edge) + [tuple(sorted((j, z)))])
        changed = tuple(sorted(changed))
        new = ms[:u] + (changed,) + ms[u+1:]
        es1, inc1 = graph(new, d)
        assert not pure_cycle(inc1, es1, j)
        back = tuple(e for e in changed if j not in e)
        es2, inc2 = graph(new[:u] + (back,) + new[u+1:], d)
        prev, cur = None, j
        while True:
            options = [e for e in inc2[cur] if e != prev]
            if not options:
                break
            assert len(options) == 1
            prev = options[0]
            a, b = es2[prev]
            cur = b if cur == a else a
        assert cur == k
        yield new


def main():
    d = 4
    allm = tuple(matchings(list(range(d))))
    trail_cases = 0
    maps = {}
    for ms in product(allm, repeat=3):
        es, inc = graph(ms, d)
        deg2 = [v for v in range(d) if len(inc[v]) == 2]
        deg3 = {v for v in range(d) if len(inc[v]) == 3}
        for k in range(len(deg2)+1):
            for sub in combinations(deg2, k):
                pairing(ms, d, deg3 | set(sub))
                trail_cases += 1
        for j in range(d):
            if not pure_cycle(inc, es, j):
                continue
            for u, m in enumerate(ms):
                if not any(j in e for e in m):
                    continue
                for image in switching(ms, d, j, u):
                    key = j, u, image
                    assert key not in maps or maps[key] == ms
                    maps[key] = ms
    arithmetic = 0
    for d in range(4, 61):
        for a in range(1, d):
            for b in range(a, d):
                for c in range(b, d-a-b):
                    A, B, x = Fraction(a,b), Fraction(b,c), Fraction(a,c)
                    assert (1-A)*(1-B) + (1+A+B-3*x)/ (d-2*a+1) <= 1
                    arithmetic += 1
    print(f'PASS: {trail_cases} trail configurations; {len(maps)} switching images; {arithmetic} rational cases')


if __name__ == '__main__':
    main()
