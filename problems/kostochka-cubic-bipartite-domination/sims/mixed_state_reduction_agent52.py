"Independent exact regression for the mixed-state reduction in issue #6812."""
from itertools import combinations


def domination_number(vertices, adj):
    vs = tuple(vertices)
    target = set(vs)
    for size in range(len(vs) + 1):
        for chosen in combinations(vs, size):
            covered = set(chosen)
            for v in chosen:
                covered.update(adj[v])
            if target <= covered:
                return size, set(chosen)
    raise AssertionError("no dominating set")


def make_graph(m, p, q):
    adj = {v: set() for v in range(2 * m)}
    for i in range(m):
        for j in (i, p[i], q[i]):
            a, b = i, m + j
            adj[a].add(b)
            adj[b].add(a)
    assert all(len(adj[v]) == 3 for v in adj)
    return adj


def four_cycles(m, adj):
    cycles = []
    for i, j in combinations(range(m), 2):
        common = adj[i] & adj[j]
        for a, b in combinations(sorted(common), 2):
            cycles.append((i, a, j, b))
    return cycles


def audit_mixed_state(adj, cycle, i):
    Q = set(cycle)
    H = set(adj) - Q
    h_adj = {v: adj[v] & H for v in H}
    terminals = []
    for v in cycle:
        external = adj[v] - Q
        assert len(external) == 1
        terminals.append(next(iter(external)))
    assert len(set(terminals)) == 4
    assert all(len(h_adj[t]) == 2 for t in terminals)
    assert all(b not in h_adj[a] for a, b in combinations(terminals, 2))

    n = len(H)
    v = cycle[i]
    t = terminals[(i + 2) % 4]
    u = terminals[i]
    P = {t, u} | h_adj[t]
    assert len(P) == 4
    assert P == ({t} | (adj[v] & H) | h_adj[t])
    F = H - P
    f_adj = {z: h_adj[z] & F for z in F}
    degrees = [len(f_adj[z]) for z in F]
    assert all(d in (2, 3) for d in degrees)

    boundary = {z for z in F if len(h_adj[z]) == 3 and len(f_adj[z]) == 2}
    b = len(boundary)
    degree_two = sum(d == 2 for d in degrees)
    assert b in (4, 6)
    assert degree_two == b + 2
    assert len(F) == n - 4

    gamma, D_H = domination_number(F, f_adj)
    assert gamma <= (n - 2) // 3
    D = {v, t} | D_H
    covered = set(D)
    for z in D:
        covered.update(adj[z])
    assert set(adj) <= covered
    assert len(D) <= len(adj) // 3
    return {"state": i, "boundary": b, "degree_two": degree_two,
            "F_order": len(F), "gamma_F": gamma,
            "constructed_dominating_size": len(D)}


def main():
    # A deterministic 16-vertex cubic bipartite graph with exactly one C4.
    p = (5, 3, 1, 2, 0, 6, 7, 4)
    q = (7, 4, 5, 0, 6, 3, 2, 1)
    adj = make_graph(8, p, q)
    cycles = four_cycles(8, adj)
    assert cycles == [(1, 9, 7, 12)], cycles
    reports = [audit_mixed_state(adj, cycles[0], i) for i in range(4)]
    gamma_G, _ = domination_number(set(adj), adj)
    assert gamma_G <= 16 // 3
    print("PASS: unique-C4 16-vertex witness; all four mixed states")
    for report in reports:
        print(report)
    print("exact gamma(G):", gamma_G, "target:", 16 // 3)


if __name__ == "__main__":
    main()
