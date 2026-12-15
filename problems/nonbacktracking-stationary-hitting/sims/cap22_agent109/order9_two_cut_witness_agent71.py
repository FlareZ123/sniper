"""Explicit 9|13, two-edge-cut witness for the order-22 degree-eight cap audit."""
from collections import deque
from cap22_profiles109 import profiles
from cut2_analytic109 import pair, cap_target, two_cut_certificate

N = 22
edges = set()

def add(u, v):
    assert u != v
    edges.add(tuple(sorted((u, v))))

# A: root 0 plus K8 on vertices 1..8; root misses exactly ports 7,8.
for u in range(1, 9):
    for v in range(u + 1, 9):
        add(u, v)
for v in range(1, 7):
    add(0, v)

# B: complement of a 4-regular circulant on 13 vertices, plus edge (0,6).
# The complement therefore has degree 7 at ports 0,6 and degree 8 elsewhere.
bverts = tuple(range(9, 22))
for i in range(13):
    for step in (1, 2):
        j = (i + step) % 13
        add(bverts[i], bverts[j])
        add(bverts[i], bverts[(i - step) % 13])
add(bverts[0], bverts[6])
for i in range(13):
    for j in range(i + 1, 13):
        if tuple(sorted((bverts[i], bverts[j]))) not in edges:
            add(bverts[i], bverts[j])

# The two cut edges join distinct ports on both shores.
add(7, bverts[0])
add(8, bverts[6])

adj = [0] * N
for u, v in edges:
    adj[u] |= 1 << v
    adj[v] |= 1 << u
degree = [x.bit_count() for x in adj]
assert degree[0] == 6
assert all(degree[i] == 8 for i in range(1, N))
assert len(edges) == 87

# Connectedness.
seen = {0}
todo = deque([0])
while todo:
    u = todo.popleft()
    for v in range(N):
        if (adj[u] >> v) & 1 and v not in seen:
            seen.add(v)
            todo.append(v)
assert len(seen) == N

# Exhaust all cuts, representing each unordered cut by its smaller side.
min_cut = N * 8
minimizers = []
for mask in range(1, 1 << N):
    if mask.bit_count() > N // 2:
        continue
    bits = mask
    degree_sum = 0
    twice_internal = 0
    while bits:
        bit = bits & -bits
        u = bit.bit_length() - 1
        bits ^= bit
        degree_sum += degree[u]
        twice_internal += (adj[u] & mask).bit_count()
    cut = degree_sum - twice_internal
    if cut < min_cut:
        min_cut = cut
        minimizers = [mask]
    elif cut == min_cut:
        minimizers.append(mask)
assert min_cut == 2
assert minimizers == [sum(1 << i for i in range(9))]

# The exact rooted/root-free shore profiles.
A = next((x for x in profiles(9, 6, 2, 9)
          if x.bs == (1, 1, 0, 0, 0, 0, 0, 0)
          and x.flags == (0, 0, 1, 1, 1, 1, 1, 1)), None)
B = next((x for x in profiles(13, 0, 2, 9)
          if x.bs == (1, 1) + (0,) * 11
          and x.flags == (0,) * 13), None)
assert A is not None, "profile generator omits the rooted order-9 shore"
assert B is not None, "profile generator omits the root-free order-13 shore"
bound = pair(A, B)
assert bound is not None
target = cap_target(22, 6)
assert bound < target, ("order-9/13 pair not closed", bound, target)

print("PASS: explicit simple order-22 cap has minimum cut 2 and a 9|13 shore.")
print("A core: K8; root degree 6; A port incidences (1,1).")
print("B core: complement degree sequence (5,5,4^11); B port incidences (1,1).")
print("Two-port upper bound:", bound)
print("Target:", target)
print("Strict margin:", target - bound)
rows = two_cut_certificate()
print("PASS: extended all-order-22 two-cut profile census", rows)
