"""Exhaustive paired-port spanning-tree regression for cubic matching contractions."""
from itertools import combinations, product


def pairings(es):
    a, b, c, d = es
    return (((a, b), (c, d)), ((a, c), (b, d)), ((a, d), (b, c)))


def trees(V, E):
    out = []
    for ids in combinations(range(len(E)), len(V) - 1):
        p = {v: v for v in V}
        def root(x):
            while p[x] != x:
                p[x] = p[p[x]]
                x = p[x]
            return x
        ok = True
        for i in ids:
            u, v = E[i]
            a, b = root(u), root(v)
            if a == b:
                ok = False
                break
            p[a] = b
        if ok and len({root(v) for v in V}) == 1:
            out.append(ids)
    return out


def all_pairing_optima(V, E):
    inc = {v: [] for v in V}
    for i, (u, v) in enumerate(E):
        inc[u].append(i)
        inc[v].append(i)
    assert all(len(inc[v]) == 4 for v in V)
    choices = {v: pairings(inc[v]) for v in V}
    ts = trees(V, E)
    hist, witnesses = {}, []
    for ch in product(range(3), repeat=len(V)):
        ports = {v: [set(x) for x in choices[v][ch[v]]] for v in V}
        best = 2 * len(V)
        for t in ts:
            used = set(t)
            bad = sum(not (p & used) for v in V for p in ports[v])
            best = min(best, bad)
            if best == 2:
                break
        hist[best] = hist.get(best, 0) + 1
        if best >= 3:
            witnesses.append(ch)
    return ts, hist, witnesses


def split(V, E, ch):
    inc = {v: [] for v in V}
    for i, (u, v) in enumerate(E):
        inc[u].append(i)
        inc[v].append(i)
    ports = {v: pairings(inc[v])[ch[v]] for v in V}
    G = {x: set() for x in range(2 * len(V))}
    for v in V:
        G[2*v].add(2*v+1)
        G[2*v+1].add(2*v)
    for i, (u, v) in enumerate(E):
        x, y = 2*u + (i in ports[u][1]), 2*v + (i in ports[v][1])
        G[x].add(y)
        G[y].add(x)
    assert all(len(G[v]) == 3 for v in G)
    return G


def connected(G, removed=()):
    left = set(G) - set(removed)
    if not left:
        return True
    seen, todo = {min(left)}, [min(left)]
    while todo:
        u = todo.pop()
        for v in G[u] & left:
            if v not in seen:
                seen.add(v)
                todo.append(v)
    return seen == left


def three_connected(G):
    V = tuple(G)
    return (connected(G) and
            all(connected(G, xs) for k in (1, 2) for xs in combinations(V, k)))


def hamilton_path(G):
    n = len(G)
    def go(v, seen, path):
        if len(path) == n:
            return path
        for w in sorted(G[v] - seen):
            ans = go(w, seen | {w}, path + [w])
            if ans is not None:
                return ans
        return None
    for v in sorted(G):
        ans = go(v, {v}, [v])
        if ans is not None:
            return ans
    return None


def check_4regular_3edge_connected(V, E):
    assert all(sum(v in e for e in E) == 4 for v in V)
    for mask in range(1, (1 << len(V)) - 1):
        X = {v for i, v in enumerate(V) if mask >> i & 1}
        assert sum((u in X) != (v in X) for u, v in E) >= 3


V5 = tuple(range(5))
E5 = tuple(combinations(V5, 2))
check_4regular_3edge_connected(V5, E5)
T5, H5, W5 = all_pairing_optima(V5, E5)
assert len(T5) == 125 and H5 == {2: 243} and not W5

V6 = tuple(range(6))
E6 = tuple(e for e in combinations(V6, 2) if e not in {(0,1), (2,3), (4,5)})
check_4regular_3edge_connected(V6, E6)
T6, H6, W6 = all_pairing_optima(V6, E6)
assert len(T6) == 384 and H6 == {2: 727, 3: 2} and len(W6) == 2

M = {(2*i, 2*i+1) for i in V6}
example = None
for ch in W6:
    G = split(V6, E6, ch)
    assert len(G) == 12 and sum(map(len, G.values())) // 2 == 18
    assert three_connected(G)
    path = hamilton_path(G)
    assert path is not None and len(path) == 12
    alt = {tuple(sorted((path[i], path[i+1])) for i in range(0, 12, 2))}
    # Alternating path edges form a different perfect matching.
    alt = {tuple(sorted((path[i], path[i+1]))) for i in range(0, 12, 2)}
    edges = {tuple(sorted((u,v))) for u, ns in G.items() for v in ns}
    assert len(alt) == 6 and alt <= edges and alt != M
    if example is None:
        example = path

print("K5: 125 spanning trees; all 243 pairings have optimum 2")
print(f"K6-minus-matching: 384 spanning trees; pairing histogram {H6}")
print(f"Both exceptional pairings lift to 3-connected cubic graphs; path {example}")


# A tempting path-cover strengthening is false: a traceable 2-connected
# subcubic graph with three degree-two vertices need not have a Hamilton
# path whose two endpoints are both degree two.
V9 = tuple(range(9))
E9 = {(i, (i + 1) % 9) for i in V9} | {(0, 4), (1, 6), (3, 7)}
G9 = {v: set() for v in V9}
for u, v in E9:
    G9[u].add(v)
    G9[v].add(u)
B9 = {v for v in V9 if len(G9[v]) == 2}
assert B9 == {2, 5, 8}
assert all(len(G9[v]) in (2, 3) for v in V9)
assert connected(G9)
assert all(connected(G9, (v,)) for v in V9)
assert all(i + 1 in G9[i] for i in range(8))


def terminal_hamilton_path(G, terminals):
    n = len(G)
    def extend(v, start, seen, path):
        if len(path) == n:
            return path if v in terminals and v != start else None
        for w in sorted(G[v] - seen):
            answer = extend(w, start, seen | {w}, path + [w])
            if answer is not None:
                return answer
        return None
    for start in sorted(terminals):
        answer = extend(start, start, {start}, [start])
        if answer is not None:
            return answer
    return None


assert terminal_hamilton_path(G9, B9) is None
print("Path-cover caution: the 9-vertex 2-connected example has 3 degree-2 vertices but no Hamilton path between two of them")


def two_factor_cycle_count(G, M):
    F = {v: set(ns) for v, ns in G.items()}
    for u, v in M:
        F[u].remove(v)
        F[v].remove(u)
    assert all(len(F[v]) == 2 for v in F)
    unseen, count = set(F), 0
    while unseen:
        count += 1
        stack = [unseen.pop()]
        while stack:
            u = stack.pop()
            for v in F[u] & unseen:
                unseen.remove(v)
                stack.append(v)
    return count


G = split(V6, E6, W6[0])
path = hamilton_path(G)
alternate_matching = {
    tuple(sorted((path[i], path[i + 1])))
    for i in range(0, 12, 2)
}
print("2-factor cycle counts: fixed matching",
      two_factor_cycle_count(G, M),
      "alternate matching", two_factor_cycle_count(G, alternate_matching))
