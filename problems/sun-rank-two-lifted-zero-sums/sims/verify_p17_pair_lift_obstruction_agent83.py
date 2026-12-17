from itertools import combinations
p = 17
X = [
    (0,16),(16,3),(10,7),(9,7),(1,9),(15,9),(15,5),
    (4,7),(10,11),(8,5),(9,9),(0,5),(0,11),(7,7),
    (16,7),(14,7),(2,7),(8,7),(3,9),(1,7),(11,11),
]
assert len(X) == len(set(X)) == 21 and (0,0) not in X

RIGIDITY = [
 (1,2,3,4,5),(0,2,3,4,5),(0,1,3,4,5),(0,1,2,4,5),(0,1,2,3,5),(0,1,2,3,4),
 (0,1,3,4,8),(0,1,2,4,18),(0,1,2,5,11),(0,1,3,4,12),(0,1,2,5,19),
 (0,1,2,5,8),(0,1,2,3,14),(0,1,2,5,18),(0,1,2,3,12),(0,1,2,8,19),
 (0,1,3,5,10),(0,1,2,8,13),(0,1,2,4,7),(0,1,2,5,10),(0,1,3,5,11),
]
assert len(RIGIDITY) == 21
for i, others in enumerate(RIGIDITY):
    assert len(others) == 5 and len(set(others)) == 5 and i not in others
    assert all(0 <= j < 21 for j in others)
    assert tuple(sum(X[j][k] for j in (i,) + others) % p for k in (0,1)) == (0,0)

ROWS = [
 (1,19,0,12,14,16,1),(11,11,0,12,3,0,1),(3,9,1,4,14,0,0),
 (3,17,2,13,3,0,0),(14,19,2,13,13,0,0),(5,16,4,14,1,0,0),
 (10,17,4,14,1,0,0),(11,12,4,14,7,1,0),(15,18,4,14,1,0,0),
 (10,10,5,18,8,0,0),(12,19,5,18,10,1,0),(11,19,2,9,14,1,0),
 (4,11,2,17,7,1,0),(14,16,2,17,14,0,0),(16,16,13,15,1,1,0),
]
COMPS = [
 (2,3,6,11),(1,2,3,14),(0,2,7,18),(0,1,5,18),(0,1,5,18),
 (0,1,3,10),(0,1,8,9),(0,1,3,10),(0,1,3,10),(0,1,2,13),
 (0,1,2,13),(0,3,7,18),(0,1,8,13),(0,1,8,13),(0,1,7,8),
]
weights = []
A = [0] * 21
bx = by = 0
for (i,j,k,l,w,rx,ry), C in zip(ROWS, COMPS):
    assert len(C) == 4 and len(set(C)) == 4 and not (set(C) & {i,j,k,l})
    for pair in ((i,j),(k,l)):
        ids = pair + C
        assert len(ids) == 6
        assert sum(X[t][0] for t in ids) % p == 0
        assert sum(X[t][1] for t in ids) % p == 0
    x1, x2 = X[i][0] + X[j][0], X[k][0] + X[l][0]
    y1, y2 = X[i][1] + X[j][1], X[k][1] + X[l][1]
    assert (x1-x2) % p == 0 and (y1-y2) % p == 0
    assert (-(x1-x2)//p) % p == rx and (-(y1-y2)//p) % p == ry
    for t in range(21):
        A[t] += w * ((t == i) + (t == j) - (t == k) - (t == l))
    bx += w * rx
    by += w * ry
    weights.append(w)
assert [z % p for z in A] == [0] * 21
assert (bx % p, by % p) == (8,0)
assert weights == [14,3,14,3,13,1,1,7,1,8,10,14,7,14,1]

groups = {}
for i in range(21):
    for j in range(i,21):
        groups.setdefault(((X[i][0]+X[j][0])%p,(X[i][1]+X[j][1])%p),[]).append((i,j))
allrows = []
for _, pairs in sorted(groups.items()):
    if len(pairs) > 1:
        k,l = pairs[0]
        for i,j in pairs[1:]:
            allrows.append((i,j,k,l))
assert len(allrows) == 117
assert all((i,j,k,l) in allrows for i,j,k,l,*_ in ROWS)

# All 18 projective directions: 17 slope projections and the vertical y projection.
stats = []
for d in range(18):
    proj = (lambda x,y,d=d: (x-d*y) % p) if d < 17 else (lambda x,y: y)
    bins = [sum(proj(*z) == t for z in X) for t in range(p)]
    gains = []
    for t,k in enumerate(bins):
        for _ in range(3):
            v = k if t == 0 else k-1
            while v > 0:
                gains.append(v)
                v -= 2
    energy = sum((k + (t == 0)) * (k + (t == 0) - 1) // 2 for t,k in enumerate(bins))
    stats.append((d,max(bins),bins[0],sum(sorted(gains,reverse=True)[:6]),energy))
max_line = max(z[1] for z in stats)
max_origin = max(z[2] for z in stats)
max_top6 = max(z[3] for z in stats)
max_pair_energy = max(z[4] for z in stats)
assert stats[-1] == (17,9,0,42,48)
assert (max_line,max_origin,max_top6,max_pair_energy) == (9,3,42,48)

restricted = {}
for h in (5,6):
    restricted[h] = {
        (sum(X[i][0] for i in ids) % p, sum(X[i][1] for i in ids) % p)
        for ids in combinations(range(len(X)),h)
    }
assert len(restricted[5]) == 276 and (0,0) not in restricted[5]
assert len(restricted[6]) == 289 and (0,0) in restricted[6]

base = set(X)
stabilizer = []
orbit = set()
for a in range(p):
    for b in range(p):
        for c in range(p):
            for d in range(p):
                if (a*d-b*c) % p == 0:
                    continue
                image = tuple(sorted(((a*x+b*y)%p,(c*x+d*y)%p) for x,y in X))
                orbit.add(image)
                if set(image) == base:
                    stabilizer.append((a,b,c,d))
assert stabilizer == [(1,0,0,1)]
assert len(orbit) == (p*p-1)*(p*p-p) == 78336

print({
    "support_types":len(X), "rigid_types":len(RIGIDITY),
    "max_affine_line_support":max_line, "max_origin_line_support":max_origin,
    "max_top_six_gain":max_top6, "max_directional_pair_energy_with_origin":max_pair_energy,
    "restricted_5_sumset":len(restricted[5]), "restricted_6_sumset":len(restricted[6]),
    "pair_collision_equations":len(allrows), "weighted_carry_residual":(bx%p,by%p),
    "rigidity_witnesses":len(RIGIDITY), "shared_complements":len(COMPS),
    "GL2_17_stabilizer_order":len(stabilizer), "GL2_17_orbit":len(orbit),
})
