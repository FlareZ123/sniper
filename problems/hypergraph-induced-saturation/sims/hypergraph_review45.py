"""Independent exact category-map checker of A70's small arity-3 gadgets.
No external dependencies. A root label has capacity one; nonroot and old
labels have unlimited capacity. The old-only triples are deliberately
unconstrained for crossing tests, so a failed map search excludes every
possible old structure, not merely a sampled host.
"""
from itertools import combinations, product, permutations
from collections import Counter


def triples(n):
    return list(combinations(range(n), 3))


def H5(a, b):
    edges = {(2, 3, 4)}
    for i, mask in enumerate((a, b)):
        for bit, (j, k) in enumerate(((2, 3), (2, 4), (3, 4))):
            if mask >> bit & 1:
                edges.add((i, j, k))
    return edges


def H6(mask):
    edges = set()
    free = []
    for t in triples(6):
        s = set(t)
        z = {0, 1} <= s or {0, 2} <= s
        f = {3, 4} <= s or {3, 5} <= s
        assert not (z and f)
        if f:
            edges.add(t)
        elif not z:
            free.append(t)
    assert len(free) == 6
    edges |= {t for i, t in enumerate(free) if mask >> i & 1}
    return edges


def gadget(edges, roots, repeat):
    roots = tuple(sorted(roots))
    newedges = edges ^ {roots}
    def color(t):
        if len(set(t)) < 3:
            return repeat(t)
        return tuple(sorted(t)) in newedges
    return color


def maps(n, m, edges, roots, color, crossing=False):
    """Exhaustive prefix tree, pruning only impossible pairs or triples."""
    old = m
    rootset = set(roots)
    f = []
    nodes = leaves = 0
    def dfs():
        nonlocal nodes, leaves
        nodes += 1
        i = len(f)
        if i == n:
            if not crossing or (old in f and any(x != old and x not in rootset for x in f)):
                leaves += 1
                raise AssertionError(('forbidden map', n, edges, roots, f.copy(), crossing))
            return
        for x in range(m + int(crossing)):
            if x in rootset and x in f:
                continue
            ok = True
            for j, k in combinations(range(i), 2):
                t = (f[j], f[k], x)
                if old in t:
                    if not any(y != old and y not in rootset for y in t):
                        # Triple entirely in old structure; unconstrained.
                        continue
                    c = False  # crossing exclusive parts: background 0
                else:
                    c = color(t)
                if c != ((j, k, i) in edges):
                    ok = False
                    break
            if ok:
                f.append(x)
                dfs()
                f.pop()
    dfs()
    assert leaves == 0
    return nodes


def extreme_supports(n, edges):
    z, f = set(), set()
    for a, b in combinations(range(n), 2):
        cs = [tuple(sorted((a, b, x))) in edges for x in range(n) if x not in (a, b)]
        if not any(cs):
            z.update((a, b))
        if all(cs):
            f.update((a, b))
    return z, f


def star_repeat(t):
    c = Counter(t)
    return any(c[x] == 2 for x in (3, 4)) and any(c[x] == 1 for x in (0, 1))


def check():
    zero = lambda t: False
    one = lambda t: True
    guard = {(0, 1, 2), (0, 1, 3), (0, 2, 3)}
    small = [
        (7, 7, (2, 3, 4), zero, False),
        (7, 7, (0, 1, 2), lambda t: not star_repeat(t), False),
        (3, 5, (2, 3, 4), zero, False),
        (3, 5, (0, 1, 4), zero, False),
        (3, 3, (2, 3, 4), zero, False),
        (3, 3, (0, 3, 4), one, False),
        (3, 7, (0, 2, 3), zero, True),
        (3, 7, (0, 3, 4), zero, True),
    ]
    gadget_nodes = crossing_nodes = 0
    for a, b, roots, rep, uses_guard in small:
        e = H5(a, b)
        z, f = extreme_supports(5, e)
        assert z == {0, 1} and f
        if uses_guard:
            target = guard
            n = 4
            assert any(sum(tuple(sorted(t)) in e for t in combinations(u, 3)) == 3
                       for u in combinations(range(5), 4))
        else:
            target = e
            n = 5
        g = gadget(e, roots, rep)
        gadget_nodes += maps(n, 5, target, roots, g)
        crossing_nodes += maps(n, 5, target, roots, g, crossing=True)
    print('5-vertex: all 8 gadget and crossing branches PASS; nodes', gadget_nodes, crossing_nodes)
    six_g = six_c = 0
    for mask in range(64):
        e = H6(mask)
        z, f = extreme_supports(6, e)
        assert z == {0, 1, 2} and f == {3, 4, 5}
        for roots, rep in (((3, 4, 5), zero), ((0, 1, 2), one)):
            g = gadget(e, roots, rep)
            six_g += maps(6, 6, e, roots, g)
            six_c += maps(6, 6, e, roots, g, crossing=True)
    print('6-vertex: all 128 gadget and crossing branches PASS; nodes', six_g, six_c)
    # Verify the canonical row forms account for all labelled n=5 instances.
    forms = ((7, 7), (3, 5), (3, 3), (3, 7))
    canonical = [H5(a, b) for a, b in forms]
    perm = [(p0, p1, *p) for p0, p1 in ((0, 1), (1, 0))
            for p in permutations((2, 3, 4))]
    count = 0
    for a, b in product((3, 5, 6, 7), repeat=2):
        if not a & b:
            continue
        e = H5(a, b)
        assert any({tuple(sorted(p[i] for i in t)) for t in e} in canonical for p in perm)
        count += 1
    print('5-vertex: all', count, 'labelled row pairs reduce to the four stated forms')
    # Independent exhaustive enumeration of pair-star exceptional rules at
    # several small orders; the unbounded proof remains the counting argument.
    for m in range(3, 8):
        n = m + 2
        e = {(0, 1, i) for i in range(2, n)}
        def rep(t):
            c = Counter(t)
            return any(c[x] == 2 for x in range(3, n)) and any(c[x] == 1 for x in (0, 1))
        nodes = maps(n, n, e, (0, 1, 2), gadget(e, (0, 1, 2), rep))
        print('pair-star', m, 'leaves:', nodes, 'nodes PASS')


if __name__ == '__main__':
    check()
