#!/usr/bin/env python3
"""Independent finite diagnostics for the incidence-blowup upper-ZIr formula."""
import itertools
import random
import networkx as nx

def bits(m):
    while m:
        x = m & -m
        yield x.bit_length() - 1
        m -= x

def incidence_masks(H):
    n = len(H)
    es = list(H.edges())
    A = [0] * (n + len(es))
    for j, (u, v) in enumerate(es, n):
        A[j] = (1 << u) | (1 << v)
        A[u] |= 1 << j
        A[v] |= 1 << j
    return A

def nmask(A, m):
    r = 0
    for v in bits(m):
        r |= A[v]
    return r

def stopping_survives(rows, B, target):
    T = B | target
    while True:
        old = T
        for row in rows:
            z = row & T
            if z and not (z & (z - 1)):
                if z == target:
                    return False
                T ^= z
        if T == old:
            return True

def is_ir_state(A, E, L, B, C):
    R = ((1 << len(A)) - 1) & ~(E | nmask(A, L))
    rows = [A[r] for r in bits(R)]
    return all(stopping_survives(rows, B, 1 << c) for c in bits(C))

def scatter(H):
    return max(nx.number_connected_components(H.subgraph(
        set(H) - set(L))) - len(L)
        for k in range(len(H) + 1) for L in itertools.combinations(H, k))

def opt_state(A, w):
    n = len(A)
    best = n  # one white per class
    checked = 0
    def dfs(i, E, L, B, C, cost):
        nonlocal best, checked
        if cost >= best:
            return
        if i == n:
            checked += 1
            if is_ir_state(A, E, L, B, C):
                best = cost
            return
        b = 1 << i
        dfs(i+1, E, L, B, C|b, cost)
        dfs(i+1, E, L, B|b, C, cost+1)
        if w[i] >= 3:
            dfs(i+1, E, L|b, B, C, cost+2)
        dfs(i+1, E|b, L|b, B, C, cost+w[i])
    dfs(0, 0, 0, 0, 0, 0)
    return best, checked

def actual_masks(A, w):
    offsets, p = [], 0
    for v in w:
        offsets.append(((1 << v) - 1) << p)
        p += v
    return [nmask(offsets, A[i]) for i in range(len(A)) for _ in range(w[i])]

def close(A, S):
    while True:
        t = S
        for v in bits(S):
            z = A[v] & ~S
            if z and not (z & (z-1)):
                S |= z
        if S == t:
            return S

def actual_ir(A, S):
    return all(not (close(A, S ^ (1 << v)) & (1 << v)) for v in bits(S))

def actual_opt(A):
    n = len(A)
    full = (1 << n) - 1
    count = 0
    for k in range(n+1):
        for ws in itertools.combinations(range(n), k):
            count += 1
            if actual_ir(A, full ^ sum(1 << v for v in ws)):
                return k, count
    raise AssertionError("empty selected set always works")

def root_rank_opt(H, U):
    es = list(H.edges())
    m = len(es)
    rows = [sum(1 << j for j, e in enumerate(es) if v in e) for v in U]
    for k in range(m+1):
        for bb in itertools.combinations(range(m), k):
            B = sum(1 << b for b in bb)
            if all(stopping_survives(rows, B, 1 << c)
                   for c in range(m) if not (B >> c & 1)):
                return k
    raise AssertionError("all B works")

def alpha(H):
    return max(len(S) for k in range(len(H)+1)
               for S in itertools.combinations(H,k)
               if H.subgraph(S).number_of_edges() == 0)

def corona(H):
    n = len(H)
    K = H.copy()
    K.add_edges_from((i, n+i) for i in range(n))
    return K

def dissoc(H):
    return max(len(S) for k in range(len(H)+1)
               for S in itertools.combinations(H,k)
               if all(v <= 1 for _, v in H.subgraph(S).degree()))

def pairdef(H):
    return 2*len(H)-sum(max(2,dissoc(H.subgraph(K)))
                        for K in nx.connected_components(H))

def main():
    rng = random.Random(20261202)
    count = states = mixed_states = direct_count = direct_states = rank_count = corona_count = 0
    pairs = pair_leaves = 0
    for H in nx.graph_atlas_g():
        if len(H) > 5:
            continue
        H = nx.convert_node_labels_to_integers(H)
        n = len(H)
        if n + H.number_of_edges() <= 10:
            A = incidence_masks(H)
            expect = 2*n - nx.number_connected_components(H) - scatter(H)
            got, checked = opt_state(A, [3]*len(A))
            assert got == expect, (list(H.edges()), got, expect)
            count += 1
            states += checked
            w = [rng.randrange(3, 7) for _ in A]
            got, checked = opt_state(A, w)
            assert got == expect, (list(H.edges()), w, got, expect)
            mixed_states += checked
        if n + H.number_of_edges() <= 11:
            got, checked = opt_state(incidence_masks(H), [2]*(n+H.number_of_edges()))
            assert got == pairdef(H), (list(H.edges()), got, pairdef(H))
            pairs += 1
            pair_leaves += checked
        if n <= 4 and n + H.number_of_edges() <= 6:
            A = incidence_masks(H)
            expect = 2*n - nx.number_connected_components(H) - scatter(H)
            got, checked = actual_opt(actual_masks(A,[3]*len(A)))
            assert got == expect, (list(H.edges()), got, expect)
            direct_count += 1
            direct_states += checked
        for U0 in range(1 << n):
            U = set(bits(U0))
            expect = len(U) - sum(set(K) <= U for K in nx.connected_components(H))
            assert root_rank_opt(H,U) == expect, (list(H.edges()), U, expect)
            rank_count += 1
        K = corona(H)
        assert scatter(K) == alpha(H), list(H.edges())
        assert dissoc(K) == n + alpha(H), list(H.edges())
        corona_count += 1
    print("PASS", count, "uniform and mixed incidence states;",
          states, mixed_states, "complete compressed leaves;",
          direct_count, direct_states, "actual-vertex tests;",
          rank_count, "rooted edge-side minima;", corona_count, "coronas;",
          pairs, pair_leaves, "uniform-double instances/search leaves")

if __name__ == "__main__":
    main()
