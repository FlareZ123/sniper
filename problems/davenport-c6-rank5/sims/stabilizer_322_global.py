#!/usr/bin/env python3
"""Exact global symmetry of the 192 seven-set incidence identities.

Each of the three 8-point blocks carries the local affine stabilizer of
P={(0,0,0),(1,0,0)} and D={(0,0,1),(1,0,1)}. This enumerates H^3 and
checks which triples preserve the ordered 192 complementary seven-set pairs.
"""
from itertools import product

H = list(product(range(2), repeat=4))  # (a,b,c,t)


def local_image(h, k):
    a, b, c, t = h
    x, y, z = k & 1, (k >> 1) & 1, (k >> 2) & 1
    xp = (x + a*y + b*z + t) % 2
    yp = y
    zp = (z + c*y) % 2
    return xp + 2*yp + 4*zp


def make_relations():
    gb = []
    for i in range(24):
        j, k = divmod(i, 8)
        gb.append((4 * (j + 1)) ^ (k if k < 4 else (28 ^ (k - 4))))
    where = {v: i for i, v in enumerate(gb)}
    E = [[], []]
    for p in range(8):
        for q in range(8, 16):
            r = where[gb[p] ^ gb[q]]
            ps = [p, q, r]
            for i in range(3):
                J = ps.copy()
                op = ((ps[i] % 8) ^ 4) & 4
                J.extend(8*i + op + a for a in range(4))
                K = [ps[i]]
                for t in range(3):
                    if t != i:
                        fs = (ps[t] % 8) & 4
                        K.extend(8*t + fs + a for a in range(4)
                                 if 8*t + fs + a != ps[t])
                assert len(J) == len(K) == 7
                E[0].append(tuple(sorted(J)))
                E[1].append(tuple(sorted(K)))
    assert len(E[0]) == len(E[1]) == 192
    relations = set(zip(E[0], E[1]))
    assert len(relations) == 192
    return relations


REL = make_relations()


def global_permutation(hs):
    return tuple(8*j + local_image(hs[j], k)
                 for j in range(3) for k in range(8))


def preserves(hs):
    p = global_permutation(hs)
    assert len(set(p)) == 24
    return all((tuple(sorted(p[i] for i in J)),
                tuple(sorted(p[i] for i in K))) in REL for J, K in REL)


actual = {hs for hs in product(H, repeat=3) if preserves(hs)}
expected = {
    ((a, b, 0, t0), (a, b, 0, t1), (a, b, 0, t2))
    for a, b in product(range(2), repeat=2)
    for t0, t1, t2 in product(range(2), repeat=3)
    if (t0 + t1 + t2) % 2 == 0
}
assert len(actual) == 16
assert actual == expected
assert all(preserves(hs) for hs in expected)

# On each residual four-set y=1, the global action is
# (x_j,z_j) -> (x_j+a+b*z_j+t_j,z_j), with common a,b and even-parity t.
# It fixes the z-triple and is transitive on the eight x-triples above it.
R = tuple(product(range(2), repeat=2))  # (x,z), with y fixed to 1
states = list(product(R, repeat=3))
unseen = set(states)
orbit_sizes = []
while unseen:
    state = min(unseen)
    orb = set()
    for hs in actual:
        image = tuple(((state[j][0] + hs[j][0] + hs[j][1]*state[j][1]
                        + hs[j][3]) % 2, state[j][1]) for j in range(3))
        orb.add(image)
    assert len({tuple(z for _, z in v) for v in orb}) == 1
    assert len(orb) == 8
    assert {v for v in states if tuple(z for _, z in v)
            == tuple(z for _, z in state)} == orb
    orbit_sizes.append(len(orb))
    unseen -= orb
assert sorted(orbit_sizes) == [8] * 8

# Every element has order at most two and the parameter law is componentwise
# addition, so this exact global stabilizer is elementary abelian C2^4.
def compose_local(f, g):
    a, b, c, t = f
    ap, bp, cp, tp = g
    return ((a + ap + b*cp) % 2, (b + bp) % 2,
            (c + cp) % 2, (t + tp) % 2)

IDENTITY = ((0, 0, 0, 0),) * 3
for g in actual:
    assert tuple(compose_local(g[j], g[j]) for j in range(3)) == IDENTITY
    for h in actual:
        gh = tuple(compose_local(g[j], h[j]) for j in range(3))
        hg = tuple(compose_local(h[j], g[j]) for j in range(3))
        assert gh in actual
        assert gh == hg

print("192 ordered seven-set pairs: exact incidence family reconstructed")
print("independent local stabilizer triples tested:", len(H)**3)
print("global incidence-preserving subgroup: 16 = C2^4")
print("normal form: common (a,b), c_j=0, t0+t1+t2=0")
print("residual (4 x 4 x 4) position triples: 8 orbits of size 8")
print("orbit invariant: the three z-coordinates")
print("PASS")
