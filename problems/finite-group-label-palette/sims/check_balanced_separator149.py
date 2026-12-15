#!/usr/bin/env python3
"""Reproducible literal witness for a balanced 2+2 special-bundle core."""

# Hubs: v,t,a,b,c,x,y,u,z,w = 0..9. Remaining vertices are degree-two
# subdivision vertices. All paths are genuine; Q=J and the passive matching is empty.
paths = [
    [0,10,1], [0,11,1],
    [0,2], [0,3], [2,4], [3,4],
    [4,5], [4,6], [1,5], [1,6],
    [5,12,6], [5,13,6],
    [2,7], [2,16,9], [3,8], [3,17,9],
    [7,14,8], [7,15,8], [7,9], [8,9],
]
colors = [0,0,1,1,0,1,1,0,0,1, 1,1,0,0,1,1,0,0]
N = [0] * 18
for v in (2,3,4,10,11):
    N[v] = 1
F = [0] * 18

edges = []
for path in paths:
    edges.extend(zip(path, path[1:]))
E = len(edges)
D = [0] * len(colors)
adj = [set() for _ in colors]
for u,v in edges:
    D[u] += 1
    D[v] += 1
    assert v not in adj[u], "genuine graph must be simple"
    adj[u].add(v)
    adj[v].add(u)
assert D[:10] == [4] * 10 and D[10:] == [2] * 8
assert all(colors[u] != colors[v] for u,v in edges)
seen = {0}
stack = [0]
while stack:
    u = stack.pop()
    for v in adj[u] - seen:
        seen.add(v)
        stack.append(v)
assert len(seen) == len(colors)

# Both original compatibility equations hold.
C = sum(colors)
S = 0
assert (C + S + sum(N)) % 2 == 0
assert (E + C + S + sum(F)) % 2 == 1

# Compressed indexed multigraph H, preserving multiplicities.
H = ([(0,1)] * 2 +
     [(0,2),(0,3),(2,4),(3,4),(4,5),(4,6),(1,5),(1,6)] +
     [(5,6)] * 2 +
     [(2,7),(2,9),(3,8),(3,9)] +
     [(7,8)] * 2 + [(7,9),(8,9)])
assert len(H) == 20
cuts = [sum(((mask >> u) & 1) != ((mask >> v) & 1) for u,v in H)
        for mask in range(1, (1 << 10) - 1)]
assert min(cuts) == 4

C0 = {0,1,4,5,6}
C1 = {7,8,9}
for comp in (C0,C1):
    assert sum((u in comp) != (v in comp) for u,v in H) == 4
    assert sum(1 for u,v in H if (u in comp and v == 2) or (v in comp and u == 2)) == 2
    assert sum(1 for u,v in H if (u in comp and v == 3) or (v in comp and u == 3)) == 2

# Special bundle: two homogeneous odd-interior genuine paths v-t. Their
# interiors have N=1, while the rigid degree-four hubs have N=0, so B_v=B_t=0.
assert paths[0] == [0,10,1] and paths[1] == [0,11,1]
assert N[0] == N[1] == 0 and N[10] == N[11] == 1
B = [((D[v] // 2) + N[v]) % 2 for v in range(18)]
assert B[0] == B[1] == 0 and B[2] == B[3] == 1

# Literal incidence assignment: bit i is the red incidence at both ends
# of the i-th genuine edge. It gives the following proper residues.
mask = 295232
red = [0] * 18
for i,(u,v) in enumerate(edges):
    bit = (mask >> i) & 1
    red[u] += bit
    red[v] += bit
R = [(D[v] // 2 + red[v] + 2*N[v]) % 4 for v in range(18)]
expected = [2,2,1,0,2,3,3,2,2,3,3,3,1,2,1,1,2,1]
assert R == expected, (R, expected)
assert all(R[u] != R[v] for u,v in edges)
q0 = sum(red[v] for v in C0) % 2
q1 = sum(red[v] for v in C1) % 2
assert q0 != q1  # e(C_i,{a,b})=4 and all indexed signs are positive.

print("PASS: valid even-order compatible instance (n=18, E=28, C=9, N=5, F=0)")
print("PASS: simple connected bipartite genuine graph; all physical degrees even")
print("PASS: compressed core is 4-edge-connected with balanced 2+2 / 2+2 separator")
print("PASS: exact residue witness satisfies every genuine-edge comparison")
print("component signatures:", (q0,q1))
print("residues:", R)
