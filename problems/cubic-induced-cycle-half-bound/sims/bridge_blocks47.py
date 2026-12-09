"""Literal finite replay of the mixed triangle-square bridge-block lemma.

Python 3, NetworkX. All masks in each generated block are examined; the
sampling of larger block graphs is only a diagnostic, not a proof.
"""
from itertools import product
import random
import networkx as nx


def tile_partition(lengths):
    out, start = [], 0
    for k in lengths:
        out.append(tuple(range(start, start + k)))
        start += k
    return out


def context(lengths, matching):
    tiles = tile_partition(lengths)
    n = sum(lengths)
    owner = {v: i for i, t in enumerate(tiles) for v in t}
    C = nx.Graph()
    C.add_nodes_from(range(n))
    for t in tiles:
        C.add_edges_from(zip(t, t[1:] + t[:1]))
    K = nx.MultiGraph()
    K.add_nodes_from(range(len(tiles)))
    mate = {}
    for i, (u, v) in enumerate(matching):
        assert u != v and u not in mate and v not in mate
        if C.has_edge(u, v):
            return None
        mate[u] = mate[v] = i
        K.add_edge(owner[u], owner[v], key=i)
    if not nx.is_connected(K) or list(nx.bridges(K)):
        return None
    B = C.copy()
    B.add_edges_from(matching)
    boundary = set(range(n)) - mate.keys()
    return tiles, owner, C, B, mate, boundary, K


def check(lengths, matching, return_witnesses=False):
    ctx = context(lengths, matching)
    if ctx is None:
        return None
    tiles, owner, C, B, mate, boundary, K = ctx
    m = len(matching)
    r = [K.degree(i) for i in range(len(tiles))]
    feasible = []
    for mask in range(1 << m):
        A = {v for j, edge in enumerate(matching) if (mask >> j) & 1 for v in edge}
        d = [len(A.intersection(t)) for t in tiles]
        if all(x in (0, 2) and (r[i] != 4 or x == 2) for i, x in enumerate(d)):
            feasible.append(A)
    assert feasible
    best = max(map(len, feasible))
    assert best >= m
    opt = [A for A in feasible if len(A) == best]

    def bad_squares(A):
        return [i for i, t in enumerate(tiles)
                if len(t) == 4 and len(A.intersection(t)) == 2
                and not C.has_edge(*sorted(A.intersection(t)))]

    def lift(A, forbid=None, force=None):
        bad = bad_squares(A)
        cand = {i: [p for p in tiles[i] if p not in A and p != forbid] for i in bad}
        resource = lambda p: (0, mate[p]) if p in mate else (1, p)
        assigned = {}
        fixed = None
        if force is not None:
            i, p = force
            assert i in bad and p in cand[i]
            fixed = resource(p)
            assigned[fixed] = (i, p)
            del cand[i]
        def augment(i, seen):
            for p in cand[i]:
                e = resource(p)
                if e == fixed or e in seen:
                    continue
                seen.add(e)
                if e not in assigned or augment(assigned[e][0], seen):
                    assigned[e] = (i, p)
                    return True
            return False
        for i in cand:
            assert augment(i, set())
        S = A | {p for _, p in assigned.values()}
        assert forbid not in S and (force is None or force[1] in S)
        assert all(len(set(B[v]).intersection(S)) == 2 for v in S)
        return S

    root = lift(opt[0])
    assert len(root.intersection(mate)) >= m
    answer = {}
    for p in sorted(boundary):
        i = owner[p]
        t = tiles[i]
        S0 = lift(opt[0], forbid=p)
        assert p not in S0 and len(S0.intersection(mate)) >= m
        if best > m:
            S1 = root
        elif len(t) == 4 and any(len(set(t).intersection(A)) == 2 and
                                  not C.has_edge(*sorted(set(t).intersection(A))) for A in opt):
            A = next(A for A in opt if len(set(t).intersection(A)) == 2 and
                     not C.has_edge(*sorted(set(t).intersection(A))))
            S1 = lift(A, force=(i, p))
        else:
            A = next(A for A in opt if not A.intersection(t))
            pair = next(((j, u) for j in bad_squares(A) for u in tiles[j]
                         if u not in A and u in mate), None)
            if pair is not None:
                S1 = lift(A, force=pair)
            else:
                S1 = lift(A) | set(t)
        assert all(len(set(B[v]).intersection(S1)) == 2 for v in S1)
        assert len(S1.intersection(mate)) + (p in S1) >= m + 1
        answer[p] = (S0, S1)
    if return_witnesses:
        return root, answer, B
    return len(feasible), len(boundary), int(best == m), int(any(u in t and v in t for u, v in matching for t in tiles))


def partial_matchings(vertices):
    if not vertices:
        yield ()
        return
    u, *rest = vertices
    yield from partial_matchings(rest)
    for j, v in enumerate(rest):
        for tail in partial_matchings(rest[:j] + rest[j+1:]):
            yield ((u, v),) + tail


def random_block(rng, d=None):
    for _ in range(20000):
        lengths = [rng.choice((3, 4)) for _ in range(rng.randint(1, 6))]
        n = sum(lengths)
        b = rng.randrange(n + 1) if d is None else d
        if b > n or (n-b) % 2:
            continue
        ports = list(range(n)); rng.shuffle(ports)
        matching = list(zip(ports[b::2], ports[b+1::2]))
        if context(lengths, matching) is not None:
            return lengths, matching
    raise AssertionError('sampling failed')


def tree_replay(rng):
    k = rng.randint(2, 12)
    T = nx.random_labeled_tree(k, seed=rng.randrange(1 << 30))
    blocks = [random_block(rng, T.degree(i)) for i in range(k)]
    G = nx.Graph(); data = []; offset = 0
    for i, (lengths, matching) in enumerate(blocks):
        root, ans, B = check(lengths, matching, True)
        ports = list(ans); rng.shuffle(ports)
        port_at = dict(zip(T[i], ports))
        G.add_nodes_from(offset + v for v in B)
        G.add_edges_from((offset+u, offset+v) for u, v in B.edges())
        data.append((offset, root, ans, port_at)); offset += len(B)
    for u, v in T.edges():
        a, b = data[u], data[v]
        G.add_edge(a[0]+a[3][v], b[0]+b[3][u])
    assert all(G.degree(v) == 3 for v in G)
    S = set()
    def visit(i, parent, exclude):
        off, root, ans, port_at = data[i]
        local = root if parent is None else ans[port_at[parent]][0 if exclude else 1]
        S.update(off+v for v in local)
        for j in T[i]:
            if j != parent:
                visit(j, i, port_at[j] in local)
    visit(0, None, False)
    assert all(len(set(G[v]).intersection(S)) == 2 for v in S)
    assert 2*len(S) >= len(G)
    return len(G), len(S)


def main():
    rng = random.Random(471208)
    counts = [0]*5
    def collect(result):
        if result is not None:
            counts[0] += 1
            for i, x in enumerate(result, 1): counts[i] += x
    for k in (1, 2):
        for lengths in product((3, 4), repeat=k):
            for matching in partial_matchings(list(range(sum(lengths)))):
                collect(check(lengths, matching))
    exhaustive = counts[:]
    for _ in range(2500):
        collect(check(*random_block(rng)))
    trees = [tree_replay(rng) for _ in range(300)]
    print('exhaustive blocks, factors, boundary checks, tight blocks, loop blocks:', exhaustive)
    print('total blocks, factors, boundary checks, tight blocks, loop blocks:', counts)
    print('bridge trees:',len(trees),'total vertices:',sum(x for x,y in trees),'maximum order:',max(x for x,y in trees))


if __name__ == '__main__':
    main()
