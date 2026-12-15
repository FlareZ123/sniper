#!/usr/bin/env python3
"""Independent exact replay of Agent 65's finite polar-normal and grid checks."""
from itertools import product
from math import gcd

E1, E2 = (1, 0), (0, 1)
DIRECTIONS = (E1, E2, (-1, 0), (0, -1))

def add(a, b):
    return (a[0] + b[0], a[1] + b[1])

def scale(k, a):
    return (k * a[0], k * a[1])

def compositions(length, total):
    if length == 0:
        if total == 0:
            yield ()
        return
    for first in range(total + 1):
        for tail in compositions(length - 1, total - first):
            yield (first,) + tail

def normals(d):
    q = [E1, E2]
    for defect in d[1:]:
        q.append(tuple((1 - defect) * q[-1][j] - q[-2][j] for j in range(2)))
    return q

def closes(d):
    q = normals(d)
    return (q[len(d)] == E1 and
            add(scale(1 - d[0], E1), scale(-1, q[len(d)-1])) == E2)

def admissible_masks(d):
    m = len(d)
    for mask in range(1 << m):
        bit = lambda i: (mask >> i) & 1
        if all((defect == 0 or bit(i)) and
               (bit(i) or bit((i - 1) % m))
               for i, defect in enumerate(d)):
            yield mask

def has_coordinate_cover(d, mask):
    q = normals(d)
    chosen = [q[i] for i in range(len(d)) if (mask >> i) & 1]
    pair_sums = {add(u, v) for u in chosen for v in chosen}
    return all(direction in chosen or direction in pair_sums
               for direction in DIRECTIONS)

closed_counts = []
checked_masks = 0
for m in range(3, 7):
    closed = []
    for d in compositions(m, 12 - 2*m):
        if closes(d):
            closed.append(d)
            for mask in admissible_masks(d):
                checked_masks += 1
                assert has_coordinate_cover(d, mask), (d, mask, normals(d))
    closed_counts.append(len(closed))
assert closed_counts == [1, 5, 5, 1], closed_counts

grid = tuple(product((-2, -1, 0, 1, 2), repeat=2))
max_rhs, witness = 0, None
for u in grid:
    for v in grid:
        dx, dy = u[0] - v[0], u[1] - v[1]
        divisor = gcd(abs(dx), abs(dy))
        if divisor == 0:
            continue
        rhs = abs(u[0]*v[1] - u[1]*v[0]) // divisor
        if rhs > max_rhs:
            max_rhs, witness = rhs, (u, v)
assert max_rhs == 6, (max_rhs, witness)

# Recompute every published cutoff term from its integer definitions.
beta_inv = 1_600_000_000
Q = 16 * beta_inv
J = Q**2
E = 482 * J**2
K = 6736 * Q + 2
D0 = 70
R = 8 * K * D0
S = 2 + J * (2*R + 1)**2
M = max(8*S*D0, 2*beta_inv)
T = (128*beta_inv)**2
Imax = T * J**3
ell, ell_big = 76, 285
Dsmall = 6*(ell+3)*T*R**2
Cgsmall = J*ell
Csmall = Cgsmall + 2*(3+Cgsmall)*R
Cg = J*ell_big
Cbig = Cg + 2*(3*J+Cg)*R
thresholds = [
    100_000, beta_inv, Q, 80*J, 8*Q**3, 8*(E+5)*D0, 2*M,
    M*Dsmall*(Csmall+2)+1, 64*M*(Cbig+J+2),
    128*beta_inv*(Cbig+J+2), 64*(Cbig+J+2), Imax*R+1
]
assert T <= 2**ell
assert Imax <= 2**ell_big
cutoff = max(thresholds)
assert cutoff < 10**158
print({
    "closed_polar_forms_by_length": closed_counts,
    "admissible_masks_checked": checked_masks,
    "grid_points": len(grid),
    "max_primitive_facet_rhs": max_rhs,
    "max_rhs_witness": witness,
    "cutoff_digits": len(str(cutoff)),
    "cutoff_below_10^158": True,
})
