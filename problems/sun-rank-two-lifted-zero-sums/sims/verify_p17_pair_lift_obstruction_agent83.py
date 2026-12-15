#!/usr/bin/env python3
"""Exact p=17 pair-lift obstruction for one locally admissible 21-type profile."""
from itertools import combinations

p = 17
X = [
    (0,16),(16,3),(10,7),(9,7),(1,9),(15,9),(15,5),
    (4,7),(10,11),(8,5),(9,9),(0,5),(0,11),(7,7),
    (16,7),(14,7),(2,7),(8,7),(3,9),(1,7),(11,11),
]
assert len(X) == len(set(X)) == 21 and (0,0) not in X

# Each type is partially used by a six-term zero-residue pattern, hence rigid.
RIGIDITY_OTHERS = [
 (1,2,3,4,5),(0,2,3,4,5),(0,1,3,4,5),(0,1,2,4,5),(0,1,2,3,5),(0,1,2,3,4),
 (0,1,3,4,8),(0,1,2,4,18),(0,1,2,5,11),(0,1,3,4,12),(0,1,2,5,19),
 (0,1,2,5,8),(0,1,2,3,14),(0,1,2,5,18),(0,1,2,3,12),(0,1,2,8,19),
 (0,1,3,5,10),(0,1,2,8,13),(0,1,2,4,7),(0,1,2,5,10),(0,1,3,5,11),
]
assert len(RIGIDITY_OTHERS) == 21
for i, others in enumerate(RIGIDITY_OTHERS):
    assert len(others) == len(set(others)) == 5 and i not in others
    assert (X[i][0] + sum(X[j][0] for j in others)) % p == 0
    assert (X[i][1] + sum(X[j][1] for j in others)) % p == 0

def proj(d, point):
    x,y = point
    return x if d == 17 else (x-d*y) % p

max_line = max_origin = max_top6 = max_pair_energy = 0
for d in range(18):
    bins = [sum(proj(d,z) == t for z in X) for t in range(p)]
    max_line = max(max_line, max(bins))
    max_origin = max(max_origin, bins[0])
    gains = []
    for t,k in enumerate(bins):
        for _ in range(3):  # three copies of each support type
            v = k if t == 0 else k-1
            while v > 0:
                gains.append(v)
                v -= 2
    max_top6 = max(max_top6, sum(sorted(gains, reverse=True)[:6]))
    max_pair_energy = max(max_pair_energy, sum(
        (k + (t == 0)) * (k + (t == 0) - 1) // 2
        for t,k in enumerate(bins)
    ))
assert (max_line, max_origin, max_top6) == (4,3,15)
assert max_pair_energy <= 23

restricted = {}
for h in (5,6):
    restricted[h] = {
        (sum(X[i][0] for i in ids) % p, sum(X[i][1] for i in ids) % p)
        for ids in combinations(range(len(X)), h)
    }
assert len(restricted[5]) == 276 and (0,0) not in restricted[5]
assert len(restricted[6]) == 289 and (0,0) in restricted[6]

# For each pair-sum collision (i,j) ~ (k,l), a lift
# (x_i,y_i)+17(t_i,u_i) modulo 17^2 must satisfy
# t_i+t_j-t_k-t_l = -(x_i+x_j-x_k-x_l)/17 mod 17.
groups = {}
for i in range(len(X)):
    for j in range(i,len(X)):
        s = ((X[i][0]+X[j][0])%p, (X[i][1]+X[j][1])%p)
        groups.setdefault(s,[]).append((i,j))
rows = []
for s,pairs in sorted(groups.items()):
    if len(pairs) < 2:
        continue
    k,l = pairs[0]
    for i,j in pairs[1:]:
        a = [0]*len(X)
        a[i] += 1; a[j] += 1; a[k] -= 1; a[l] -= 1
        dx = X[i][0]+X[j][0]-X[k][0]-X[l][0]
        dy = X[i][1]+X[j][1]-X[k][1]-X[l][1]
        assert dx % p == dy % p == 0
        rows.append((tuple(v%p for v in a), (-dx//p)%p, (-dy//p)%p,
                     (s,(i,j),(k,l))))

def contradiction(coord):
    # [A | b | I] row reduction; last block records the exact witness.
    mat = []
    for i,(a,bx,by,_) in enumerate(rows):
        mat.append(list(a)+[bx if coord == 0 else by]+
                   [int(i == j) for j in range(len(rows))])
    r = 0
    for c in range(len(X)):
        k = next((k for k in range(r,len(mat)) if mat[k][c]),None)
        if k is None:
            continue
        mat[r],mat[k] = mat[k],mat[r]
        inv = pow(mat[r][c],-1,p)
        mat[r] = [v*inv%p for v in mat[r]]
        for k in range(len(mat)):
            if k != r and mat[k][c]:
                z = mat[k][c]
                mat[k] = [(a-z*b)%p for a,b in zip(mat[k],mat[r])]
        r += 1
    for row in mat:
        if not any(row[:len(X)]) and row[len(X)]:
            witness = [(i,c) for i,c in enumerate(row[len(X)+1:]) if c]
            for c in range(len(X)):
                assert sum(w*rows[i][0][c] for i,w in witness)%p == 0
            rhs = sum(w*(rows[i][1] if coord == 0 else rows[i][2])
                      for i,w in witness)%p
            assert rhs == row[len(X)]
            return rhs,witness
    return None

rhs,witness = contradiction(0)
assert rhs == 8 and len(witness) == 15

# The selected collision equations each come from two short six-term patterns
# sharing a four-type complement; this makes pair-sum lift equality a consequence
# of short-badness once the swap-rigidity lemma is applied.
COMPLEMENTS = [
 (2,3,6,11),(1,2,3,14),(0,2,7,18),(0,1,5,18),(0,1,5,18),
 (0,1,3,10),(0,1,8,9),(0,1,3,10),(0,1,3,10),(0,1,2,13),
 (0,1,2,13),(0,3,7,18),(0,1,8,13),(0,1,8,13),(0,1,7,8),
]
EXPECTED = [
 ((0,10),(1,19),(0,12),14),((0,10),(11,11),(0,12),3),
 ((0,12),(3,9),(1,4),14),((0,14),(3,17),(2,13),3),
 ((0,14),(14,19),(2,13),13),((0,16),(5,16),(4,14),1),
 ((0,16),(10,17),(4,14),1),((0,16),(11,12),(4,14),7),
 ((0,16),(15,18),(4,14),1),((1,1),(10,10),(5,18),8),
 ((1,1),(12,19),(5,18),10),((1,12),(11,19),(2,9),14),
 ((1,14),(4,11),(2,17),7),((1,14),(14,16),(2,17),14),
 ((4,14),(16,16),(13,15),1),
]
assert len(witness) == len(COMPLEMENTS) == len(EXPECTED)
for (row_index, weight), comp, expected in zip(witness, COMPLEMENTS, EXPECTED):
    s, pair, ref = rows[row_index][3]
    assert (s, pair, ref, weight) == expected
    assert len(comp) == len(set(comp)) == 4
    assert set(comp).isdisjoint(set(pair + ref))
    for a,b in (pair, ref):
        assert (X[a][0] + X[b][0] + sum(X[q][0] for q in comp)) % p == 0
        assert (X[a][1] + X[b][1] + sum(X[q][1] for q in comp)) % p == 0
print({
    "support_types":len(X), "rigid_types":len(RIGIDITY_OTHERS), "max_affine_line":max_line,
    "max_origin_line":max_origin, "max_top_six_gain":max_top6,
    "max_directional_pair_energy_with_origin":max_pair_energy,
    "restricted_5_sumset":len(restricted[5]),
    "restricted_6_sumset":len(restricted[6]),
    "pair_collision_equations":len(rows),
    "lift_contradiction_mod_17":rhs,
    "witness_equations":len(witness), "shared_complements":len(COMPLEMENTS),
})


# Exact linear-orbit extension: GL(2,17) acts freely on X.
base = set(X)
stabilizer = []
orbit = set()
for a in range(p):
    for b in range(p):
        for c in range(p):
            for d in range(p):
                if (a*d-b*c) % p == 0:
                    continue
                image = tuple(sorted(((a*x+b*y) % p, (c*x+d*y) % p) for x,y in X))
                orbit.add(image)
                if set(image) == base:
                    stabilizer.append((a,b,c,d))
assert stabilizer == [(1,0,0,1)]
assert len(orbit) == (p*p-1)*(p*p-p) == 78336
print({"GL2_17_order":78336,"stabilizer_order":len(stabilizer),"distinct_orbit_supports":len(orbit)})

# Redundant six-term rigidity witnesses and exact Freiman-2 relation rank.
zero_six = [ids for ids in combinations(range(len(X)), 6)
            if sum(X[i][0] for i in ids) % p == 0
            and sum(X[i][1] for i in ids) % p == 0]
rigidity_counts = [sum(i in ids for ids in zero_six) for i in range(len(X))]
assert len(zero_six) == 172 and min(rigidity_counts) == 17 and max(rigidity_counts) == 155

def det_mod17(matrix):
    a = [[v % p for v in row] for row in matrix]
    n = len(a)
    det = 1
    for col in range(n):
        pivot = next((r for r in range(col, n) if a[r][col]), None)
        if pivot is None:
            return 0
        if pivot != col:
            a[col], a[pivot] = a[pivot], a[col]
            det = -det
        value = a[col][col]
        det = det * value % p
        inv = pow(value, -1, p)
        a[col] = [v * inv % p for v in a[col]]
        for r in range(col + 1, n):
            q = a[r][col]
            if q:
                a[r] = [(u - q*v) % p for u,v in zip(a[r], a[col])]
    return det % p

MINOR_ROWS = [0,1,4,2,3,7,6,19,11,9,8,10,13,14,15,12,17,20]
minor = [[rows[r][0][c] for c in range(18)] for r in MINOR_ROWS]
assert det_mod17(minor) == 5
for vector in ([1] * 21, [z[0] for z in X], [z[1] for z in X]):
    assert all(sum(a*b for a,b in zip(row[0], vector)) % p == 0 for row in rows)
assert det_mod17([[1, X[i][0], X[i][1]] for i in (0,1,2)]) == 3
print({"six_term_zero_sum_subsets":len(zero_six),"min_witnesses_per_type":min(rigidity_counts),"max_witnesses_per_type":max(rigidity_counts),"freiman_relation_rank":18,"freiman_kernel_basis":"1,x,y","rank_minor_det_mod_17":5})
