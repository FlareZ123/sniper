"""Independent literal graph check of Agent43's six-hub construction.

No graph-library or author implementation is used.  Six disjoint paths for
every nonadjacent pair, together with the explicit six-hub cut, certify kappa.
"""
from collections import deque
from itertools import combinations
import json
import time


def graph(t):
    vertices = [(c, i, j) for c in range(2) for i in range(3) for j in range(t)]
    vertices += [(2, i, h) for i in range(3) for h in range(2)]
    index = {x: i for i, x in enumerate(vertices)}
    n = len(vertices)
    adj = [set() for _ in vertices]
    for x, y in combinations(range(n), 2):
        c, i, j = vertices[x]
        e, k, l = vertices[y]
        edge = ((c == e < 2 and i != k and j != l)
                or (c < 2 and e == 2 and i == k))
        if edge:
            adj[x].add(y)
            adj[y].add(x)
    generators = []
    def add(f):
        p = [index[f(v)] for v in vertices]
        assert len(set(p)) == n
        assert all({p[y] for y in adj[x]} == adj[p[x]] for x in range(n))
        generators.append(p)
    add(lambda v: (v[0], (v[1] + 1) % 3, v[2]))
    add(lambda v: (v[0], 1 - v[1] if v[1] < 2 else 2, v[2]))
    add(lambda v: (1 - v[0] if v[0] < 2 else 2, v[1], v[2]))
    for c in range(2):
        add(lambda v, c=c: (v[0], v[1], (v[2] + 1) % t)
            if v[0] == c else v)
        add(lambda v, c=c: (v[0], v[1], 1-v[2])
            if v[0] == c and v[2] < 2 else v)
    for i in range(3):
        add(lambda v, i=i: (2, i, 1-v[2])
            if v[0] == 2 and v[1] == i else v)
    return vertices, adj, generators


def orbit(seed, generators, pair=False):
    seen = {seed}
    todo = [seed]
    while todo:
        x = todo.pop()
        for g in generators:
            y = tuple(sorted((g[x[0]], g[x[1]]))) if pair else g[x]
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return seen


def six_paths(adj, s, t):
    n = len(adj)
    capacity = [dict() for _ in range(2*n)]
    def arc(x, y, c):
        capacity[x][y] = c
        capacity[y].setdefault(x, 0)
    for v in range(n):
        arc(2*v, 2*v+1, 6 if v in (s, t) else 1)
        for w in adj[v]:
            arc(2*v+1, 2*w, 6)
    source, sink = 2*s+1, 2*t
    flow = 0
    while flow < 6:
        parent = {source: -1}
        queue = deque([source])
        while queue and sink not in parent:
            x = queue.popleft()
            for y, c in capacity[x].items():
                if c and y not in parent:
                    parent[y] = x
                    queue.append(y)
        if sink not in parent:
            return flow
        x, increment = sink, 6-flow
        while x != source:
            y = parent[x]
            increment = min(increment, capacity[y][x])
            x = y
        x = sink
        while x != source:
            y = parent[x]
            capacity[y][x] -= increment
            capacity[x][y] += increment
            x = y
        flow += increment
    return flow


def check(t):
    vertices, adj, generators = graph(t)
    n, d = len(vertices), 2*t
    assert n == 3*d+6
    assert all(len(a) == d for a in adj)
    u, w = set(range(6*t)), set(range(6*t, n))
    assert orbit(0, generators) == u
    assert orbit(6*t, generators) == w
    internal = {(x,y) for x in u for y in adj[x] if x < y and y in u}
    crossing = {(x,y) for x in u for y in adj[x] if y in w}
    assert orbit(next(iter(internal)), generators, True) == internal
    assert orbit(next(iter(crossing)), generators, True) == crossing
    triangles = [sum(y in adj[z] for y,z in combinations(adj[x],2)) for x in range(n)]
    assert all(triangles[x] == (t-1)*(t-2) for x in u)
    assert all(triangles[x] == 0 for x in w)
    # The six hubs separate the two nonempty product copies.
    assert all(vertices[y][0] == vertices[x][0] for x in u for y in adj[x] & u)
    nonedges = [(s,t) for s,t in combinations(range(n),2) if t not in adj[s]]
    assert all(six_paths(adj,s,t) == 6 for s,t in nonedges)
    return {"d":d,"order":n,"vertex_orbit_sizes":[len(u),len(w)],
            "edge_orbit_sizes":[len(internal),len(crossing)],
            "nonadjacent_pairs_with_six_paths":len(nonedges),
            "nonhub_triangles":(t-1)*(t-2),"connectivity":6,"status":"PASS"}


if __name__ == "__main__":
    start = time.monotonic()
    results = [check(t) for t in (4,5,6,7)]
    print(json.dumps({"cases":results,"seconds":time.monotonic()-start},indent=2))
