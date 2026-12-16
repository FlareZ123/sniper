from fractions import Fraction as Q
from itertools import combinations

r, n = 3, 10
edges = list(combinations(range(n), r))
base = {
    (0, 1): Q(1), (0, 2): Q(1),
    (0, 3): Q(33, 50), (0, 4): Q(33, 50), (0, 5): Q(33, 50),
    (1, 2): Q(33, 50), (1, 3): Q(33, 50), (1, 4): Q(33, 50),
    (2, 3): Q(33, 50),
}
x = {e: base.get(e[:2], Q(0)) for e in edges}

def dominates(u, v):
    return all(a >= b for a, b in zip(u, v))

# (T)
tau = (2, 5, 8)
for e in edges:
    if dominates(e, tau):
        assert x[e] == 0, ("T", e, x[e])

# (S)
for u in edges:
    for v in edges:
        if u != v and dominates(u, v):
            assert x[u] <= x[v], ("S", u, v, x[u], x[v])

# (M): all disjoint triples, stronger than just canonical partitions.
for a, b, c in combinations(edges, 3):
    if len(set(a + b + c)) == 3 * r:
        assert x[a] + x[b] + x[c] <= 2, ("M", a, b, c)

# (P): canonical beta(c) constraints.
for c in edges:
    complement = [j for j in range(n) if j not in c]
    beta = tuple(complement[1::2])
    assert x[beta] + x[c] <= 1, ("P", beta, c)

A, B, C = (0, 5, 6), (1, 4, 7), (2, 3, 9)
assert not (set(A) & set(B) or set(A) & set(C) or set(B) & set(C))
assert (x[A], x[B], x[C]) == (Q(33, 50),) * 3
objective = sum(x.values())
assert objective == Q(2037, 50)
assert objective < Q(64)  # U(10,3)

# Fact 9.1 of arXiv:2612.18564: G_tilde is strictly increasing and
# G_tilde(0) is this exact rational, below 33/50.
G_tilde_0 = Q(828485357, 1_500_000_000)
assert G_tilde_0 < Q(33, 50)

print("All (S),(T),(M),(P) constraints pass exactly for all 120 variables.")
print("Objective =", objective, "< U(10,3)=64.")
print("Disjoint triple:", A, B, C, "with values 33/50 each.")
print("G_tilde(0) =", G_tilde_0, "< 33/50, hence sum h_tilde(x_A,x_B,x_C) > 0.")
