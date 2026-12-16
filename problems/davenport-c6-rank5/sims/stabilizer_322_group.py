#!/usr/bin/env python3
"""Exact group structure of the local affine stabilizer in the 3+2+2 lane.

The local F_2^3 coordinates are (x,y,z). The distinguished two pairs are
P={(0,0,0),(1,0,0)} and D={(0,0,1),(1,0,1)}; the four residual points have
y=1. This checks the full affine stabilizer, its kernel on the residual
four-set, the induced D8 action, and its orbit decomposition.
"""
from collections import Counter
from itertools import product, permutations

P = {(0, 0, 0), (1, 0, 0)}
D = {(0, 0, 1), (1, 0, 1)}
R = tuple((x, 1, z) for z in range(2) for x in range(2))
IDENT = tuple(range(4))


def apply(params, v):
    a, b, c, t = params
    x, y, z = v
    return ((x + a*y + b*z + t) % 2, y, (z + c*y) % 2)


def compose(f, g):
    """Permutation composition f after g."""
    return tuple(f[g[i]] for i in range(len(g)))


def perm_power(p, n):
    out = IDENT
    for _ in range(n):
        out = compose(p, out)
    return out


# Every affine map preserving P and D individually has this normal form:
# (x,y,z) -> (x+a*y+b*z+t, y, z+c*y), with a,b,c,t in F_2.
H = [(a, b, c, t) for a, b, c, t in product(range(2), repeat=4)]
assert len(H) == 16
assert all({apply(h, v) for v in P} == P for h in H)
assert all({apply(h, v) for v in D} == D for h in H)

# Conversely, enumerate all affine automorphisms of F_2^3 and verify that
# preserving P and D yields exactly the displayed 16 maps.
def mat_vec(A, v):
    return tuple(sum(A[i][j] * v[j] for j in range(3)) % 2
                 for i in range(3))


def det3(A):
    a, b, c = A
    return (a[0]*(b[1]*c[2] + b[2]*c[1])
            + a[1]*(b[0]*c[2] + b[2]*c[0])
            + a[2]*(b[0]*c[1] + b[1]*c[0])) % 2


all_affine = set()
for entries in product(range(2), repeat=9):
    A = (entries[:3], entries[3:6], entries[6:9])
    if det3(A) != 1:
        continue
    for t in product(range(2), repeat=3):
        f = lambda v, A=A, t=t: tuple((u+w) % 2
                                      for u, w in zip(mat_vec(A, v), t))
        if {f(v) for v in P} == P and {f(v) for v in D} == D:
            all_affine.add(tuple(f(v) for v in product(range(2), repeat=3)))

normal_form = {
    tuple(apply(h, v) for v in product(range(2), repeat=3)) for h in H
}
assert all_affine == normal_form

# Restriction to R has exactly eight permutations. Its kernel is the
# central involution (x,y,z) -> (x+1+y,y,z), which swaps P and D internally
# but fixes every point of R.
induced = {
    tuple(R.index(apply(h, v)) for v in R) for h in H
}
assert len(induced) == 8
kernel = [h for h in H if all(apply(h, v) == v for v in R)]
assert len(kernel) == 2
assert set(kernel) == {(0, 0, 0, 0), (1, 0, 0, 1)}

# The induced group is D8: two order-four rotations and five involutions.
orders = Counter(next(k for k in range(1, 9)
                      if perm_power(p, k) == IDENT) for p in induced)
assert orders == Counter({1: 1, 2: 5, 4: 2})
rotations = [p for p in induced if perm_power(p, 4) == IDENT
             and perm_power(p, 2) != IDENT]
assert len(rotations) == 2
r = rotations[0]
s = next(p for p in induced if perm_power(p, 2) == IDENT
         and compose(compose(safe_inverse(r), p), r) == p) if False else None
# Find a reflection s with s r s = r^{-1}.
def inverse(p):
    q = [0] * len(p)
    for i, j in enumerate(p):
        q[j] = i
    return tuple(q)

s = next(p for p in induced if perm_power(p, 2) == IDENT
         and compose(compose(p, r), p) == inverse(r))
generated = {IDENT}
frontier = [IDENT]
while frontier:
    q = frontier.pop()
    for g in (r, s):
        z = compose(g, q)
        if z not in generated:
            generated.add(z)
            frontier.append(z)
assert len(generated) == 8

# The kernel is central and a t=0 section is a subgroup, so H ~= D8 x C2.
def compose_params(f, g):
    a, b, c, t = f
    ap, bp, cp, tp = g
    # f(g(x,y,z))
    return ((a + ap + b*cp) % 2, (b + bp) % 2,
            (c + cp) % 2, (t + tp + b*cp) % 2)

for h in H:
    assert compose_params(h, (1, 0, 0, 1)) == compose_params((1, 0, 0, 1), h)
section = {(a, b, c, 0) for a, b, c in product(range(2), repeat=3)}
assert len(section) == 8
assert all(compose_params(f, g) in section for f in section for g in section)
assert len(section.intersection(set(kernel))) == 1

# Exact orbit sizes on unordered pairs, ordered distinct pairs and all
# orderings of the four residual positions.
def orbit(obj, ordered):
    if ordered:
        return {tuple(p[i] for i in obj) for p in induced}
    return {tuple(sorted(p[i] for i in obj)) for p in induced}

unordered_pairs = list(__import__("itertools").combinations(range(4), 2))
unseen = set(unordered_pairs)
unordered_orbits = []
while unseen:
    obj = min(unseen)
    orb = orbit(obj, False)
    unordered_orbits.append(len(orb))
    unseen -= orb
assert sorted(unordered_orbits) == [2, 4]

ordered_pairs = [(i, j) for i in range(4) for j in range(4) if i != j]
unseen = set(ordered_pairs)
ordered_orbits = []
while unseen:
    obj = min(unseen)
    orb = orbit(obj, True)
    ordered_orbits.append(len(orb))
    unseen -= orb
assert sorted(ordered_orbits) == [4, 8]

unseen = set(permutations(range(4)))
ordering_orbits = []
while unseen:
    obj = min(unseen)
    orb = orbit(obj, True)
    ordering_orbits.append(len(orb))
    unseen -= orb
assert sorted(ordering_orbits) == [8, 8, 8]

print("full affine stabilizer: 16 = |D8 x C2|")
print("restriction kernel on residual four-set: 2")
print("induced group: D8, element orders", dict(sorted(orders.items())))
print("unordered-pair orbit sizes:", sorted(unordered_orbits))
print("ordered-distinct-pair orbit sizes:", sorted(ordered_orbits))
print("four-point ordering orbit sizes:", sorted(ordering_orbits))
print("PASS")
