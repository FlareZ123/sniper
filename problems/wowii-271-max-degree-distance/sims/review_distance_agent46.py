"""Independent Agent46 diagnostic for WOWII271 endpoint witnesses."""
from collections import deque
from itertools import combinations


def witness(s):
    if s == 2:
        adj = [{1, 3}, {0, 2}, {1, 3}, {0, 2}]
        return adj, {0, 1}, (0, 2), None
    c = s // 2
    sizes = [2 + (s % 2)] + [2] * (c - 1)
    selected, pos = set(), 1
    for i, size in enumerate(sizes):
        selected.update(range(pos, pos + size))
        pos += size
        if i + 1 < c:
            pos += 2
    npath = pos + 1
    adj = [set() for _ in range(npath + 6)]
    coord = list(range(npath))
    def edge(a, b):
        assert a != b
        adj[a].add(b)
        adj[b].add(a)
    for a in range(npath - 1):
        edge(a, a + 1)
    for end, near, second in [(0, 1, 2), (npath - 1, npath - 2, npath - 3)]:
        assert near in selected and second in selected
        for i in range(3):
            new = len(coord)
            coord.append(near)
            edge(new, end)
            edge(new, near if i < 2 else second)
    return adj, selected, (0, npath - 1), coord


def distance(adj, u, v):
    dist = {u: 0}
    todo = deque([u])
    while todo:
        a = todo.popleft()
        for b in adj[a]:
            if b not in dist:
                dist[b] = dist[a] + 1
                todo.append(b)
    assert len(dist) == len(adj)
    return dist[v]


def main():
    graphs = smaller_sets = 0
    for s in range(2, 201):
        adj, D, (u, v), coord = witness(s)
        assert len(D) == s
        assert all(N & D for N in adj)
        delta = max(map(len, adj))
        assert len(adj[u]) == len(adj[v]) == delta
        expected = 2 if s == 2 else s + 2 * (s // 2) - 1
        assert distance(adj, u, v) == expected
        if coord is not None:
            assert delta == 4
            assert all(abs(coord[a] - coord[b]) <= 1
                       for a, N in enumerate(adj) for b in N)
        if s <= 6:
            masks = [sum(1 << x for x in N) for N in adj]
            for size in range(1, s):
                for subset in combinations(range(len(adj)), size):
                    bitset = sum(1 << x for x in subset)
                    assert not all(N & bitset for N in masks)
                    smaller_sets += 1
        graphs += 1
    print({"equality_witnesses_s2_through_s200": graphs,
           "smaller_TDS_candidates_exhausted_s2_through_s6": smaller_sets,
           "result": "PASS"})


if __name__ == "__main__":
    main()
