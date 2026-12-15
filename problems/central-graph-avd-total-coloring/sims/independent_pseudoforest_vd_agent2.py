"""Independent exhaustive replay of Agent43's pseudoforest VD construction.

Enumerates every simple graph on seven labeled vertices, filters by the
componentwise pseudoforest condition, and independently checks the returned
literal edge-coloring matrix. This intentionally does not call the author's
verify() routine.
"""
from itertools import combinations
import importlib.util
import random
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "pseudoforest_vd_agent43.py"
spec = importlib.util.spec_from_file_location("agent43", SOURCE)
agent43 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(agent43)


def is_pseudoforest(n, edges):
    adj = [set() for _ in range(n)]
    for u, v in edges:
        adj[u].add(v)
        adj[v].add(u)
    seen = set()
    for root in range(n):
        if root in seen:
            continue
        stack = [root]
        seen.add(root)
        vertices = 0
        degree_sum = 0
        while stack:
            u = stack.pop()
            vertices += 1
            degree_sum += len(adj[u])
            for v in adj[u]:
                if v not in seen:
                    seen.add(v)
                    stack.append(v)
        if degree_sum // 2 > vertices:
            return False
    return True


def independent_check(n, edges, result):
    k, rows = result
    H = set(edges)
    assert k == n + (len(H) in (1, 2))

    # Original vertices: proper rows and pairwise distinct palettes.
    original = []
    for u in range(n):
        palette = [rows[u][v] for v in range(n) if v != u]
        assert len(palette) == n - 1
        assert len(set(palette)) == n - 1
        assert all(type(c) is int and 0 <= c < k for c in palette)
        original.append(frozenset(palette))
    assert len(set(original)) == n

    # Subdivision vertices: proper, pairwise distinct palettes, disjoint
    # from every original palette (cardinality n-1 >= 3 versus 2).
    subdivision = []
    for u, v in combinations(range(n), 2):
        a, b = rows[u][v], rows[v][u]
        if (u, v) in H:
            assert a == b
        else:
            assert a != b
            subdivision.append(frozenset((a, b)))
    assert len(subdivision) == n * (n - 1) // 2 - len(H)
    assert len(set(subdivision)) == len(subdivision)
    assert not (set(original) & set(subdivision))


def exhaustive_seven():
    n = 7
    pairs = list(combinations(range(n), 2))
    total = 1 << len(pairs)
    accepted = 0
    exceptional = {1: 0, 2: 0}
    for mask in range(total):
        edges = {pairs[j] for j in range(len(pairs)) if (mask >> j) & 1}
        if not is_pseudoforest(n, edges):
            assert agent43.construct(n, edges) is None
            continue
        result = agent43.construct(n, edges)
        assert result is not None, (n, mask, edges)
        independent_check(n, edges, result)
        accepted += 1
        if len(edges) in exceptional:
            exceptional[len(edges)] += 1
    print(f"n=7: {accepted} labeled pseudoforests checked among {total} graphs")
    print(f"n=7 exceptional h=1,2 counts: {exceptional}")


def random_large():
    rng = random.Random(0x43A2)
    total = 0
    for n in (8, 9, 12, 16, 24, 40, 64, 96):
        for _ in range(125):
            edges = set()
            # A random labeled forest, followed by at most one extra edge
            # in each component, hence a pseudoforest by construction.
            for v in range(1, n):
                if rng.randrange(5) != 0:
                    edges.add((rng.randrange(v), v))
            adj = [set() for _ in range(n)]
            for u, v in edges:
                adj[u].add(v)
                adj[v].add(u)
            seen = set()
            for root in range(n):
                if root in seen:
                    continue
                stack = [root]
                seen.add(root)
                component = []
                while stack:
                    u = stack.pop()
                    component.append(u)
                    for v in adj[u]:
                        if v not in seen:
                            seen.add(v)
                            stack.append(v)
                possible = [(u, v) for u, v in combinations(component, 2)
                            if (u, v) not in edges]
                if possible and rng.random() < 0.4:
                    u, v = possible[rng.randrange(len(possible))]
                    edges.add((u, v))
                    adj[u].add(v)
                    adj[v].add(u)
            result = agent43.construct(n, edges)
            assert result is not None
            independent_check(n, edges, result)
            total += 1
    print(f"larger seeded pseudoforests checked: {total}")


if __name__ == "__main__":
    exhaustive_seven()
    random_large()
    print("INDEPENDENT PASS")
