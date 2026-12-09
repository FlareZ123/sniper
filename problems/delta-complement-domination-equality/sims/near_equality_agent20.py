"""Independent exact atlas diagnostic; no computation is used by the theorem."""
from collections import Counter, defaultdict
import networkx as nx


def masks(graph):
    return [sum(1 << int(u) for u in graph[v]) for v in range(len(graph))]


def both_invariants(adj):
    n = len(adj)
    full = (1 << n) - 1
    union = [0] * (1 << n)
    roman = n
    total = n if all(adj) else None
    for s in range(1, 1 << n):
        low = s & -s
        union[s] = union[s-low] | adj[low.bit_length()-1]
        roman = min(roman, 2*s.bit_count()+n-(s | union[s]).bit_count())
        if total is not None and union[s] == full:
            total = min(total, s.bit_count())
    return roman, total


def delta(adj):
    classes = defaultdict(list)
    for i, a in enumerate(adj):
        classes[a.bit_count()].append(i)
    out = adj.copy()
    for c in classes.values():
        mask = sum(1 << u for u in c)
        for u in c:
            out[u] ^= mask ^ (1 << u)
    return out, classes


def main():
    nr = nt = 0
    re, te, tn, crossmin = Counter(), Counter(), Counter(), {}
    for graph in nx.graph_atlas_g():
        n = len(graph)
        if n < 3:
            continue
        a = masks(graph)
        b, classes = delta(a)
        k = len(classes)
        s1 = sum(len(c) == 1 for c in classes.values())
        s2 = sum(len(c) == 2 for c in classes.values())
        ra, ta = both_invariants(a)
        rb, tb = both_invariants(b)
        cross = any(a[u] & (1 << v) and a[u].bit_count() != a[v].bit_count()
                    for u in range(n) for v in range(u))
        r = n + 3*k - 2*s1 - s2 - ra - rb
        rom_ok = not cross and all(
            (d == 0 and len(c) <= 2) or
            (d == 1 and len(c) % 2 == 0) or
            (d == 2 and len(c) in (4, 5)) or
            (d >= 4 and d == len(c)-2 and len(c) % 2 == 0)
            for d, c in classes.items())
        assert (r == 0) == rom_ok, (a, r)
        nr += 1
        if r == 0:
            re[n] += 1
        if ta is None or tb is None:
            continue
        nt += 1
        t = n + 2*k - s1 - ta - tb
        # Any cross-degree edge implies deficit >= 2. Otherwise actual classes
        # are regular and have internal min-degree >=1 on both sides.
        if cross:
            assert t >= 2, (a, t)
            crossmin[n] = min(t, crossmin.get(n, t))
        else:
            local = sum(0 if d == 1 or d == len(c)-2 else
                        1 if d == 2 and len(c) == 5 else 2
                        for d, c in classes.items())
            assert (t == 0) == (local == 0), (a, t)
            assert (t == 1) == (local == 1), (a, t)
        if t == 0:
            te[n] += 1
        if t == 1:
            tn[n] += 1
    print('Roman atlas cases', nr, 'equality by n', dict(re))
    print('Total atlas cases', nt, 'equality by n', dict(te))
    print('Deficit one by n', dict(tn), 'cross-edge min slack by n', crossmin)
    assert (nr, nt) == (1249, 960)
    assert dict(re) == {3:1, 4:3, 5:3, 6:6, 7:5}
    assert dict(te) == {4:2, 6:2} and dict(tn) == {5:1}


if __name__ == '__main__':
    main()
