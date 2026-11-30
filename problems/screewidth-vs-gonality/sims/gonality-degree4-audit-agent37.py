"""Exact legal-subset-firing census for the 9-vertex scw/gon counterexample."""
from collections import deque

N = 9
M = [[0] * N for _ in range(N)]
for i in range(4):
    x, y = 2*i, 2*i+1
    M[x][y] = M[y][x] = 6
for i in range(4):
    for j in range(i+1, 4):
        M[2*i][2*j] = M[2*j][2*i] = 1
for i in range(4):
    M[8][2*i+1] = M[2*i+1][8] = 1


def compositions(total, n, prefix=()):
    if n == 1:
        yield prefix + (total,)
        return
    for x in range(total+1):
        yield from compositions(total-x, n-1, prefix+(x,))


def audit_degree(degree):
    states = list(compositions(degree, N))
    index = {state: i for i, state in enumerate(states)}
    adjacency = [set() for _ in states]
    directed_fires = 0
    for ix, state in enumerate(states):
        for mask in range(1, (1 << N)-1):
            delta = [0] * N
            legal = True
            for v in range(N):
                if mask >> v & 1:
                    boundary = sum(M[v][u] for u in range(N) if not (mask >> u & 1))
                    if state[v] < boundary:
                        legal = False
                        break
                    delta[v] -= boundary
                else:
                    delta[v] += sum(M[v][u] for u in range(N) if mask >> u & 1)
            if not legal:
                continue
            target = tuple(state[v] + delta[v] for v in range(N))
            assert min(target) >= 0 and sum(target) == degree and target in index
            jx = index[target]
            adjacency[ix].add(jx)
            adjacency[jx].add(ix)
            directed_fires += 1

    seen = set()
    components = []
    for start in range(len(states)):
        if start in seen:
            continue
        todo = [start]
        seen.add(start)
        component = []
        while todo:
            v = todo.pop()
            component.append(v)
            for u in adjacency[v]:
                if u not in seen:
                    seen.add(u)
                    todo.append(u)
        support = 0
        for v in component:
            for j, chips in enumerate(states[v]):
                if chips:
                    support |= 1 << j
        components.append((component, support.bit_count()))

    positive_components = [c for c, support_size in components if support_size == N]
    nontrivial = [(c, s) for c, s in components if len(c) > 1]
    assert not positive_components
    return states, adjacency, components, nontrivial, directed_fires


expected = {0: 1, 1: 9, 2: 45, 3: 165, 4: 495}
for d in range(5):
    states, adjacency, components, nontrivial, directed_fires = audit_degree(d)
    assert len(states) == expected[d]
    if d < 4:
        assert directed_fires == 0 and len(nontrivial) == 0
        assert len(components) == expected[d]
    else:
        assert directed_fires == 10
        assert len(components) == 490
        assert len(nontrivial) == 5
        assert all(len(c) == 2 for c, _ in nontrivial)
        assert sorted(s for _, s in nontrivial) == [5, 6, 6, 6, 6]
        assert max(s for _, s in components) == 6
    print(f"degree={d} states={len(states)} directed_legal_fires={directed_fires} "
          f"components={len(components)} nontrivial_components={len(nontrivial)} "
          f"max_component_support={max(s for _, s in components)}")

print("PASS: no degree<=4 effective equivalence class has support on all 9 vertices")
