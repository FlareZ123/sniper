"""Independent direct colored colex shadow and literal graph witness replay."""
from itertools import combinations
from math import comb
from functools import lru_cache

@lru_cache(None)
def shadows(k, mmax):
    # 128 is more than enough for all requested colex prefixes; extend until
    # enough faces have been seen. Colex key is reversed increasing tuple.
    faces = []
    last = 0
    while len(faces) < mmax:
        last += 1
        for rest in combinations(range(1, last), k - 1):
            v = (*rest, last)
            if len({x % 5 for x in v}) == k:
                faces.append(v)
    faces.sort(key=lambda v: v[::-1])
    sets = {j: set() for j in range(2, k)}
    tab = {j: [0] for j in sets}
    for v in faces[:mmax]:
        for j in sets:
            sets[j].update(combinations(v, j))
            tab[j].append(len(sets[j]))
    return tab

S5 = shadows(5, 600)
S4 = shadows(4, 1200)
assert S5[2][600] == 138

def candidates(N, d0):
    # Necessary inequalities with n <= N; no graph enumeration or floating point.
    out = []
    for p in range(1, 600):
        for d in range(d0, 130):
            q = 2*p-d
            if q <= 0 or S5[4][p] > q: continue
            if max(S5[2][p], S4[2][q])+d+3 > 2*N: continue
            if max(S5[3][p], S4[3][q])+2*d+2 > N+p: continue
            out.append((p,d))
    return out

assert candidates(64, 0) == []
assert candidates(66, 1) == [(p,1) for p in range(386,393)]
assert S4[2][771] == 128
upper = [max(q for q in range(1201) if S4[2][q] <= 128-d) for d in range(1,15)]
assert upper == [756,729,708,692,680,668,660,655,652,649,648,648,648,621]
assert S4[2][514] > 104

def literal_counts(sizes, delete, extra, n):
    parts = []
    start = 0
    for s in sizes:
        parts.append(range(start,start+s)); start += s
    edges = {(u,v) for P,Q in combinations(parts,2) for u in P for v in Q}
    if delete is not None: edges.remove(delete)
    side = 8 if extra == 60 else 9
    edges.update(list((u,v) for u in range(start,start+side)
                      for v in range(start+side,start+2*side))[:extra])
    active = sorted(set(x for uv in edges for x in uv))
    def clique_count(k):
        return sum(all(uv in edges for uv in combinations(s,2)) for s in combinations(active,k))
    counts = [1,n,len(edges)] + [clique_count(k) for k in range(3,7)]
    assert counts[-1] == 0
    return counts[:-1]

assert literal_counts((2,2,3,3,3), None, 60, 65) == [1,65,127,171,216,108]
assert literal_counts((2,2,3,3,4), (4,10), 75, 79) == [1,79,151,201,260,132]
print('PASS: direct colored colex shadows, 2 rectangle ranges, 14 upper bounds, 2 literal graph witnesses')

# New exact nonunimodality frontier; direct shadows and literal witness.
assert S5[2][577] == 133
assert all(S5[2][p] + S5[3][p] > p + 1 for p in range(1,577))
assert all(S5[4][p] >= p for p in range(1,128))
assert [p for p in range(1,256) if S5[4][p] < 2*p and S5[4][p] <= p+128] == [132]
assert S5[4][132] == 260

def multipartite(start, sizes):
    groups = []
    for size in sizes:
        groups.append(range(start,start+size)); start += size
    return {(u,v) for P,Q in combinations(groups,2) for u in P for v in Q}

edges = multipartite(0,(2,2,3,3,4)); edges.remove((4,10))
edges |= multipartite(14,(1,3,17))
edges |= set(sorted(multipartite(35,(10,11)))[:106])
adj = [set() for _ in range(130)]
for u,v in edges: adj[u].add(v)
counts = [1,0,0,0,0,0,0]
def count_all(S,k):
    for v in sorted(S):
        counts[k] += 1
        if k<6: count_all(S & adj[v], k+1)
count_all(set(range(130)),1)
assert counts == [1,130,253,252,260,132,0]
assert counts[2] > counts[3] < counts[4]
print('PASS: sharp n=130 nonunimodality, unique extremal polynomial, literal adjacency witness')
