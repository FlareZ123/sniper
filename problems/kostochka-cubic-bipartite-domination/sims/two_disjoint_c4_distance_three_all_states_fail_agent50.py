#!/usr/bin/env python3
"""Reproduce a 28-vertex distance-3 obstruction to the two-mixed-state reduction.

This is NOT a counterexample to the domination conjecture. It shows that all
16 pairs of the particular mixed-state pre-dominated sets have residual weight
strictly above 4(|H|-4), even though gamma(G)=8 <= floor(|G|/3).
"""
from itertools import combinations
from collections import deque

WEIGHT = {0: 12, 1: 8, 2: 5, 3: 4}
H_EDGES = [
    ("L0", "R2"), ("L0", "R8"), ("L1", "R3"), ("L1", "R5"),
    ("L2", "R7"), ("L2", "R9"), ("L3", "R4"), ("L3", "R6"),
    ("L4", "R1"), ("L4", "R4"), ("L4", "R8"), ("L5", "R1"),
    ("L5", "R5"), ("L5", "R9"), ("L6", "R2"), ("L6", "R4"),
    ("L6", "R9"), ("L7", "R3"), ("L7", "R6"), ("L7", "R7"),
    ("L8", "R0"), ("L8", "R7"), ("L8", "R8"), ("L9", "R0"),
    ("L9", "R5"), ("L9", "R6"),
]

def add_edge(adj, u, v):
    assert u != v and v not in adj[u]
    adj[u].add(v)
    adj[v].add(u)

def bfs_distance(adj, starts, targets):
    targets = set(targets)
    q = deque((v, 0) for v in starts)
    seen = set(starts)
    while q:
        v, d = q.popleft()
        if v in targets:
            return d
        for w in adj[v]:
            if w not in seen:
                seen.add(w)
                q.append((w, d + 1))
    return None

def count_four_cycles(adj, left):
    count = 0
    for u, v in combinations(left, 2):
        c = len(adj[u] & adj[v])
        count += c * (c - 1) // 2
    return count

def build_graph():
    L = [f"L{i}" for i in range(10)]
    R = [f"R{i}" for i in range(10)]
    H = {v: set() for v in L + R}
    for u, v in H_EDGES:
        add_edge(H, u, v)
    terminals = set(L[:4] + R[:4])
    assert {len(H[v]) for v in terminals} == {2}
    assert all(len(H[v]) == 3 for v in H if v not in terminals)
    assert count_four_cycles(H, L) == 0

    A = {v: set(nbs) for v, nbs in H.items()}
    Q1 = [f"q1{i}" for i in range(4)]
    Q2 = [f"q2{i}" for i in range(4)]
    for v in Q1 + Q2:
        A[v] = set()
    t1 = ["R0", "L0", "R1", "L1"]
    t2 = ["R2", "L2", "R3", "L3"]
    for Q, ts in ((Q1, t1), (Q2, t2)):
        for i in range(4):
            add_edge(A, Q[i], Q[(i + 1) % 4])
            add_edge(A, Q[i], ts[i])
    part = {v: 0 for v in L}
    part.update({v: 1 for v in R})
    part.update({Q1[i]: i % 2 for i in range(4)})
    part.update({Q2[i]: i % 2 for i in range(4)})
    assert all(len(A[v]) == 3 for v in A)
    assert all(part[u] != part[v] for u in A for v in A[u])
    assert count_four_cycles(A, L + Q1[::2] + Q2[::2]) == 2
    assert bfs_distance(A, Q1, Q2) == 3
    seen = {next(iter(A))}
    stack = list(seen)
    while stack:
        u = stack.pop()
        for v in A[u] - seen:
            seen.add(v)
            stack.append(v)
    assert len(seen) == len(A)
    return H, A, L, Q1, Q2, t1, t2

def state_table(H, t1, t2):
    target = 4 * (len(H) - 4)
    table = []
    for i in range(4):
        P1 = {t1[i], t1[(i + 2) % 4]} | H[t1[(i + 2) % 4]]
        for j in range(4):
            P2 = {t2[j], t2[(j + 2) % 4]} | H[t2[(j + 2) % 4]]
            P = P1 | P2
            F = set(H) - P
            degree = {v: len(H[v] & F) for v in F}
            assert all(d <= 3 for d in degree.values())
            table.append(sum(WEIGHT[d] for d in degree.values()))
    return target, [table[4*i:4*i+4] for i in range(4)]

def exact_domination_number(A):
    vertices = list(A)
    index = {v: i for i, v in enumerate(vertices)}
    closed = []
    for v in vertices:
        mask = 1 << index[v]
        for w in A[v]:
            mask |= 1 << index[w]
        closed.append(mask)
    all_mask = (1 << len(vertices)) - 1
    best = [len(vertices) + 1]
    best_set = [None]
    def search(undominated, chosen):
        if not undominated:
            if len(chosen) < best[0]:
                best[0] = len(chosen)
                best_set[0] = chosen[:]
            return
        if len(chosen) >= best[0]:
            return
        if len(chosen) + (undominated.bit_count() + 3) // 4 >= best[0]:
            return
        candidates = []
        bits = undominated
        while bits:
            bit = bits & -bits
            bits -= bit
            v = bit.bit_length() - 1
            cover = [j for j in range(len(vertices)) if closed[j] & bit]
            candidates.append((len(cover), v, cover))
        _, _, cover = min(candidates)
        cover.sort(key=lambda j: (closed[j] & undominated).bit_count(), reverse=True)
        for j in cover:
            search(undominated & ~closed[j], chosen + [j])
    search(all_mask, [])
    return best[0], [vertices[i] for i in best_set[0]]

def main():
    H, A, L, Q1, Q2, t1, t2 = build_graph()
    target, table = state_table(H, t1, t2)
    assert target == 64
    assert table == [[66, 66, 70, 66], [66, 68, 66, 68],
                     [70, 66, 66, 66], [66, 68, 66, 68]]
    assert min(map(min, table)) == 66 > target
    gamma, witness = exact_domination_number(A)
    assert gamma == 8 and gamma <= len(A) // 3
    print(f"PASS: |V(G)|={len(A)}, connected cubic bipartite, exactly two disjoint C4s, distance=3")
    print(f"      H is C4-free, |V(H)|={len(H)}, target 4(|H|-4)={target}")
    print(f"      16 mixed-state weights={table}; minimum={min(map(min, table))} > {target}")
    print(f"      exact domination number gamma(G)={gamma} <= floor(|V(G)|/3)={len(A)//3}")
    print(f"      dominating set witness={witness}")
    print(f"      H edge list={sorted(tuple(sorted(e)) for e in H_EDGES)}")

if __name__ == "__main__":
    main()
