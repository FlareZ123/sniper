"""Exhaustive k=5 check of the fragile four-junction profile example."""
from itertools import combinations

k = 5
r = 3  # ceil(k/2)
n = 4 + 4*r
edges = []
for j in range(4):
    nxt = (j + 1) % 4
    for q in range(r):
        x = 4 + j*r + q
        edges.extend(((j, x), (x, nxt)))
W = {0, 1, 2}
groups = [{0}, {1}, {2}]

adj = [set() for _ in range(n)]
for u, v in edges:
    adj[u].add(v)
    adj[v].add(u)

def components(deleted):
    left = set(range(n)) - set(deleted)
    out = []
    while left:
        stack = [left.pop()]
        comp = set(stack)
        while stack:
            u = stack.pop()
            new = adj[u] & left
            left -= new
            comp |= new
            stack.extend(new)
        out.append(comp)
    return out

# New E profile: after h<p deletions, some component meets W and p-h groups.
profile_cases = 0
for h in range(3):
    for Ht in combinations(range(n), h):
        comps = components(set(Ht))
        assert any(c & W and sum(bool(c & g) for g in groups) >= 3-h for c in comps)
        profile_cases += 1

# Every cut splitting W has at least two bundles crossing, each of size r.
min_split_cut = 10**9
for mask in range(1, (1 << n)-1):
    S = {v for v in range(n) if (mask >> v) & 1}
    if S & W and W-S:
        cut = sum((u in S) != (v in S) for u, v in edges)
        min_split_cut = min(min_split_cut, cut)
assert min_split_cut >= k

# Old E: any k-edge-inseparable W' of size >=3 cannot contain a degree-2
# intermediate vertex, since isolating it costs two edges. Thus W' is a
# subset of the four junctions. Every such W' of size >=3 fails the old
# deletion-connected condition.
for Wp_tuple in combinations(range(4), 3):
    Wp = set(Wp_tuple)
    assert any(not any((Wp-set(Ht)) <= c for c in components(set(Ht)))
               for Ht in combinations(range(n), 2))
Wp_all = set(range(4))
assert any(not any((Wp_all-set(Ht)) <= c for c in components(set(Ht)))
           for Ht in combinations(range(n), 2))

# Old M: exhaustively check every W' of size >=2p-1=5. None survives every
# deletion of fewer than p=3 vertices in a single component.
old_M_candidates = 0
for mask in range(1, 1 << n):
    Wp = {v for v in range(n) if (mask >> v) & 1}
    if len(Wp) < 5:
        continue
    good = True
    for h in range(3):
        for Ht in combinations(range(n), h):
            rem = Wp - set(Ht)
            if rem and not any(rem <= c for c in components(set(Ht))):
                good = False
                break
        if not good:
            break
    old_M_candidates += good
assert old_M_candidates == 0

print(f"PASS: profile deletions={profile_cases}; minimum W-splitting cut={min_split_cut}; "
      f"old E has no witness; old M candidates={old_M_candidates}")
