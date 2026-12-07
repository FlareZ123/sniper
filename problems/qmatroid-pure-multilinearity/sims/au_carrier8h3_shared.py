#!/usr/bin/env python3
"""Exact GF(8) shared-plane obstruction for a (3,1) primary head.

All field arithmetic uses F_2[X]/(X^3+X+1). Integers encode
coefficient vectors in little-endian 3-bit chunks. No random search.
See unequal-primary-cubic-carrier-agent15.md for the mathematical reduction.
"""
from itertools import product
from collections import Counter

Q = 8
ALPHA = 2
MUL = [[0] * Q for _ in range(Q)]
for a, b in product(range(Q), repeat=2):
    x, y, z = a, b, 0
    while y:
        if y & 1:
            z ^= x
        y >>= 1
        x <<= 1
        if x & 8:
            x ^= 11
    MUL[a][b] = z
INV = [0] + [next(b for b in range(1, Q) if MUL[a][b] == 1) for a in range(1, Q)]
DELTA, GAMMA = INV[ALPHA], INV[ALPHA ^ 1]
C = MUL[ALPHA][GAMMA]
H = (0, DELTA, GAMMA, DELTA ^ GAMMA)
assert (DELTA, GAMMA, C) == (5, 6, 7)


def sc(a, v):
    return tuple(MUL[a][x] for x in v)


def add(x, y):
    return tuple(a ^ b for a, b in zip(x, y))


def proj(v):
    p = next((x for x in v if x), 0)
    return sc(INV[p], v) if p else v


def pack(v):
    return sum(x << (3 * i) for i, x in enumerate(v))


def mat(t, w):
    return pack(tuple(MUL[a][b] for b in w for a in t))


def wA(w):
    return tuple(MUL[ALPHA][w[i]] ^ (w[i-1] if i else 0) for i in range(len(w)))


def step(w, z):
    x, a, b = w
    return x, a ^ MUL[z][x], b ^ MUL[z][a] ^ MUL[MUL[z][z]][x]


def poly_mul(p, q):
    z = [0] * 4
    for i in range(4):
        for j in range(4-i):
            z[i+j] ^= MUL[p[i]][q[j]]
    return tuple(z)


def power(z, n):
    p = (1, 0, 0, 0)
    for _ in range(n):
        p = poly_mul(p, (1, z, 0, 0))
    return p


F, ROWS = [], []
for i, j in product(range(4), repeat=2):
    w = (1, 0, 0)
    for _ in range(i):
        w = step(w, DELTA)
    for _ in range(j):
        w = step(w, GAMMA)
    ROWS.append(w)
    F.append(poly_mul(power(1, i), power(C, j)))
assert len(set(ROWS)) == 16


def span(gs):
    s = {0}
    for g in gs:
        s |= {x ^ g for x in s}
    return s


def rank(gs):
    basis = {}
    for x in gs:
        while x:
            j = x.bit_length() - 1
            if j in basis:
                x ^= basis[j]
            else:
                basis[j] = x
                break
    return len(basis)


# Universal identities: row (0,1,a) paired with column v2+s*v3.
EXTRAS = [(4, 0, 0x10526), (2, 7, 0x41498),
          (7, 6, 0x1001563), (1, 1, 0x10504dd)]
G = [mat(t, r) for t, w in zip(F, ROWS) for r in (w, wA(w))]
for a, s, mask in EXTRAS:
    x = 0
    for i, g in enumerate(G):
        if mask >> i & 1:
            x ^= g
    assert x == mat((0, 0, 1, s), (0, 1, a))
# If v3=0 or v2/v3 outside the four listed coefficients, the four
# nonzero extra tensors on four distinct row directions have one
# projective column, impossible. For each of the four remaining ratios
# the upper unit labels already collide (v0,v1,v3 independent).
for lam in (0, 7, 6, 1):
    ts = [(co[0], co[1], MUL[lam][co[2]] ^ co[3]) for co in F]
    assert len(set(map(proj, ts))) == 13

# Check that translating the first upper orbit covers both lower cosets.
seen = set()
reps = []
for a, b in product(range(8), repeat=2):
    if (1, a, b) in seen:
        continue
    reps.append((a, b))
    seen.update((1, a ^ w[1], b ^ w[2] ^ MUL[a][w[1]]) for w in ROWS)
assert len(seen) == 64 and reps == [(0, 0), (0, 1), (1, 0), (1, 1)]

# Enumerate lower length-two labels in a common K^2 plane. The first
# orbit is normalized to (1,u); the second is t+u*v, u in H.
SC = [[MUL[a][v & 7] | (MUL[a][v >> 3] << 3) for v in range(64)] for a in range(8)]
PROJ = [0] + [SC[INV[(v & 7) or (v >> 3)]][v] for v in range(1, 64)]


def pair(x, y):
    return x | (y << 6)


RR = {pair(x, SC[a][x]): a for x in range(1, 64) for a in range(8)}
RR.update({pair(0, y): 8 for y in range(1, 64)})


def gens(a, t, v):
    g = []
    for u in H:
        x, b = t ^ SC[u][v], a ^ u
        g.extend([pair(x, SC[b][x]), pair(SC[ALPHA][x], SC[MUL[ALPHA][b] ^ 1][x])])
    return g


def prescribed(g):
    return set(g) | {g[i] ^ g[i+1] for i in range(0, len(g), 2)}


G0 = gens(0, 1, 8)
E0 = prescribed(G0)
P0 = {PROJ[1 ^ SC[u][8]] for u in H}
lower_counts = Counter()
lowers = []
for t, v in product(range(1, 64), repeat=2):
    if PROJ[t] == PROJ[v]:
        continue
    p = {PROJ[t ^ SC[u][v]] for u in H}
    if p & P0:
        lower_counts['collision'] += 1
        continue
    g = G0 + gens(1, t, v)
    s, e = span(g), prescribed(g)
    if any(m in RR and RR[m] != 8 and m not in e for m in s):
        lower_counts['forbidden unit'] += 1
        continue
    soc = [m >> 6 for m in s if RR.get(m) == 8]
    if any(PROJ[y] in p | P0 for y in soc):
        lower_counts['socle column collision'] += 1
        continue
    if soc:
        ws = [soc[0], SC[DELTA][soc[0]], SC[GAMMA][soc[0]]]
        if not any(all(y in (w, SC[ALPHA][w], SC[ALPHA ^ 1][w]) for y in soc) for w in ws):
            lower_counts['socle triple'] += 1
            continue
    else:
        ws = [0]  # possible outside the common plane; not rejected here
    valid = []
    for w in ws:
        if w and PROJ[w] in p | P0:
            continue
        g2 = g + ([pair(0, w), pair(0, SC[ALPHA][w])] if w else [])
        s2, e2 = span(g2), e | ({pair(0,w), pair(0,SC[ALPHA][w]), pair(0,SC[ALPHA ^ 1][w])} if w else set())
        if not any(m in RR and m not in e2 for m in s2):
            valid.append(w)
    if not valid:
        lower_counts['socle extension'] += 1
        continue
    lower_counts['pass'] += 1
    for w in valid:
        lowers.append((t, v, rank(g), w))
assert sum(lower_counts.values()) == 3528
assert lowers == [(9, 8, 7, 48), (19, 24, 8, 32), (21, 40, 8, 8),
                  (26, 16, 8, 16), (28, 32, 8, 56), (38, 48, 8, 40), (47, 56, 8, 24)]
print('lower pairs:', dict(lower_counts))
print('lower survivors:', lowers)

# All nine lower projective labels are now in Z=K^2. In a 3D upper
# parameter carrier, all upper labels must lie outside Z. Normalize
# v0=e3 by a change fixing Z pointwise. Extra identities force v2,v3
# from the three allowed tensors at each of four known lower rows.
def dec(v):
    return (v & 7, (v >> 3) & 7, 0)


def lin(coeff, vecs):
    v = (0, 0, 0)
    for a, t in zip(coeff, vecs):
        v = add(v, sc(a, t))
    return v


V = list(product(range(8), repeat=3))
for ci, (tt, vv, ld, soc) in enumerate(lowers):
    tlo = {u: add((1, 0, 0), sc(u, (0, 1, 0))) for u in H}
    tlo.update({1 ^ u: add(dec(tt), sc(u, dec(vv))) for u in H})
    tlo[8] = dec(soc)
    assert len({proj(t) for t in tlo.values()}) == 9
    lowrows = {a: (0, 1, a) if a < 8 else (0, 0, 1) for a in range(9)}
    lowg = [mat(t, r) for a, t in tlo.items() for r in (lowrows[a], wA(lowrows[a]))]
    opts = {a: [tlo[a], sc(ALPHA, tlo[a ^ DELTA]), sc(ALPHA ^ 1, tlo[a ^ GAMMA])] for a in range(8)}
    pairs = set()
    for x, y in product(opts[4], opts[2]):
        v2, v3 = x, sc(INV[7], add(x, y))
        if not any(v2) or not any(v3) or proj(v2) == proj(v3):
            continue
        if all(add(v2, sc(s, v3)) in opts[a] for a, s, _ in EXTRAS):
            pairs.add((v2, v3))
    assert len(pairs) == 3
    counts = Counter()
    for v2, v3 in sorted(pairs):
        for v1 in V:
            vs = [(0, 0, 1), v1, v2, v3]
            ts = [lin(co, vs) for co in F]
            if not all(t[2] for t in ts) or len(set(map(proj, ts))) != 16:
                counts['collision or in Z'] += 1
                continue
            ug = [mat(t, r) for t, w in zip(ts, ROWS) for r in (w, wA(w))]
            counts[(rank(lowg+ug), rank(ug))] += 1
    assert counts == Counter({'collision or in Z': 1200, (18 if ci == 0 else 19, 14): 336})
    print('upper case', ci, dict(counts))
print('PASS: all shared-plane candidates contradict the local dual dimension 17')
