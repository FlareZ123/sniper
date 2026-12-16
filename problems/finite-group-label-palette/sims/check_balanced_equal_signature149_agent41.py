#!/usr/bin/env python3
"""Independent exact replay of a genuine equal-signature balanced witness.

The source mask was not equal-signature when component subdivision vertices
were included. Flip the incidence bit on edge (14,2), restore the omitted
compressed edge (8,9), and use the allowed mixed-loop value L_16=1.
"""
paths = [
    [0,10,1], [0,11,1], [0,2], [0,3], [1,4], [1,5],
    [4,12,5], [4,13,5], [4,14,2], [5,15,3], [2,6], [2,7],
    [3,8], [3,9], [6,16,7], [6,17,8], [6,18,9], [7,19,8],
    [7,20,9], [8,21,9],
]
colors = [0,0,1,1,1,1,0,0,0,0,1,1,0,0,0,0,1,1,1,1,1,1]
N = [0,0,1,1,0,0,0,0,0,0,1,1,0,0,0,0,1,1,0,0,0,0]
F = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0]
original_mask = 4292818687
mask = original_mask ^ (1 << 13)
expected = [2,2,3,3,1,0,2,1,2,2,1,1,2,2,2,1,3,1,3,3,3,3]

edges = [e for p in paths for e in zip(p, p[1:])]
assert edges[13] == (14, 2)
D = [0] * len(colors)
adj = [set() for _ in colors]
red = [0] * len(colors)
for i, (u, v) in enumerate(edges):
    D[u] += 1; D[v] += 1
    assert v not in adj[u], "genuine graph must be simple"
    adj[u].add(v); adj[v].add(u)
    bit = (mask >> i) & 1
    red[u] += bit; red[v] += bit

assert D[:10] == [4] * 10 and D[10:] == [2] * 12
assert all(colors[u] != colors[v] for u, v in edges)
seen, stack = {0}, [0]
while stack:
    u = stack.pop()
    for v in adj[u] - seen:
        seen.add(v); stack.append(v)
assert len(seen) == len(colors)

E, C, S = len(edges), sum(colors), 0
assert (C + S + sum(N)) % 2 == 0
assert (E + C + S + sum(F)) % 2 == 1

H = ([(0,1)] * 2 + [(0,2),(0,3),(1,4),(1,5)] + [(4,5)] * 2
     + [(4,2),(5,3),(2,6),(2,7),(3,8),(3,9)]
     + [(6,7),(6,8),(6,9),(7,8),(7,9),(8,9)])
assert len(H) == 20
cuts = [sum(((m >> u) & 1) != ((m >> v) & 1) for u, v in H)
        for m in range(1, (1 << 10) - 1)]
assert min(cuts) == 4

# Full connected components of H - {a,b}; include every degree-two
# subdivision vertex, not merely the ten compressed hubs.
C0 = {0,1,4,5,10,11,12,13,14,15}
C1 = {6,7,8,9,16,17,18,19,20,21}
assert C0.isdisjoint(C1) and C0 | C1 == set(range(22)) - {2,3}
for comp in (C0, C1):
    boundary = [(u, v) for u, v in H if (u in comp) != (v in comp)]
    assert len(boundary) == 4
    for pole in (2, 3):
        assert sum(1 for u, v in H if (u in comp and v == pole)
                   or (v in comp and u == pole)) == 2

# q_C = sum of interior parity demands + boundary size + negative-edge
# parity. Here all edges are genuine (no negative signs), and each boundary
# has size four, so q_C is exactly the sum of red incidences over C mod 2.
q0 = (sum(red[v] for v in C0) + 4) % 2
q1 = (sum(red[v] for v in C1) + 4) % 2
assert (q0, q1) == (0, 0), (q0, q1)

B = [((D[v] // 2) + N[v]) % 2 for v in range(len(colors))]
assert B[0] == B[1] == 0 and B[2] == B[3] == 1
assert N[16] == F[16] == 1, "vertex 16 is a mixed-loop vertex"

outcomes = {}
for mixed_L in (1, 3):
    L = [2 * N[v] if F[v] == 0 else mixed_L for v in range(len(colors))]
    R = [(D[v] // 2 + red[v] + L[v]) % 4 for v in range(len(colors))]
    bad = [(u, v) for u, v in edges if R[u] == R[v]]
    outcomes[mixed_L] = (R, bad)

assert outcomes[1][1] == [], outcomes[1][1]
assert outcomes[1][0] == expected, outcomes[1][0]
assert outcomes[3][1] == [(16, 7)], outcomes[3][1]

print("PASS: compatible 22-vertex equal-signature balanced 2+2 instance")
print("PASS: compressed core has 20 edges and minimum nontrivial cut 4")
print("PASS: full component signatures q0=q1=0 include all subdivisions")
print("PASS: allowed mixed-loop value L=1 gives a proper literal labeling")
print("PASS: alternate allowed value L=3 fails exactly edge (16,7)")
print("residues:", outcomes[1][0])
