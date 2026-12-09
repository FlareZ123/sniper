"""Exact certificate for the area-1/2 isosceles thin-worm triangle.

Run with Python 3 and the adjacent triangle_cover96_data.json.
The proof of the continuum reduction and of the equality cells is in
../im-results/sharp-triangular-cover-agent96.md. Only integers and exact
fractions enter this verifier. It also checks every child of every split.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations, product
from pathlib import Path
import json


def require(condition, message):
    if not condition:
        raise ValueError(message)


def contact_orders():
    # 0 = left sloping side, 1 = right sloping side, 2 = base.
    orders = []
    for split in range(3):
        for order in sorted(set(permutations((0, 1, 2, split)))):
            last_left = max(i for i, x in enumerate(order) if x == 0)
            first_right = min(i for i, x in enumerate(order) if x == 1)
            if last_left < first_right:
                orders.append((split, order))
    return orders


def shuffles():
    for first in combinations(range(8), 4):
        i = j = 0
        path = [(i, j)]
        for position in range(8):
            if position in first:
                i += 1
            else:
                j += 1
            path.append((i, j))
        yield path


def orders_and_paths():
    orders = contact_orders()
    paths = list(shuffles())
    for i, first in enumerate(orders):
        for j in range(i, len(orders)):
            for path in paths:
                if i < j or path[1] == (1, 0):
                    yield first, orders[j], path


def steps(record, split_mass, scale):
    """Integer coordinates for (F,D), both scaled by scale."""
    split, order = record
    f = d = 0
    used = False
    result = [(f, d)]
    for side in order:
        portion = scale
        if side == split:
            portion = scale - split_mass if used else split_mass
            used = True
        if side == 2:
            f += portion
        else:
            require(portion % 2 == 0, "half-roof mass has invalid denominator")
            f -= portion // 2
            d += portion if side == 0 else -portion
        result.append((f, d))
    require((f, d) == (0, 0), "unbalanced contact measure")
    return result


def linear_leaf(dual, first, second, path, a, b, na, nb):
    # The box is [a,a+1]/na by [b,b+1]/nb; both denominators are powers of two.
    t, l, u, v, m = dual
    require(0 <= t <= m and l > 0 and m > 0, "invalid multiplier")
    scale = 2 * max(na, nb)
    rhs = (24*l*m - 36*l*l) * scale**2
    for ai, bi in product((a, a+1), (b, b+1)):
        plus = steps(first, ai*(scale//na), scale)
        minus = steps(second, bi*(scale//nb), scale)
        for i, j in path:
            x, d = plus[i]
            neg_y, e = minus[j]
            y = -neg_y
            weighted_f = t*x + (m-t)*y
            weighted_d = t*d + (m-t)*e
            lhs = 9*weighted_f**2 + 16*l*scale*weighted_d + 36*l*scale*(u*x + v*y)
            require(lhs <= rhs, "regular-cell energy inequality failed")


def special_gap(a, b, i, j):
    """The inactive-state gap times 144*(a-b)*(4*a*(1-b)-1)."""
    half = Fraction(1, 2)
    x = (0, -half, a-half, a-1, 0)[i]
    y = (0, -b, half-b, -half, 0)[j]
    d = (0, 1, 1, 0, 0)[i]
    e = (0, 0, 1, 1, 0)[j]
    delta = 4*a*(1-b)-1
    un = -(216*a*b*b - 212*a*b + 68*a - 144*b*b + 158*b - 51)
    vn = 216*a*a*b - 72*a*a - 220*a*b + 90*a + 72*b - 35
    n = (1-2*b)*x + (2*a-1)*y
    return (96*(a-b)*delta - 9*delta**2 - 144*n**2
            - 32*delta*((1-2*b)*d + (2*a-1)*e) - 8*(un*x + vn*y))


def bernstein(values):
    left, middle, right = values
    return left, 2*middle - (left+right)/2, right


def equality_leaf(first, second, path, a, b, na, nb):
    require(first == (2, (0, 2, 1, 2)) and second == (2, (2, 0, 2, 1)),
            "wrong contact order for analytic equality formula")
    aa = [Fraction(a, na), Fraction(2*a+1, 2*na), Fraction(a+1, na)]
    bb = [Fraction(b, nb), Fraction(2*b+1, 2*nb), Fraction(b+1, nb)]
    require(bb[-1] < Fraction(1, 2) < aa[0], "invalid equality-cell mixing range")
    for x, y in product(aa[::2], bb[::2]):
        delta = 4*x*(1-y)-1
        require(min(delta, delta-2+4*y, 1-4*x*y, 1-4*y+4*x*y) > 0,
                "invalid barycentric masses on the equality cell")
    for i, j in set(path):
        if i == j and i in (1, 2, 3):
            continue  # The analytic square identity covers these three states.
        rows = [bernstein([special_gap(x, y, i, j) for y in bb]) for x in aa]
        coeff = [c for col in zip(*rows) for c in bernstein(col)]
        require(min(coeff) >= 0, "negative Bernstein coefficient")


def main():
    data = json.loads(Path(__file__).with_name("triangle_cover96_data.json").read_text())
    duals = data["duals"]
    nodes = data["nodes"]
    roots = data["roots"]
    # The three active gap numerators have bidegree at most (2,2).
    # Equality on this rational tensor grid proves their polynomial identity.
    points = [Fraction(k, 2) for k in range(3)]
    for a, b in product(points, repeat=2):
        require(len({special_gap(a, b, i, i) for i in (1, 2, 3)}) == 1,
                "active equality multipliers disagree")
    cases = list(orders_and_paths())
    require(len(cases) == len(roots) == 6860, "incomplete order enumeration")
    counts = Counter()
    deepest = 0
    # Positive entries index pairs of children, negative entries index duals.
    # Zero invokes the symbolic equality argument. Both tables are one-based.
    for case, root in zip(cases, roots):
        stack = [(root, 0, 0, 1, 1, 0)]
        while stack:
            entry, a, b, na, nb, depth = stack.pop()
            deepest = max(deepest, depth)
            if entry > 0:
                require(entry <= len(nodes), "unknown subdivision")
                left, right = nodes[entry-1]
                require(max(left, right) < entry, "cyclic subdivision")
                if depth % 2 == 0:
                    stack.extend([(left, 2*a, b, 2*na, nb, depth+1),
                                  (right, 2*a+1, b, 2*na, nb, depth+1)])
                else:
                    stack.extend([(left, a, 2*b, na, 2*nb, depth+1),
                                  (right, a, 2*b+1, na, 2*nb, depth+1)])
                counts["splits"] += 1
            elif entry < 0:
                require(-entry <= len(duals), "unknown rational multiplier")
                linear_leaf(duals[-entry-1], *case, a, b, na, nb)
                counts["regular leaves"] += 1
            else:
                equality_leaf(*case, a, b, na, nb)
                counts["analytic leaves"] += 1
    print("PASS", len(cases), "order cases;", dict(counts), "maximum depth", deepest)


if __name__ == "__main__":
    main()
