#!/usr/bin/env python3
"""Independent exact local transfer and finite-prefix certificates (Python stdlib)."""
from collections import Counter, deque
from itertools import combinations, product

P = ((0, 1), (0, 2), (1, 2))
I = (0, 1, 3)
O = (2, 4, 5)


def maps(inward, shift):
    outward = tuple(i for i in range(6) if i not in inward)
    opts = []
    for i in inward:
        a, b = (i - 1) % 6, (i + 1) % 6
        opts.append(((a, b), (b, a)))
    ans = set()
    for choice in product(*opts):
        adj = {}
        for i in range(3):
            for k, pair in enumerate(p for p in P if i in p):
                adj[i, pair] = choice[i][k]
        images = []
        for pair in P:
            a, b = pair
            u, v = adj[a, pair], adj[b, pair]
            if u == inward[b] and v == inward[a]:
                images.append(None)
            elif u in outward and v in outward and u != v:
                images.append(tuple(sorted(((outward.index(u) + shift) % 3,
                                            (outward.index(v) + shift) % 3))))
            else:
                break
        else:
            nonempty = [x for x in images if x is not None]
            assert len(nonempty) == len(set(nonempty))
            ans.add(tuple(images))
    return ans


def extends(inward, shift):
    choices = maps(inward, shift)
    start = frozenset(P)
    seen, todo = {start}, deque([start])
    while todo:
        state = todo.popleft()
        if not state:
            return True
        for table in choices:
            nxt = frozenset(table[P.index(p)] for p in state
                            if table[P.index(p)] is not None)
            if nxt not in seen:
                seen.add(nxt)
                todo.append(nxt)
    return False


def cut_passes(inward, shift):
    outward = tuple(i for i in range(6) if i not in inward)
    return not all(inward[(j + shift) % 3] % 2 != outward[j] % 2
                   for j in range(3))


def edge(u, v):
    return tuple(sorted((u, v)))


def ring_edges(n):
    size = 3 if n == 0 else 6
    return {edge((n, i), (n, (i + 1) % size)) for i in range(size)}


def matching_edges(n):
    old = range(3) if n == 0 else O
    return {edge((n, u), (n + 1, v)) for u, v in zip(old, I)}


def prefix_cover(N):
    paths = {p: [(0, p[0]), (0, p[1])] for p in P}
    closed = []
    for n in range(1, N + 5):
        if n <= N + 1:
            table = {(0, 1): None, (0, 2): (2, 0), (1, 2): (0, 1)}
        elif n == N + 2:
            table = {(0, 1): None, (0, 2): (2, 1)}
        elif n == N + 3:
            table = {(1, 2): (0, 1)}
        else:
            table = {(0, 1): None}
        nxt = {}
        for p, path in paths.items():
            path = [(n, I[p[0]])] + path + [(n, I[p[1]])]
            q = table[p]
            if q is None:
                closed.append(path)
            else:
                path = [(n, O[q[0]])] + path + [(n, O[q[1]])]
                if q[0] > q[1]:
                    q, path = q[::-1], path[::-1]
                assert q not in nxt
                nxt[q] = path
        if n <= N:
            assert (1, 2) not in nxt
            nxt[(1, 2)] = [(n, O[1]), (n, O[2])]
        paths = nxt
    assert not paths
    factor = set().union(*(ring_edges(n) for n in range(N + 5)))
    matching = set().union(*(matching_edges(n) for n in range(N + 4)))
    count = Counter()
    cap_edge = edge((0, 0), (0, 2))
    cap_cycles = []
    for cycle in closed:
        assert len(cycle) >= 4 and len(set(cycle)) == len(cycle)
        edges = [edge(u, v) for u, v in zip(cycle, cycle[1:] + cycle[:1])]
        assert all(e in factor or e in matching for e in edges)
        assert all((edges[i] in factor) != (edges[(i + 1) % len(edges)] in factor)
                   for i in range(len(edges)))
        count.update(edges)
        if cap_edge in edges:
            cap_cycles.append(len(cycle))
        else:
            assert len(cycle) <= 8
    assert all(c <= (1 if e in factor else 2) for e, c in count.items())
    assert all(count[e] == 1 for n in range(N + 1) for e in ring_edges(n))
    assert all(count[e] == 2 for n in range(N + 1) for e in matching_edges(n))
    assert cap_cycles == [4 * N + 16]
    return len(closed)


# Full and repair-layer tables use ordered outward endpoints, not just images.
FULL = {(0, 1): None, (0, 2): (2, 0), (1, 2): (0, 1)}
REPAIR = (
    (FULL, False),
    ({(0, 1): None, (0, 2): (2, 1)}, False),
    ({(1, 2): (0, 1)}, False),
    ({(0, 1): None}, False),
    ({}, True),
    ({(1, 2): (0, 1)}, False),
    ({(0, 1): (2, 0)}, True),
    (FULL, True),
)


def local_step(active, table, birth):
    used, nxt = Counter(), set()
    for p in active:
        q = table[p]
        if q is None:
            used[tuple(sorted((I[p[0]], I[p[1]])))] += 1
        else:
            for i, j in zip(p, q):
                used[tuple(sorted((I[i], O[j])))] += 1
            out = tuple(sorted(q))
            assert out not in nxt
            nxt.add(out)
    if birth:
        used[(4, 5)] += 1
        assert (1, 2) not in nxt
        nxt.add((1, 2))
    ring = {tuple(sorted((i, (i+1) % 6))) for i in range(6)}
    assert all(e in ring and k == 1 for e, k in used.items())
    ports = [sum(i in p for p in nxt) for i in range(3)]
    assert max(ports) <= 2
    return nxt, [used[e] for e in sorted(ring)] + ports


def approximate_replay(L):
    total = [[0] * 9 for _ in range(3 * L)]
    for r in range(L):
        active = set(P)
        for n in range(1, 3 * L + 1):
            d = (n-r-1) % L if n > r else L
            table, birth = REPAIR[d] if d < 8 else (FULL, True)
            active, counts = local_step(active, table, birth)
            if d == 3:
                assert not active
            if d >= 7:
                assert active == set(P)
            for j, k in enumerate(counts):
                total[n-1][j] += k
    for counts in total:
        for k, w in zip(counts, [1]*6 + [2]*3):
            assert (L-8)*w <= k <= L*w


def main():
    census = Counter()
    for inward in combinations(range(6), 3):
        for shift in range(3):
            census[cut_passes(inward, shift), extends(inward, shift)] += 1
    assert census == {(False, False): 24, (True, False): 24, (True, True): 12}
    assert maps(I, 0) == {(None, (0, 2), (0, 1))}
    print('60 constant patterns:', dict(sorted(census.items())))
    Ns = list(range(129)) + [512, 1000]
    for N in Ns:
        prefix_cover(N)
    print(f'{len(Ns)} exact prefix covers PASS; N=1000 cap circuit length 4016')
    for L in (8, 9, 16, 31, 64):
        approximate_replay(L)
    print('5 periodic fractional approximation replays PASS')


if __name__ == '__main__':
    main()
