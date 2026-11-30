from collections import Counter, deque
from itertools import product

# A = C4 x C2 x C7, encoded by 14*c + 7*e + q.
def idx_a(c, e, q):
    return (c % 4) * 14 + (e % 2) * 7 + (q % 7)

def dec_a(a):
    return (a // 14, (a // 7) % 2, a % 7)

def add_a(a, d):
    c, e, q = dec_a(a)
    C, E, Q = dec_a(d)
    return idx_a(c + C, e + E, q + Q)

def neg_a(a):
    c, e, q = dec_a(a)
    return idx_a(-c, -e, -q)

def alpha_a(a):
    c, e, q = dec_a(a)
    return idx_a(c, e, -q)

# H = A semidirect C2, with the nontrivial element acting by inversion.
# Encode (a, i) by a + 56*i.
def mul_h(x, y):
    i, a = divmod(x, 56)
    j, d = divmod(y, 56)
    return add_a(a, d if i == 0 else neg_a(d)) + 56 * ((i + j) % 2)

def inv_h(x):
    i, a = divmod(x, 56)
    return neg_a(a) if i == 0 else x

def sigma_h(x):
    i, a = divmod(x, 56)
    return alpha_a(a) + 56 * i

def refine_bipartite(n, edges, root=0):
    adj = [[] for _ in range(2 * n)]
    for x, y in edges:
        adj[x].append(n + y)
        adj[n + y].append(x)
    colors = [1] * n + [0] * n
    colors[root] = 2
    while True:
        keys = [
            (colors[v], tuple(sorted(Counter(colors[w] for w in adj[v]).items())))
            for v in range(2 * n)
        ]
        unique = sorted(set(keys), key=repr)
        color_id = {key: i for i, key in enumerate(unique)}
        new_colors = [color_id[key] for key in keys]
        if len(unique) == len(set(colors)):
            return new_colors
        colors = new_colors

# Exact Haar seed on L=C2 x C7, encoded by 7*e+q.
S = {0, 1, 2, 7}
L = range(14)

def sub_l(x, y):
    return (((x // 7) - (y // 7)) % 2) * 7 + ((x % 7 - y % 7) % 7)

l_edges = [(x, y) for x in L for y in L if sub_l(y, x) in S]
l_colors = refine_bipartite(14, l_edges)
assert len(set(l_colors)) == 28, "L seed is not exact under rooted refinement"

# In A=C4 x L, R={1,2,3}xS, W=({0}xL) union {(1,0)}, F=A\\W.
R = {
    idx_a(c, l // 7, l % 7)
    for c in (1, 2, 3)
    for l in S
}
W = {idx_a(0, e, q) for e, q in product(range(2), range(7))}
W.add(idx_a(1, 0, 0))
F = set(range(56)) - W
T = R | {a + 56 for a in F}

# Verify twisted symmetry and looplessness conditions.
assert {neg_a(alpha_a(a)) for a in R} == R
assert {alpha_a(a) for a in F} == F
D = {mul_h(sigma_h(x), inv_h(x)) for x in range(112)}
assert T.isdisjoint(D)
assert {inv_h(sigma_h(t)) for t in T} == T

# Build the canonical double cover Haar(H,T).
H = range(112)
edges = []
for x in H:
    xi = inv_h(x)
    for y in H:
        if mul_h(y, xi) in T:
            edges.append((x, y))
assert len(edges) == len(H) * len(T)

colors = refine_bipartite(112, edges, root=0)
assert len(set(colors)) == 224, "rooted equitable refinement did not become discrete"

# Connectedness check for the canonical double cover.
adj = [[] for _ in range(224)]
for x, y in edges:
    adj[x].append(112 + y)
    adj[112 + y].append(x)
seen = {0}
queue = deque([0])
while queue:
    v = queue.popleft()
    for w in adj[v]:
        if w not in seen:
            seen.add(w)
            queue.append(w)
assert len(seen) == 224

print({
    "H_order": 112,
    "A_order": 56,
    "L_order": 14,
    "exact_Haar_seed": sorted(S),
    "R_size": len(R),
    "W_size": len(W),
    "F_size": len(F),
    "T_size": len(T),
    "double_cover_edges": len(edges),
    "rooted_refinement_classes": len(set(colors)),
    "connected_double_cover_vertices": len(seen),
    "symmetry": True,
    "loopless": True,
})
