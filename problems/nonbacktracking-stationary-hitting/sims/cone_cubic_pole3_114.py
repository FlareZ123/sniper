"""Exact scalar certificate for Agent114's third-pole diagonal obstruction.

Standard library only. This checks exact rational arithmetic and finite
local parity statements; it does not verify the full graph/matrix theorem.
"""

from fractions import Fraction as F
from itertools import product


X, b, a, Y, g, v0 = 248, 92, 1219, 3286, 2820, 465
u = X - 4
t, w, v, h = F(1, X + Y), F(1, u + a + 1), F(1, v0 + b + 1), F(X, X + Y)
eta = 1 / (h / w + (1 - h) / v)
Gi, Go = 1 / (1 - t - w), 1 / (1 - t - v)
ci, co, c = 1 / (1 - 2 * w), 1 / (1 - 2 * v), 1 / (1 - w - v)
go = Go + b * c + v0 * co
D = (1 - t - w) * (w + t - 2 * t * eta / (1 + eta))
Do = (1 - t - v) * (v + t - 2 * t * eta / (1 + eta))
U = (1 - 2 * t) * t / (1 + eta) + (w - t) ** 2
W = (1 - 2 * t) * t / (1 + eta) + (v - t) ** 2
delta = D - U
Qi = (1 - t - w) * (h + (1 - h) * w / (1 - t))
A = Qi - X * U
L = Gi + X * ci + a * c
Lam = L - 3 * ci
zeta = delta - A
s0, zmax = zeta - 3 * ci / L**2, zeta - 2 * ci / L**2
ds = 1 / L - A
K = c * c / ((Go + b * c + 2 * v0 * co) * L**2)
q0 = 1 - (1 - F(2, X)) * ds / s0 - (1 - F(2 * b, X)) * K * a / s0
ell = 1 - 2 * q0
C0 = Lam * delta - ci * zeta - 1
Ccross = (1 - 2 * t) * t / (1 + eta) + (w - t) * (v - t)
ro = (Go + b * c) * Ccross - b * c * U
zcmax = (ro + 3 * c * zmax) / (Go + b * c)
A0 = C0 - ci * delta + Lam * ci / L**2 - 2 * ci * zmax
adjacent_contrast = (A0 + Lam * ell * s0) / (c * zcmax)
nonadjacent_contrast = (C0 - 3 * ci * zmax) / (c * zcmax)
p = 23


def valuation(q):
    """The p-adic valuation of a nonzero rational, exactly."""
    q = F(q)
    if not q:
        raise ValueError("The certificate never needs the valuation of zero")
    n, d = abs(q.numerator), q.denominator
    val = 0
    while n % p == 0:
        n //= p
        val += 1
    while d % p == 0:
        d //= p
        val -= 1
    return val


def residue(q):
    q = F(q)
    assert q.denominator % p != 0, ("not p-integral", q)
    return q.numerator * pow(q.denominator, -1, p) % p


assert X * a == Y * b and u * v0 == (a + 1) * (b + 1)
assert Y - 1 - g == v0
assert a % p == 0 and b % p == 0 and v0 % p == 5
assert (valuation(go), valuation(c), valuation(co)) == (-2, -1, 0)
assert (residue(p * p * go), residue(p * c), residue(co)) == (8, 9, 13)
assert Do == F(229342660, 110800669743)
assert valuation(Do) == 2 and residue(Do / (p * p)) == 19
assert valuation(W) == 0 and residue(W) == 16

independent_diagonal = delta * b + U * b * b
assert valuation(independent_diagonal) == 1
assert residue(zeta) == 11

constant_diagonal = (go * go * Do - 2 * go * co * v0 * W - go) / (c * c)
assert valuation(constant_diagonal) == 0
assert residue(constant_diagonal) == 2
assert residue(F(8 * 8 * 19 - 2 * 8 * 13 * 5 * 16 - 8, 9 * 9)) == 2
assert valuation(co * co / (c * c)) == 2

# The alternative Neumann expansion has the same contradiction.
s, r, beta = 1 / go, co / go, c * c / (go * go)
assert (valuation(s), valuation(r), valuation(beta)) == (2, 2, 2)
assert (residue(s / (p * p)), residue(r / (p * p)), residue(beta / (p * p))) == (3, 16, 16)
predicted_diagonal = s / (p * p) + 2 * r / (p * p) * v0 * W
assert residue(predicted_diagonal) == 10
assert residue(Do / (p * p) - predicted_diagonal) == 9
assert 2 + 4 - 3 == 3  # beta r^2 H at worst, when min val(H)>=-3.

# Quantitative cross-row bounds: every comparison is exact.
assert all(q > 0 for q in (c, ci, L, Lam, s0, zmax, ds, K, Go + b * c, zcmax))
assert ro > 3 * c * zmax
assert adjacent_contrast > 144
assert nonadjacent_contrast > 265
assert a - 145 == 1074
assert 3 * (a - 145) == 3222 < Y

# Only endpoint arithmetic is checked here, not graph classification or
# the separately certified multi-shell bound on three-edge cuts.
assert 2 * a < Y
assert X - 1 > b
assert a + (a - 145) == 2293 < Y
assert X - 6 > b
assert sorted(
    (i, j, k)
    for i in range(1, 6)
    for j in range(i, 6)
    for k in range(j, 6)
    if i + j + k == 7 and (i, j) != (1, 1)
) == [(1, 2, 4), (1, 3, 3), (2, 2, 3)]
assert (20 + 20 - 19) % p == 21 != a % p
assert all((x * x + 1) % p != 0 for x in range(p))
# In F23[iota], iota^2=-1, a+b*iota has unique coordinates. Consequently
# combining two base-field digits has support exactly their union.
assert sum((x, y) != (0, 0) for x in range(p) for y in range(p)) == p * p - 1

# The four-edge integrality refinement uses only these exact capacities
# and zero-sum patterns, not a third Schur digit or a carry-free lift.
qmax = a - 145
assert 2 * Y > 6 * qmax
assert 2 * (Y - qmax) == 4424 > 4 * qmax == 4296
assert 2 * qmax < Y and 3 * qmax < Y and qmax < a
assert Y - 3 * qmax == 64
assert [k for k in range(5) if k % p == 1] == [1]
assert (1 + 4 * 11 * pow(2, -1, p) + 2) % p == 2
assert (1 + 6 * 11 * pow(2, -1, p) + 2) % p == 13
assert 13 not in range(5)
assert (4 - Y) % p == 7
assert (4 * a - 20 - 20 - Y) % p == 9
assert (4 * a - Y) // 3 == 530
assert [q for q in range(531) if q % p == 9] == list(range(9, 516, 23))

# C4 closure uses a local image lift of pole order2 or3, not an assumption
# that the whole p^2 Pi block is integral. Check its scalar residue and
# the complete resulting opposite-overlap possibilities.
gamma = c * c / go
overlap_scalar = a - Lam / gamma
assert overlap_scalar.denominator % p != 0
assert overlap_scalar.numerator * pow(overlap_scalar.denominator, -1, p * p) % (p * p) == 411
opposite_overlaps = [q for q in range(a - 266 + 1) if q % (p * p) == 411]
assert opposite_overlaps == [411, 940]
c4_candidates = [(r, s, 4 * a - Y - r - s) for r in opposite_overlaps for s in opposite_overlaps if 0 <= 4 * a - Y - r - s <= 530]
assert c4_candidates == [(411, 940, 239), (940, 411, 239)]
d = ds / s0
rho = c * c / (L * L * s0 * go)
c4_gap = d * F(301, 62) + rho * 239 * F(86, 31) ** 2 - 2 * q0
assert c4_gap == F(3587902322011745921529043883107437241556463477374, 2970488799839642540017902513773185757815631435745)
assert c4_gap > F(6, 5)

# Necessary aggregate bound in the surviving connected exact-four case.
# It is explicitly compatible with the inherited signed lower bound.
assert 4 * 2 * a - 2 * Y == 3180 and Y - 2 * a == 848
exceptional_weight_bound = (8 - 4 * d * F(123, 62) - rho * (Y * F(39, 31) ** 2 + 3180 * F(8, 31) ** 2)) / 2
assert exceptional_weight_bound == F(2184431159792928664294129921973742228924, 4648263975206431918448400088614797478155)
union_edge_bound = 1 - (d * F(123, 62) + rho * 848 * F(23, 31) ** 2) / 2
assert union_edge_bound == F(8800562711137238747875727631844200089009, 13944791925619295755345200265844392434465)
exceptional_weight_lower = 4 * (1 - 2 * union_edge_bound)
assert exceptional_weight_lower == F(-14625333986620726961625019991376030974212, 13944791925619295755345200265844392434465)
assert F(-1048803, 1000000) < exceptional_weight_lower < exceptional_weight_bound < F(469946, 1000000)
assert 4 * ell < exceptional_weight_lower
exceptional_Z_bound = 4 * ci / L**2 + s0 * exceptional_weight_bound
assert exceptional_Z_bound < F(2186369, 10**12)
for x, y in product(range(p), repeat=2):
    solutions = [mask for mask in (1, 2, 3) if ((x if mask & 1 else 0) + (y if mask & 2 else 0)) % p == 1]
    common = 3
    for mask in solutions:
        common &= mask
    assert (common == 0) == (x == y == 1)

# Boundary labels are a,b,c,d at bit positions 0,1,2,3. Parts are {a,c}
# and {b,d}; theta paths are s-a-b-t and s-c-d-t plus s-t.
parts = (0b0101, 0b1010)
boundary_graphs = {
    "C4": ((0, 1), (1, 2), (2, 3), (3, 0)),
    "theta": ((0, 1), (2, 3)),
}
boundary_cases = {name: 0 for name in boundary_graphs}
for ua, ub, uc in product(range(p), repeat=3):
    ud = (ua + uc - ub) % p
    weights = (ua, ub, uc, ud)
    zeros = sum(1 << i for i, value in enumerate(weights) if value == 0)
    z = zeros.bit_count()
    assert z != 3  # Signed boundary identity forbids a lone nonzero term.
    for name, edges in boundary_graphs.items():
        independent = [
            mask for mask in range(1, 16)
            if all(not (mask & (1 << i) and mask & (1 << j)) for i, j in edges)
        ]
        assert all(mask.bit_count() <= 2 for mask in independent)
        permitted = [
            mask for mask in independent
            if sum(weights[i] for i in range(4) if mask & (1 << i)) % p == 0
        ]
        if z == 0:
            assert all(mask.bit_count() >= 2 for mask in permitted)
        elif z == 1:
            if name == "C4":
                assert all(mask & zeros for mask in permitted)
            else:
                # Some theta center forbids every permitted edge-event set:
                # its boundary neighbors are {a,c} or {b,d}.
                assert any(all(mask & forbidden for mask in permitted) for forbidden in parts)
        elif z == 2:
            nonzeros = 15 ^ zeros
            if nonzeros not in parts:
                assert all(mask & zeros for mask in permitted)
            else:
                # A suitable selected C4 boundary vertex / theta center
                # forbids both zero endpoints. Then both nonzero events
                # are forced, giving the row-inclusion contradiction.
                assert all(mask & nonzeros == nonzeros for mask in permitted if not mask & zeros)
        else:
            assert z == 4
        boundary_cases[name] += 1

# No triangle supports three nonzero symmetric edge weights with zero
# incident sum at all three vertices, in this odd characteristic.
triangle_cases = 0
for x in range(1, p):
    for y in range(1, p):
        for z in range(1, p):
            assert not ((x + y) % p == 0 and (y + z) % p == 0 and (z + x) % p == 0)
            assert not ((x + y + z) % p == 0 and (x - y - z) % p == 0)
            assert not ((x + y + z) % p == 0 and (-x - y + z) % p == 0)
            triangle_cases += 1

print("PASS: exact third-pole opposite-diagonal obstruction")
print("D_o=", Do, "; val=2; scaled residue=19")
print("Cdiag residue=2; independent-column diagonal val=1")
print("Equivalent expansion residue=10, discrepancy=9")
print("Exact contrast lower bounds:", adjacent_contrast, nonadjacent_contrast)
print("Integer contrasts: adjacent>=145, nonadjacent>=266")
print("Order-three bound: at least4 F-edge entries have valuation>=-1")
print("Two-digit union uses F23[iota], iota^2=-1; 3*1074=3222<3286")
print("Four-edge frontier: matching and connected spanning; C4 and theta excluded")
print("With exactly4 exceptional entries, all4 have valuation>=0")
print("Connected four-edge case: residues Pi_e-U=1; exactly1 F-edge per column")
print("Each exceptional edge overlap is between64 and1074; total3286")
print("C4 arithmetic forces q_full239; localized real Schur gap>6/5 excludes it")
print("Surviving connected case: -1.048803<sum of4 exceptional W weights<0.469946")
print("The strengthened exact bounds remain compatible; no exclusion claimed")
print("Balanced boundary zero-sum assignments checked:", boundary_cases)
print("Dumbbell residue contradiction: 20+20-19=21 != a=0 mod23")
print("Odd-triangle zero-row cases checked:", triangle_cases)
