from itertools import combinations
from collections import Counter
from math import comb
import networkx as nx
import numpy as np
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import shortest_path

# Directly use the linear separated tuples I_m^d of Oppermann--Thomas.
m, d = 10, 2
T = [t for t in combinations(range(m), d + 1)
     if all(y - x >= 2 for x, y in zip(t, t[1:]))]

def compatible(a, b):
    if set(a) & set(b):
        return True
    labels = [x in a for x in sorted(a + b)]
    return any(x == y for x, y in zip(labels, labels[1:]))

G = nx.Graph()
G.add_nodes_from(range(len(T)))
G.add_edges_from((i, j) for i, j in combinations(range(len(T)), 2)
                 if compatible(T[i], T[j]))
cliques = sorted(tuple(sorted(c)) for c in nx.find_cliques(G))
size = comb(m-d-1, d)
print('linear triples:', len(T))
print('maximal clique sizes:', sorted(Counter(map(len, cliques)).items()))
assert all(len(c) == size for c in cliques)
assert len(cliques) == len(set(cliques))
# Since every clique is contained in a maximal clique, size-sized cliques
# are now precisely the enumerated maximal cliques.
U = {i for i,t in enumerate(T) if t[0] == 0 and t[-1] == m-1}
assert len(U) == 6 and all(U <= set(c) for c in cliques)
interiors = [tuple(T[i] for i in c if i not in U) for c in cliques]
masks = [sum(1 << i for i in c) for c in cliques]
rows, cols = [], []
for i, a in enumerate(masks):
    for j in range(i):
        if (a ^ masks[j]).bit_count() == 2:
            rows.extend((i,j)); cols.extend((j,i))
n = len(cliques)
A = csr_matrix((np.ones(len(rows), dtype=np.int8), (rows, cols)), shape=(n,n))
D = shortest_path(A, directed=False, unweighted=True, method='D')
assert np.isfinite(D).all() and np.array_equal(D,D.T)
assert (D == D.astype(np.int16)).all()
ecc = D.max(axis=1).astype(int)
print('vertices, edges:', n, len(rows)//2)
print('degree histogram:', sorted(Counter(np.diff(A.indptr)).items()))
print('eccentricity histogram:', sorted(Counter(ecc).items()))
diam = int(ecc.max())
print('diameter:', diam)
far = [(int(i),int(j)) for i,j in zip(*np.where(D == diam)) if i < j]
print('diametral unordered pairs:', len(far))
i,j = far[0]
print('witness A:', interiors[i]); print('witness B:', interiors[j])
# Independent BFS certificate for the witness distance, with layer sizes.
seen = {i}; frontier = {i}; layers = [1]; distance = 0
while frontier:
    if j in frontier:
        distance = len(layers)-1
    frontier = {int(k) for v in frontier for k in A.indices[A.indptr[v]:A.indptr[v+1]]} - seen
    if frontier:
        layers.append(len(frontier)); seen.update(frontier)
assert len(seen) == n and distance == diam
print('witness BFS layer sizes:', layers)
# Classify unordered diameter pairs under cyclic and reflection symmetry.
lookup = {frozenset(t): i for i,t in enumerate(interiors)}
def action(i, s, r):
    return lookup[frozenset(tuple(sorted((s*x+r)%m for x in t)) for t in interiors[i])]
remaining = set(far)
orbits = []
while remaining:
    a,b = min(remaining)
    orbit = {tuple(sorted((action(a,s,r),action(b,s,r)))) for s in (-1,1) for r in range(m)}
    assert orbit <= set(far)
    remaining -= orbit
    orbits.append((len(orbit), a,b))
print('diameter pair orbit sizes:', [o[0] for o in orbits])
for size,a,b in orbits:
    print('orbit representative:', size, interiors[a], interiors[b])
# Check the exact original candidate witness.
w1 = [(0,2,4),(0,2,5),(0,2,6),(0,2,8),(0,3,8),(0,4,6),(0,4,8),(0,6,8),(1,6,8),(2,4,6),(2,4,7),(2,4,8),(2,6,8),(4,6,8),(4,6,9)]
w2 = [(0,5,7),(1,3,5),(1,3,6),(1,3,7),(1,3,9),(1,4,9),(1,5,7),(1,5,9),(1,7,9),(2,7,9),(3,5,7),(3,5,8),(3,5,9),(3,7,9),(5,7,9)]
print('candidate witness distance:', int(D[lookup[frozenset(w1)],lookup[frozenset(w2)]]))
assert D[lookup[frozenset(w1)],lookup[frozenset(w2)]] == diam
