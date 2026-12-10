from itertools import combinations, permutations
from collections import Counter

I = 33825

def ev(a, v):
    x = 0
    for i in range(4):
        if (v >> i) & 1:
            x ^= (a >> (4*i)) & 15
    return x

def mul(a, b):
    c = 0
    for i in range(4):
        c |= ev(a, (b >> (4*i)) & 15) << (4*i)
    return c

def tr(a):
    r = 0
    for i in range(4):
        for j in range(4):
            if (a >> (4*i+j)) & 1:
                r |= 1 << (4*j+i)
    return r

def inv(a):
    cols = []
    for i in range(4):
        target = 1 << i
        xs = [x for x in range(16) if ev(a, x) == target]
        assert len(xs) == 1
        cols.append(xs[0])
    return sum(x << (4*i) for i, x in enumerate(cols))

def invertible(M):
    return len({ev(M, x) for x in range(16)}) == 16

# Exact surviving quotient pencil and its dual from Agent 45's frozen census.
Vbasis = [33825, 4699, 9189, 19506]
V = [0] * 16
for mask in range(16):
    V[mask] = ((Vbasis[0] if mask & 1 else 0)
               ^ (Vbasis[1] if mask & 2 else 0)
               ^ (Vbasis[2] if mask & 4 else 0)
               ^ (Vbasis[3] if mask & 8 else 0))
a, b, c = 55880, 42948, 19506

assert all(invertible(V[mask]) for mask in range(1, 16))
assert all(invertible((I if mask & 1 else 0)
                      ^ (a if mask & 2 else 0)
                      ^ (b if mask & 4 else 0)
                      ^ (c if mask & 8 else 0))
           for mask in range(1, 16))
assert (tr(V[1]) ^ mul(tr(V[2]), a)
        ^ mul(tr(V[4]), b) ^ mul(tr(V[8]), c)) == 0

cat = inv(tr(c))
da, db = mul(cat, tr(a)), mul(cat, tr(b))

# Enumerate the 35 two-spaces of F_2^4, with the same canonical bases
# as the C++ checker: the two least nonzero vectors in each Fano triple.
plane_masks = set()
for p in range(1, 16):
    for s in range(p+1, 16):
        plane_masks.add((1 << p) | (1 << s) | (1 << (p ^ s)))
planes = []
for mask in sorted(plane_masks):
    p = (mask & -mask).bit_length() - 1
    rest = mask ^ (1 << p)
    s = (rest & -rest).bit_length() - 1
    planes.append((p, s, p ^ s, mul(V[s], inv(V[p])))
assert len(planes) == 35

weights = [0] * 256
incidence = [0] * 35
for x in range(1, 256):
    u, v = x & 15, x >> 4
    w = ev(da, u) ^ ev(db, v)
    f = [0] * 16
    for p in range(16):
        f[p] = ((u if p & 2 else 0)
                ^ (v if p & 4 else 0)
                ^ (w if p & 8 else 0))
    for j, (p, s, _, R) in enumerate(planes):
        if ev(R, f[p]) == f[s]:
            weights[x] += 1
            incidence[j] += 1
    assert weights[x] <= 5

assert incidence == [15] * 35, incidence
assert sum(weights[1:]) == 525
assert sum(sorted(weights[1:])[:105]) == 75
assert Counter(weights[1:]) == Counter({0: 30, 1: 75, 3: 150})
print("weight distribution:", dict(sorted(Counter(weights[1:]).items())))
print("sum of all weights:", sum(weights[1:]),
      "minimum 105-point sum:", sum(sorted(weights[1:])[:105]))

# Enumerate all 4-subspaces of F_2^8 in unique reduced-echelon form.
holes, singles, mixed = [], [], []
visited = 0

def rec(depth, prev, combos):
    global visited
    if depth == 4:
        visited += 1
        hist = Counter(weights[x] for x in combos if x)
        total = sum(k*v for k, v in hist.items())
        if total <= 15:
            sub = frozenset(x for x in combos if x)
            if hist[0] == 15:
                holes.append(sub)
            elif hist[1] == 15:
                singles.append(sub)
            else:
                assert hist == Counter({0: 8, 1: 3, 3: 4}), hist
                mixed.append(sub)
        return
    for p in range(prev+1, 4+depth+1):
        if any((x >> p) & 1 for x in combos):
            continue
        for tail in range(1 << (7-p)):
            v = (1 << p) | (tail << (p+1))
            new = combos + [x ^ v for x in combos]
            rec(depth+1, p, new)

rec(0, -1, [0])
assert visited == 200787, visited
assert (len(holes), len(singles), len(mixed)) == (2, 10, 300)
print("4-subspaces:", visited, "admissible:",
      len(holes)+len(singles)+len(mixed),
      "types:", len(holes), len(singles), len(mixed))

# The two hole spaces are complementary; every single space is a graph
# of an invertible map between them.
def basis_of(S):
    out, span = [], {0}
    for x in sorted(S):
        if x not in span:
            out.append(x)
            span |= {z ^ x for z in list(span)}
    assert len(out) == 4
    return out

h0, h1 = holes
assert not (h0 & h1)
B0, B1 = basis_of(h0), basis_of(h1)
coords = {}
for u in range(16):
    for v in range(16):
        z = 0
        for i in range(4):
            if u >> i & 1:
                z ^= B0[i]
            if v >> i & 1:
                z ^= B1[i]
        assert z not in coords
        coords[z] = (u, v)
assert len(coords) == 256
for z in range(1, 256):
    assert (weights[z] == 0) == (coords[z][0] == 0 or coords[z][1] == 0)

def map_from_single(S):
    cols = []
    for i in range(4):
        u = 1 << i
        matches = [coords[z][1] for z in S if coords[z][0] == u]
        assert len(matches) == 1, (i, matches)
        cols.append(matches[0])
    M = sum(x << (4*i) for i, x in enumerate(cols))
    assert invertible(M)
    for z in S:
        u, v = coords[z]
        assert ev(M, u) == v
    return M

graphs = [map_from_single(S) for S in singles]
assert len(set(graphs)) == 10

disjoint_sets = []
for ix in combinations(range(10), 5):
    Ms = [graphs[i] for i in ix]
    if all(invertible(Ms[i] ^ Ms[j])
           for i in range(5) for j in range(i)):
        disjoint_sets.append(tuple(sorted(Ms)))
assert len(disjoint_sets) == 2, len(disjoint_sets)
print("five-graph disjoint sets:", [list(s) for s in disjoint_sets])

solutions, ordered = 0, 0
for S in disjoint_sets:
    for perm in permutations(S):
        ordered += 1
        m0, m1, m2, m3, m4 = perm
        m0i = inv(m0)
        r1, r2 = mul(m0i, m1), mul(m0i, m2)
        bi = r1 ^ r2
        if not invertible(bi):
            continue
        B = inv(bi)
        A = mul(B, r1)
        if not invertible(B ^ I):
            continue
        ci = inv(B ^ I)
        if (mul(ci, A) == mul(m0i, m3)
                and mul(ci, A ^ I) == mul(m0i, m4)):
            solutions += 1

assert ordered == 240
assert solutions == 0
print("ordered graph tuples:", ordered, "top-pencil solutions:", solutions)
print("PASS: independent Python replay of surviving-quotient Fano obstruction")
