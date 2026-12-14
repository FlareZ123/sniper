"""Exact new two-shell cut certificate for the cubic X=248 profile.

Run with Python 3; only the standard library is used.  The old cut bounds
are inputs from A17's signed-shell theorem, not recomputed here.  The
166 new rational inequalities certify the strengthened terminal bounds.
No numerical optimizer, graph census, or floating-point gate is used.
"""

from fractions import Fraction as F

X, b, a, Y, g, v0 = 248, 92, 1219, 3286, 2820, 465
assert X * a == Y * b
assert (X - 4) * v0 == (a + 1) * (b + 1)
assert Y - 1 - v0 == g

# The exact Green scalars in the inherited Schur inequality.
u = X - 4
t = F(1, X + Y)
w = F(1, u + a + 1)
v = F(1, v0 + b + 1)
h = F(X, X + Y)
eta = 1 / (h / w + (1 - h) / v)
Gi = 1 / (1 - t - w)
Go = 1 / (1 - t - v)
ci = 1 / (1 - 2 * w)
co = 1 / (1 - 2 * v)
c = 1 / (1 - w - v)
L = Gi + X * ci + a * c
D = (1 - t - w) * (w + t - 2 * t * eta / (1 + eta))
U = (1 - 2 * t) * t / (1 + eta) + (w - t) ** 2
Q = (1 - t - w) * (h + (1 - h) * w / (1 - t))
A, delta = Q - X * U, D - U
zeta = delta - A
s0 = zeta - 3 * ci / L**2
ds = 1 / L - A
K = c * c / ((Go + b * c + 2 * v0 * co) * L**2)
d = ds / s0
q0 = 1 - (1 - F(2, X)) * d - (1 - F(2 * b, X)) * K * a / s0
ell = 1 - 2 * q0
assert s0 > 0 and ds > 0 and K > 0 and ell < 0

# Bound on the smaller side of a cut with at most k edges, k=0,...,16.
# Connectedness and the k=1,2 exclusions are inherited.
OLD = [0, 0, 0, 5, 8, 11, 12, 15, 18, 21, 26, 27, 32, 35, 40, 43, 46]
NEW = [0, 0, 0, 5, 8, 9, 12, 15, 16, 19, 22, 25, 28, 31, 36, 39, 44]
assert all(OLD[k] <= OLD[k + 1] for k in range(16))
assert all(NEW[k] <= NEW[k + 1] for k in range(16))
assert all(NEW[k] <= OLD[k] for k in range(17))
assert max(OLD) + 2 < X // 2


def cut_lower_bound(order):
    """Necessary size of a cut whose smaller side has the given order."""
    assert 0 < order <= X // 2
    for k in range(1, len(OLD)):
        if order <= OLD[k]:
            return k
    return len(OLD)


def feasible_side(k, n):
    return 0 <= 3 * n - k <= n * (n - 1) and (3 * n - k) % 2 == 0


def margin(k, n, s, edge_upper, beta):
    alpha = 1 / (2 * (1 - beta))
    # This identity cancels the unknown signed weight on the original cut.
    assert (1 - alpha) ** 2 - (alpha - beta) ** 2 + beta**2 == 0
    energy_upper = (
        k * (alpha**2 - 2 * alpha * beta)
        + s * beta**2
        - 2 * ell * edge_upper * beta**2
    )
    centered_norm = n + alpha**2 * k + beta**2 * s - (n + alpha * k + beta * s) ** 2 / X
    return d * centered_norm - energy_upper


def main():
    count = 0
    exceptional_count = 0
    smallest = None
    counts_by_cut = {}
    for k in range(3, 17):
        counts_by_cut[k] = 0
        for n in range(NEW[k] + 1, OLD[k] + 1):
            if not feasible_side(k, n):
                continue
            # At a terminal cut its first shell has k vertices and is
            # independent, and exactly 2k edges go to its second shell.
            for s in range((2 * k + 2) // 3, 2 * k + 1):
                union_order = n + k + s
                assert union_order < X // 2
                outer_cut_lower = cut_lower_bound(union_order)
                edge_upper = min(s * (s - 1) // 2, (3 * s - 2 * k - outer_cut_lower) // 2)
                if edge_upper < 0:
                    continue  # The degree equation already rules it out.
                # One common rational test handles 165 cases.  The sole
                # additional test is stated literally, not optimized.
                exceptional = (k, n, s, edge_upper) == (13, 33, 26, 17)
                beta = F(9, 100) if exceptional else F(1, 10)
                m = margin(k, n, s, edge_upper, beta)
                assert m > 0, (k, n, s, edge_upper, beta, m)
                count += 1
                counts_by_cut[k] += 1
                exceptional_count += exceptional
                smallest = m if smallest is None else min(smallest, m)
    assert count == 166 and exceptional_count == 1
    assert smallest > F(8, 10000)
    print("k | inherited bound | two-shell bound | exact new inequalities")
    for k in range(3, 17):
        print(k, OLD[k], NEW[k], counts_by_cut[k], sep=" | ")
    print("PASS: 166 strict rational inequalities; minimum margin > 0.0008")
    print("minimum margin:", smallest)
    print("No graph realization, full profile exclusion, or full Lean proof is asserted.")


if __name__ == "__main__":
    main()
