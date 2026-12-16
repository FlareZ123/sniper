"""Exact diagnostics for the virtual-conflict and weighted-separator theorems.
Requires Python 3 and NetworkX (tested 3.6.1). No random evidence is a proof.
"""
from collections import deque
from fractions import Fraction
from itertools import combinations, product
import random
import networkx as nx
from networkx.algorithms.planar_drawing import triangulate_embedding

COLORS = (0, 1, 2)

def pair(a, b):
    return (min(a, b), max(a, b))

def crossing(e, f):
    a, b = e
    c, d = f
    return a < c < b < d or c < a < d < b

def ordered_property(E):
    E = set(E)
    return all(not crossing(e, f) or any(pair(a, b) in E for a in e for b in f)
               for e, f in combinations(E, 2))

def adjacency(V, E):
    N = {v: set() for v in V}
    for a, b in E:
        N[a].add(b)
        N[b].add(a)
    return N

def virtual(E, input_lists):
    """None: impossible. Otherwise (full vertices, forbidden pair masks).
    Rebuild the original binary implication graph after every domain reduction.
    """
    D = {u: set(p) for u, p in input_lists.items()}
    N = adjacency(D, E)
    while True:
        if any(not p for p in D.values()):
            return None
        while True:
            u = next((v for v in D if len(D[v]) == 1), None)
            if u is None:
                break
            c = next(iter(D.pop(u)))
            for v in N[u] & D.keys():
                D[v].discard(c)
                if not D[v]:
                    return None
        B = [v for v in D if len(D[v]) == 2]
        F = sorted(v for v in D if len(D[v]) == 3)
        lit = {(u, c): 2*i+j for i, u in enumerate(B)
               for j, c in enumerate(sorted(D[u]))}
        reach = [1 << i for i in range(2*len(B))]
        for u, v in E:
            if u not in B or v not in B:
                continue
            for c in D[u] & D[v]:
                p, q = lit[u, c], lit[v, c]
                reach[p] |= 1 << (q ^ 1)
                reach[q] |= 1 << (p ^ 1)
        for k in range(len(reach)):
            for i in range(len(reach)):
                if reach[i] >> k & 1:
                    reach[i] |= reach[k]
        if any(reach[i] >> (i ^ 1) & 1 and reach[i ^ 1] >> i & 1
               for i in range(len(reach))):
            return None
        pins = {(u, c): [lit[v, c] ^ 1 for v in N[u] & set(B) if c in D[v]]
                for u in F for c in COLORS}
        def conflict(P, Q):
            return any(reach[p] >> (q ^ 1) & 1 for p in P for q in Q)
        bad = [(u, c) for u in F for c in COLORS
               if conflict(pins[u, c], pins[u, c])]
        if bad:
            for u, c in bad:
                D[u].discard(c)
            continue
        masks = {}
        for u, v in combinations(F, 2):
            forbidden = {(c, d) for c, d in product(COLORS, repeat=2)
                         if (v in N[u] and c == d) or conflict(pins[u, c], pins[v, d])}
            if forbidden:
                masks[u, v] = forbidden
        return F, masks

def brute_solutions(E, D):
    N = adjacency(D, E)
    order = sorted(D, key=lambda u: (len(D[u]), -len(N[u]), u))
    A = {}
    def go(i):
        if i == len(order):
            yield A.copy()
            return
        u = order[i]
        for c in D[u]:
            if all(A.get(v) != c for v in N[u]):
                A[u] = c
                yield from go(i+1)
                del A[u]
    yield from go(0)

def check_virtual(E, D):
    R = virtual(E, D)
    if R is None:
        assert next(brute_solutions(E, D), None) is None
        return False
    F, masks = R
    assert ordered_property(masks), (E, D, masks)
    actual = {tuple(A[u] for u in F) for A in brute_solutions(E, D)}
    pos = {u: i for i, u in enumerate(F)}
    projected = {a for a in product(COLORS, repeat=len(F))
                 if all((a[pos[u]], a[pos[v]]) not in mask for (u, v), mask in masks.items())}
    assert actual == projected, (E, D, F, masks, actual, projected)
    return True

def rank_graph(n, rng):
    h = rng.sample(range(n), n)
    r = [rng.randrange(i, n) for i in range(n)]
    return {(i, j) for i, j in combinations(range(n), 2) if j <= r[i] and h[i] < h[j]}

def components(V, E):
    N = adjacency(V, E)
    left = set(V)
    while left:
        C = {left.pop()}
        stack = list(C)
        while stack:
            for v in N[stack.pop()] & left:
                left.remove(v)
                C.add(v)
                stack.append(v)
        yield C

def weight_bound(V, E, W, S, total):
    V = set(V) - S
    E = {e for e in E if set(e) <= V}
    return all(4*sum(W[v] for v in C) <= 3*total for C in components(V, E))

def planar_separator(V, E, W, rng):
    """Construct the weighted 3/4 separator from parity loops, not a min-cut oracle."""
    total = sum(W[v] for v in V)
    if not total:
        return set()
    heavy = {v for v in V if 24*W[v] > total}
    V0 = set(V) - heavy
    E0 = sorted(e for e in E if set(e) <= V0)
    W0 = sum(W[v] for v in V0)
    if 4*W0 <= 3*total:
        return heavy
    N = adjacency(V0, E0)
    # Strictly convex parabola anchors, exact rational crossings. Reject accidental
    # triple concurrence. Only the diagnostic coordinate choice is randomized.
    while True:
        X = dict(zip(sorted(V0), sorted(rng.sample(range(1, 10**8), len(V0)))))
        crossings = {e: [] for e in E0}
        seen = set()
        nxt = max(V0)+1
        ok = True
        for e, f in combinations(E0, 2):
            if not crossing(e, f):
                continue
            a, b = (X[v] for v in e)
            c, d = (X[v] for v in f)
            x = Fraction(a*b-c*d, a+b-c-d)
            p = (x, (a+b)*x-a*b)
            if p in seen:
                ok = False
                break
            seen.add(p)
            crossings[e].append((x, nxt))
            crossings[f].append((x, nxt))
            nxt += 1
        if ok:
            break
    root = nxt
    P = nx.Graph()
    P.add_nodes_from(V0 | {root})
    owner = {}
    routes = {root: set()}
    for u in V0:
        e = pair(root, u)
        P.add_edge(*e)
        routes[u] = {e}
    for e in E0:
        a, b = e
        chain = [a] + [v for _, v in sorted(crossings[e])] + [b]
        prefix = set(routes[a])
        for u, v in zip(chain, chain[1:]):
            f = pair(u, v)
            P.add_edge(*f)
            owner[f] = e
            prefix.add(f)
            if v not in routes:
                routes[v] = set(prefix)
    planar, embedding = nx.check_planarity(P)
    assert planar
    embedding, _ = triangulate_embedding(embedding, fully_triangulate=True)
    faces = []
    faceof = {}
    marked = set()
    for a in embedding:
        for b in embedding.neighbors_cw_order(a):
            if (a, b) in marked:
                continue
            face = embedding.traverse_face(a, b, marked)
            assert len(face) == 3
            i = len(faces)
            faces.append(face)
            for x, y in zip(face, face[1:] + face[:1]):
                faceof[x, y] = i
    weights = [0]*len(faces)
    for v in V0:
        u = next(iter(embedding.neighbors_cw_order(v)))
        weights[faceof[v, u]] += W[v]
    assert max(weights)*6 < W0
    dual = [[] for _ in faces]
    E1 = {pair(a, b) for a, b in embedding.edges()}
    for e in E1:
        a, b = e
        i, j = faceof[a, b], faceof[b, a]
        dual[i].append((j, e))
        dual[j].append((i, e))
    for e in sorted(E1):
        a, b = e
        loop = routes[a] ^ routes[b] ^ {e}
        parity = {0: 0}
        Q = deque([0])
        while Q:
            i = Q.popleft()
            for j, f in dual[i]:
                p = parity[i] ^ (f in loop)
                if j in parity:
                    assert parity[j] == p
                else:
                    parity[j] = p
                    Q.append(j)
        w = sum(weights[i] for i in parity if parity[i])
        if 4*min(w, W0-w) < W0:
            continue
        used = routes[a] | routes[b] | {e}
        original = {owner[f] for f in used if f in owner}
        assert len(original) <= 3
        S = heavy | ({v for f in used for v in f} & V0)
        for x, y in original:
            S |= {x, y} | N[x] | N[y]
        assert len(S) <= 6*max(map(len, N.values())) + 31
        assert weight_bound(V, E, W, S, total)
        return S
    raise AssertionError('parity argument requires a balanced loop')

def decomposition(V, E, rng):
    """Construct a width-O(max degree) tree decomposition using weighted separators."""
    V = set(V)
    d = max(map(len, adjacency(V, E).values()), default=0)
    s = 6*d+32
    bags, links = [], []
    def recurse(U, B):
        assert U and not U & B and len(B) <= 4*s
        V0 = U | B
        E0 = {e for e in E if set(e) <= V0}
        S = planar_separator(V0, E0, {v: int(v in B) for v in V0}, rng)
        if not S & U:
            S.add(min(U))
        assert len(S) <= s
        bag = B | S
        i = len(bags)
        bags.append(bag)
        V1 = V0-S
        for C in components(V1, {e for e in E0 if set(e) <= V1}):
            if C & U:
                j = recurse(C & U, (C & B) | S)
                links.append((i, j))
        return i
    if V:
        recurse(V, set())
    assert len(bags) <= len(V)
    assert all(len(B) <= 5*s for B in bags)
    assert all(any(set(e) <= B for B in bags) for e in E)
    T = adjacency(range(len(bags)), links)
    for v in V:
        sub = {i for i, B in enumerate(bags) if v in B}
        assert sub
        reached = {next(iter(sub))}
        todo = list(reached)
        while todo:
            for j in T[todo.pop()] & sub - reached:
                reached.add(j)
                todo.append(j)
        assert reached == sub
    return bags, links

def main():
    rng = random.Random(10720261214)
    count = 0
    # All four-vertex graphs excluding the ordered crossing matching;
    # all choices of 2-element or 3-element nonempty domains.
    edges = list(combinations(range(4), 2))
    domains = [(0, 1), (0, 2), (1, 2), COLORS]
    for mask in range(1 << len(edges)):
        E = {e for i, e in enumerate(edges) if mask >> i & 1}
        if ordered_property(E):
            for ds in product(domains, repeat=4):
                check_virtual(E, dict(enumerate(ds)))
                count += 1
    print('exhaustive virtual projections:', count, flush=True)
    for _ in range(3000):
        n = rng.randrange(5, 10)
        E = rank_graph(n, rng)
        D = {u: rng.choice(domains + [(0,), (1,), (2,)]) for u in range(n)}
        check_virtual(E, D)
    print('random grounded-L virtual projections: 3000', flush=True)
    for _ in range(1000):
        n = rng.randrange(5, 10)
        E = rank_graph(n, rng)
        # Force at least four full vertices, and allow virtual edges through the rest.
        full = set(rng.sample(range(n), 4))
        D = {u: COLORS if u in full else rng.choice(domains[:3]) for u in range(n)}
        check_virtual(E, D)
    print('full-rich virtual projections: 1000', flush=True)
    for i in range(20):
        n = rng.randrange(30, 40)
        E = rank_graph(n, rng) if i % 2 else {(j, j+1) for j in range(n-1)}
        W = {v: rng.randrange(0, 4) for v in range(n)}
        S = planar_separator(set(range(n)), E, W, rng)
        assert weight_bound(range(n), E, W, S, sum(W.values()))
    print('weighted parity separators: 20', flush=True)
    for i in range(8):
        n = rng.randrange(20, 35)
        E = rank_graph(n, rng)
        decomposition(range(n), E, rng)
    print('tree decompositions: 8', flush=True)

if __name__ == '__main__':
    main()
