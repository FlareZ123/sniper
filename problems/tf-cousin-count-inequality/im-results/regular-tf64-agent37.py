"""Exact certificate for a 64-vertex TF-transitive counterexample."""
N = 64
S = {2, 3, 9, 13, 18, 19, 22, 23, 24, 25, 27, 28, 29, 30, 37, 43, 44, 53}


def J(v):
    return v ^ ((v & 2) >> 1) ^ ((v & 8) >> 1)


def mul(p, q):
    e, v = divmod(p, 32)
    f, w = divmod(q, 32)
    return 32*(e ^ f) + (v ^ (J(w) if e else w) ^ (16 if e and f else 0))


def sigma(p):
    e, v = divmod(p, 32)
    return 32*e + (J(v) ^ (16 if e else 0))


T = [[mul(p, q) for q in range(N)] for p in range(N)]
I = [row.index(0) for row in T]
sig = [sigma(p) for p in range(N)]
assert all(T[I[p]][p] == 0 for p in range(N))
assert all(sig[sig[p]] == p for p in range(N))
assert all(T[sig[p]][sig[q]] == sig[T[p][q]] for p in range(N) for q in range(N))
assert {sig[I[p]] for p in S} == S

# Canonical double cover in Haar coordinates: (p,0) adjacent (p*s,1).
B = [set() for _ in range(2*N)]
for p in range(N):
    for s in S:
        q = N + T[p][s]
        B[p].add(q)
        B[q].add(p)


def reach(adj):
    seen = {0}
    todo = [0]
    for v in todo:
        for w in adj[v]:
            if w not in seen:
                seen.add(w)
                todo.append(w)
    return len(seen)


assert reach(B) == 2*N
# Refinement preserves all side-preserving automorphisms fixing (1,0).
colors = [0]*N + [1]*N
colors[0] = 2
hist = [len(set(colors))]
while True:
    keys = [(colors[v], tuple(sorted(colors[w] for w in B[v]))) for v in range(2*N)]
    ids = {k: i for i, k in enumerate(sorted(set(keys)))}
    next_colors = [ids[k] for k in keys]
    hist.append(len(ids))
    if len(ids) == len(set(colors)):
        break
    colors = next_colors
assert hist == [3, 4, 13, 69, 122, 128, 128]
assert len(set(colors)) == 2*N

# All outside-coset conjugacy classes, directly from the group table.
unseen = {p for p in range(N) if T[p][sig[p]] == 0}
orbits = []
while unseen:
    p = min(unseen)
    orbit = {T[T[g][p]][I[sig[g]]] for g in range(N)}
    assert orbit <= unseen
    orbits.append(sorted(orbit))
    unseen -= orbit
blocked = [o for o in orbits if S.intersection(o)]
assert len(orbits) == 17
assert blocked == [[37, 53], [43, 62], [44, 56]]
strong = [o for o in orbits if not S.intersection(o)]
assert len(strong) == 14

# Fold by x: sheet 1 label sigma(q) represents vertex q.
X = [{q for q in range(N) if T[I[p]][sig[q]] in S} for p in range(N)]
assert all(p not in X[p] for p in range(N))
assert all((q in X[p]) == (p in X[q]) for p in range(N) for q in range(N))
assert len({frozenset(row) for row in X}) == N
assert reach(X) == N
F = sum(sig[p] == p for p in range(N))
assert F == 8
print('vertices', N, 'degree', len(S), 'edges', sum(map(len, X))//2)
print('pinned refinement', hist, 'side-preserving group order', N)
print('cocycle classes', len(orbits), 'blocked', blocked, 'strong', len(strong))
print('ordinary automorphism order', F)
