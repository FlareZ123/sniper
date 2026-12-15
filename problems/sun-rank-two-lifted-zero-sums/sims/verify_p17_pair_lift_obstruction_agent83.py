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
print({
    "support_types":len(X), "max_affine_line":max_line,
    "max_origin_line":max_origin, "max_top_six_gain":max_top6,
    "max_directional_pair_energy_with_origin":max_pair_energy,
    "restricted_5_sumset":len(restricted[5]),
    "restricted_6_sumset":len(restricted[6]),
    "pair_collision_equations":len(rows),
    "lift_contradiction_mod_17":rhs,
    "witness_equations":len(witness),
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
