"""Exact rank-four TF bound, F=32 (full and extreme half occupancy). Python 3.10+; no dependencies."""
from itertools import combinations, permutations, product
from functools import reduce
from operator import xor
from collections import Counter


def span(xs):
    a = {0}
    for x in xs:
        if x not in a:
            a |= {y ^ x for y in a}
    return frozenset(a)


def quotient(S, L):
    co, reps, bs = {x: 0 for x in L}, [0], []
    for v in sorted(S):
        if v not in co:
            i = len(bs)
            bs.append(v)
            co.update({x ^ v: k ^ (1 << i) for x, k in list(co.items())})
            reps += [x ^ v for x in reps]
    return co, reps, bs


def subspaces(n, k):
    # Unique reduced-row-echelon bases, pivots from least significant bit.
    for piv in combinations(range(n), k):
        slots = [(i, j) for i, p in enumerate(piv) for j in range(p+1, n) if j not in piv]
        for bits in range(1 << len(slots)):
            rows = [1 << p for p in piv]
            for b, (i, j) in enumerate(slots):
                if bits >> b & 1:
                    rows[i] ^= 1 << j
            yield span(rows)


pairs = list(combinations(range(4), 2))
S = [(1 << i) ^ z for i in range(4) for z in (0, 16)]
V = frozenset(v for v in range(32) if (v & 15).bit_count() % 2 == 0)
# U coordinates t0,t1,t2,t3,z; raw B coordinates c,b01,b02,b03,b12,b13,b23.

def square(v):
    c = ((v >> 4) & 1) * (1 ^ ((v & 15).bit_count() & 1))
    return c ^ sum(1 << (k+1) for k, (i, j) in enumerate(pairs) if v >> i & v >> j & 1)


sq = [square(v) for v in range(32)]
pol = [[sq[u ^ v] ^ sq[u] ^ sq[v] for v in range(32)] for u in range(32)]
assert all(sq[t] == 0 for t in S)
# Sylow 2-subgroup of the pair wreath group C2^4:S4.
perms = [p for p in permutations(range(4)) if {p[0], p[1]} in ({0, 1}, {2, 3})]
group = [(p, e) for p in perms for e in range(16)]
idx = {x: i for i, x in enumerate(group)}
identity, flip = idx[((0, 1, 2, 3), 0)], idx[((0, 1, 2, 3), 15)]


def multiply(a, b):
    p, e = group[a]; q, f = group[b]
    return idx[(tuple(p[q[i]] for i in range(4)), f ^ sum(((e >> q[i]) & 1) << i for i in range(4)))]


mul = [[multiply(a, b) for b in range(128)] for a in range(128)]
inv = [next(b for b in range(128) if mul[a][b] == identity) for a in range(128)]


def action(a, x):
    p, e = group[a]; v = x & 15; z = x >> 4
    return sum(((v >> i) & 1) << p[i] for i in range(4)) | ((z ^ ((v & e).bit_count() & 1)) << 4)


JA = [[action(a, x) for x in range(32)] for a in range(128)]
BA = []
for j in range(128):
    images = [1] + [pol[JA[j][1 << i]][JA[j][1 << k]] for i, k in pairs]
    BA.append([reduce(xor, (images[k] for k in range(7) if x >> k & 1), 0) for x in range(128)])
    assert all(BA[j][sq[v]] == sq[JA[j][v]] for v in range(32))

subs = {frozenset({identity})}
for order in (2, 4, 8):
    subs = {H | frozenset(mul[h][x] for h in H) for H in subs for x in range(128)
            if x not in H and mul[x][x] in H and all(mul[mul[inv[x]][h]][x] in H for h in H)}
    assert len(subs) == {2: 43, 4: 167, 8: 215}[order]
Hregular = [H for H in subs if len({JA[h][1] for h in H}) == 8]
Hlist = [H for H in Hregular if flip in H]
assert len(Hregular) == 32 and len(Hlist) == 24


def classes(H):
    unseen, out = set(H), []
    while unseen:
        a = min(unseen)
        C = {mul[mul[inv[h]][a]][h] for h in H}
        out.append(C); unseen -= C
    return out


def fiber(proj, reps, a, ss, bb, j):
    # All actual displacements in B/R0 come from the alpha-fixed subspace.
    alpha = [proj[BA[j][b]] for b in reps]
    R0 = span(x ^ alpha[x] for x in range(1 << a))
    fix = frozenset(x for x in range(1 << a) if alpha[x] == x)
    assert R0 <= fix
    co, creps, _ = quotient(range(1 << a), R0)
    allowed = sorted({co[x] for x in fix})
    J = JA[j]
    F = frozenset(v for v in range(32) if J[v] == v)
    W = F & V
    M = span(v ^ J[v] for v in range(32))
    assert M <= W
    coords, _, bs = quotient(F, {0})
    # First basis vectors span M, remaining vectors extend to F.
    _, _, mb = quotient(M, {0})
    _, _, ext = quotient(F, M)
    bs = mb + ext
    coords = {0: 0}
    for i, u in enumerate(bs):
        coords.update({v ^ u: k ^ (1 << i) for v, k in list(coords.items())})
    prefix = [co[ss[u]] for u in mb]
    vals = {0: 0}
    for u, d in zip(mb, prefix):
        vals.update({v ^ u: w ^ d for v, w in list(vals.items())})
    if any(vals[v] != co[ss[v]] for v in M):
        return 0
    _, vreps, _ = quotient(W, M)
    data = [(coords[v], co[ss[v]], [co[bb[v][u]] for u in bs]) for v in vreps]
    best = 0
    for extra in product(allowed, repeat=len(ext)):
        d = prefix + list(extra)
        total = 0
        for coord, s, p in data:
            dv = reduce(xor, (x for i, x in enumerate(d) if coord >> i & 1), 0)
            if dv == s:
                total += len(creps) // len(span(x ^ y for x, y in zip(d, p)))
        best = max(best, total)
    return best


# Nontrivial characters of regular Q; used if its action exchanges two
# distinct automorphism-image vectors in the extreme half-occupancy branch.
chars = {}
for H in Hregular:
    non = sorted(H - {identity})
    ch = []
    for bits in range(1, 1 << len(non)):
        f = {identity: 0, **{x: (bits >> i) & 1 for i, x in enumerate(non)}}
        if all(f[mul[x][y]] == (f[x] ^ f[y]) for x in H for y in H):
            ch.append(f)
    chars[H] = ch


def jacobi_solution(proj, rows, bb, a):
    # phi_i is the unique nonzero row-annihilating linear functional.
    phi = [next(f for f in range(1, 1 << a) if all((f & v).bit_count() % 2 == 0 for v in row))
           for row in rows]
    def evaluate(i, x):
        return (phi[i] & x).bit_count() & 1
    equations = []
    # n(t)+n(t+z) is the same linear map for all four pairs.
    for i in (2, 4, 6):
        for j in range(a):
            equations.append(sum(evaluate(k, 1 << j) << k for k in (0, 1, i, i+1)))
    # Three-involution collection identity, reduced modulo 2A.
    for i, j, k in combinations(range(8), 3):
        equations.append((evaluate(i, bb[S[j]][S[k]]) << i) ^
                         (evaluate(j, bb[S[k]][S[i]]) << j) ^
                         (evaluate(k, bb[S[i]][S[j]]) << k))
    return frozenset(x for x in range(256) if all((x & eq).bit_count() % 2 == 0 for eq in equations))


counts = Counter()
maxima = Counter()
half_counts = Counter()
half_maxima = Counter()
jacobi_counts = Counter()
for a in range(1, 6):
    codes = list(subspaces(7, 7-a))
    assert len(codes) == {1:127, 2:2667, 3:11811, 4:11811, 5:2667}[a]
    for L in codes:
        proj, reps, _ = quotient(range(128), L)
        ss = [proj[x] for x in sq]
        bb = [[proj[x] for x in row] for row in pol]
        rows = [span(bb[t][v] for v in V) for t in S]
        if any(len(row) != 1 << (a-1) for row in rows):
            continue
        counts[a, 'rows'] += 1
        regular = [H for H in Hregular if all(all(BA[j][x] in L for x in L) for j in H)]
        if not regular:
            continue
        cache = {}
        # For C=intersection D_i, the row hyperplanes in A/C intersect in zero.
        if a >= 2 and set.intersection(*(set(row) for row in rows)) == {0}:
            sol = jacobi_solution(proj, rows, bb, a)
            # Every coordinate of every automorphism-image vector satisfies sol.
            # Each label must have some nonzero coordinate. In the surviving
            # cases sol is either the constant line or the span of two disjoint
            # masks partitioning the labels.
            if reduce(lambda x, y: x | y, sol, 0) != 255:
                jacobi_counts[a, 'excluded'] += 1
            elif sol == {0, 255}:
                jacobi_counts[a, 'one'] += 1
            else:
                assert len(sol) == 4 and 255 in sol, (a, L, sol)
                jacobi_counts[a, 'two'] += 1
        # For B/(span n_i), dimension is 5 if k=1 and 4 if k=2.
        if a in (4, 5):
            half_counts[a, 'codes'] += 1
            for H in regular:
                costs = []
                for C in classes(H):
                    j = min(C)
                    if j == identity or mul[j][j] != identity:
                        continue
                    if j not in cache:
                        cache[j] = fiber(proj, reps, a, ss, bb, j)
                    costs.append((j, cache[j]))
                if a == 5:
                    total = 2 * sum(c for j, c in costs)
                else:
                    total = max(sum((2 if f[j] else 4) * c for j, c in costs) for f in chars[H])
                assert total <= 256, (a, L, H, total)
                half_maxima[a] = max(half_maxima[a], total)
                half_counts[a, 'pairs'] += 1
        good = [H for H in regular if flip in H]
        if not good:
            continue
        counts[a, 'codes'] += 1
        for H in good:
            orb = sum(sum(JA[h][v] == v for v in V) for h in H) // 8
            kernel = 80 if a == 5 else (1 << (a-1)) * orb
            total = kernel
            for C in classes(H):
                j = min(C)
                if j == identity or mul[j][j] != identity:
                    continue
                if j not in cache:
                    cache[j] = fiber(proj, reps, a, ss, bb, j)
                # At most two Q-conjugacy classes above each H-class.
                total += 2 * cache[j]
            assert total <= 256, (a, L, H, total)
            maxima[a] = max(maxima[a], total)
            counts[a, 'pairs'] += 1
    print(a, counts[a,'rows'], counts[a,'codes'], counts[a,'pairs'], maxima[a])
assert [counts[a,'pairs'] for a in range(1,6)] == [0,56,296,768,664]
assert [maxima[a] for a in range(1,6)] == [0,76,144,224,224]
print('PASS: all 1784 invariant (code, regular group) pairs; N <= 225 in residual full case')

assert jacobi_counts == Counter({(2,'excluded'):3,(3,'excluded'):1,(3,'two'):3,(4,'one'):2}), jacobi_counts
assert [half_counts[a,'pairs'] for a in (4,5)] == [864,744]
assert [half_maxima[a] for a in (4,5)] == [224,144]
print('Jacobi exclusions and surviving code types:', sorted(jacobi_counts.items()))
print('Half occupancy a, codes, pairs, maximum nonbase contribution:')
for a in (4,5):
    print(a, half_counts[a,'codes'], half_counts[a,'pairs'], half_maxima[a])
print('PASS: all rank-four extreme half-occupancy cases, N <= 225')
