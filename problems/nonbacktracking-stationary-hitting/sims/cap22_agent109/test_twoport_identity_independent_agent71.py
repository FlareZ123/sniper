"""Independent exact checks for A109's symmetric two-port transport identity.

Uses only the Python standard library. The KKW formula evaluates J0 exactly
from edge leverage and a complete spanning-tree sum on small graphs.
"""
from fractions import Fraction as F
from itertools import combinations
import random
from cap22_profiles109 import Complement, profiles
from cut2_analytic109 import pair as two_port_pair, cap_target


def inverse(matrix):
    n = len(matrix)
    a = [list(map(F, row)) + [F(i == j) for j in range(n)]
         for i, row in enumerate(matrix)]
    for i in range(n):
        pivot = next(j for j in range(i, n) if a[j][i])
        a[i], a[pivot] = a[pivot], a[i]
        d = a[i][i]
        a[i] = [x / d for x in a[i]]
        for j in range(n):
            if j != i:
                q = a[j][i]
                a[j] = [y - q * z for y, z in zip(a[j], a[i])]
    return [row[n:] for row in a]


def green(n, edges, sink):
    vertices = [v for v in range(n) if v != sink]
    index = {v: i for i, v in enumerate(vertices)}
    lap = [[F(0) for _ in vertices] for _ in vertices]
    for u, v in edges:
        if u != sink:
            lap[index[u]][index[u]] += 1
        if v != sink:
            lap[index[v]][index[v]] += 1
        if u != sink and v != sink:
            lap[index[u]][index[v]] -= 1
            lap[index[v]][index[u]] -= 1
    matrix = inverse(lap)

    def entry(u, v):
        if u == sink or v == sink:
            return F(0)
        return matrix[index[u]][index[v]]
    return entry


def connected(n, edges):
    seen = {0}
    while True:
        old = len(seen)
        for u, v in edges:
            if u in seen:
                seen.add(v)
            if v in seen:
                seen.add(u)
        if len(seen) == old:
            return len(seen) == n


def random_graph(n, rng):
    all_edges = list(combinations(range(n), 2))
    for _ in range(1000):
        edges = [edge for edge in all_edges if rng.random() < F(1, 2)]
        if connected(n, edges):
            return edges
    raise AssertionError("connected graph sampler exhausted")


def shore_data(n, edges, port1, port2):
    u = green(n, edges, port2)
    t = [u(v, port1) - u(v, port2) for v in range(n)]
    resistance = t[port1]
    leverage = []
    vertex_trace = [F(0)] * n
    c1 = F(0)
    c2 = F(0)
    fourth = F(0)
    u_q2 = F(0)
    w_q2 = F(0)
    for x, y in edges:
        w = u(x, x) + u(y, y) - 2 * u(x, y)
        leverage.append((x, y, w))
        vertex_trace[x] += w
        vertex_trace[y] += w
        q = t[x] - t[y]
        u_q2 += u(x, y) * q * q
        w_q2 += w * q * q
        pxy = u(x, x) - u(y, x)
        pyx = u(y, y) - u(x, y)
        c1 += t[x] * pxy * q - t[y] * pyx * q
        c2 += (t[x] * t[x] + t[y] * t[y]) * q * q
        fourth += q ** 4
    assert c1 == resistance ** 2 - u_q2
    assert 2 * c1 <= resistance ** 2 + w_q2
    if resistance:
        assert c1 <= F(2, 3) * resistance ** 2 + fourth / (3 * resistance)
        assert fourth <= resistance * min(resistance ** 2, F(1))
    port_multiplicity = [0] * n
    port_multiplicity[port1] += 1
    port_multiplicity[port2] += 1
    c2 += sum(t[v] ** 2 * port_multiplicity[v] for v in range(n))
    alpha = [1 - trace / 2 for trace in vertex_trace]
    assert sum(alpha) == 1
    assert sum(alpha[v] * t[v] for v in range(n)) == resistance / 2
    assert c1 == (
        sum(w * (t[x] - t[y]) ** 2 for x, y, w in leverage) / 2
        + sum(alpha[v] * t[v] ** 2 for v in range(n))
    )
    assert c2 == resistance ** 2 + F(2, 3) * resistance ** 3 + fourth / 3
    return resistance, c1, c2


def kkw_j0(n, edges):
    """Exact J0 from 3J0=sum_e w_e^2+E_T sum_{f in T} 2/c_f."""
    u = green(n, edges, n - 1)
    leverages = [
        u(x, x) + u(y, y) - 2 * u(x, y) for x, y in edges
    ]
    tree_terms = []
    for selected in combinations(range(len(edges)), n - 1):
        tree = [edges[i] for i in selected]
        if not connected(n, tree):
            continue
        tree_term = F(0)
        for removed in tree:
            remaining = [edge for edge in tree if edge != removed]
            seen = {0}
            while True:
                old = len(seen)
                for x, y in remaining:
                    if x in seen:
                        seen.add(y)
                    if y in seen:
                        seen.add(x)
                if old == len(seen):
                    break
            cut_size = sum((x in seen) != (y in seen) for x, y in edges)
            tree_term += F(2, cut_size)
        tree_terms.append(tree_term)
    assert tree_terms, "connected graph must have a spanning tree"
    return (sum(w * w for w in leverages)
            + sum(tree_terms, F(0)) / len(tree_terms)) / 3


def check_two_port(a, b, pa, pb):
    na, ea = a
    nb, eb = b
    a1, a2 = pa
    b1, b2 = pb
    joined = (list(ea)
              + [(x + na, y + na) for x, y in eb]
              + [(a1, b1 + na), (a2, b2 + na)])
    lhs = kkw_j0(na + nb, joined)
    ja = kkw_j0(na, ea)
    jb = kkw_j0(nb, eb)
    ra, c1a, c2a = shore_data(na, ea, a1, a2)
    rb, c1b, c2b = shore_data(nb, eb, b1, b2)
    denominator = 2 + ra + rb
    rhs = (ja + jb
           + ((1 + ra) ** 2 + (1 + rb) ** 2 + c2a + c2b)
             / denominator ** 2
           - 2 * (c1a + c1b) / denominator)
    assert lhs == rhs, (lhs, rhs, pa, pb, a, b)
    alternate = (list(ea)
                 + [(x + na, y + na) for x, y in eb]
                 + [(a1, b2 + na), (a2, b1 + na)])
    assert kkw_j0(na + nb, alternate) == lhs, (
        "port matching changed J0", a, b, pa, pb
    )


def main():
    rng = random.Random(230615)
    for case in range(500):
        na = rng.randrange(2, 5)
        nb = rng.randrange(2, 5)
        ea = random_graph(na, rng)
        eb = random_graph(nb, rng)
        pa = (rng.randrange(na), rng.randrange(na))
        pb = (rng.randrange(nb), rng.randrange(nb))
        check_two_port((na, ea), (nb, eb), pa, pb)
    for case in range(500):
        n = rng.randrange(2, 7)
        edges = random_graph(n, rng)
        p1, p2 = rng.randrange(n), rng.randrange(n)
        shore_data(n, edges, p1, p2)
    print("PASS: 500 exact two-port KKW transport cases")
    print("PASS: 500 exact Green/leverage/C1/C2 shore identities")



def check_complement_bounds(n, edges, rng):
    degrees = [0] * n
    for x, y in edges:
        degrees[x] += 1
        degrees[y] += 1
    missing_degrees = tuple(n - 1 - d for d in degrees)
    bound = Complement(missing_degrees)
    u = green(n, edges, n - 1)
    for _ in range(12):
        vector = [rng.randrange(-3, 4) for _ in range(n - 1)]
        vector.append(-sum(vector))
        vector = tuple(map(F, vector))
        exact = sum(vector[i] * u(i, j) * vector[j]
                    for i in range(n) for j in range(n))
        assert exact <= bound.energy(vector), (n, edges, vector, exact, bound.energy(vector))
    for x, y in edges:
        exact = u(x, x) + u(y, y) - 2 * u(x, y)
        assert exact <= bound.edge(x, y), (n, edges, (x, y), exact, bound.edge(x, y))


# Insert the profile-bound test into the deterministic main test batch.
_original_main = main
def main():
    _original_main()
    rng = random.Random(710615)
    edge_count = 0
    for _ in range(200):
        n = rng.randrange(3, 9)
        edges = random_graph(n, rng)
        check_complement_bounds(n, edges, rng)
        edge_count += len(edges)
    print("PASS: 200 exact complement-energy profiles;",
          edge_count, "present-edge leverage bounds")



def check_order9_two_cut_boundary_case():
    a_profiles = profiles(9, 6, 2, 9)
    b_profiles = profiles(13, 0, 2, 9)
    expected_a = (1, 1, 0, 0, 0, 0, 0, 0)
    expected_flags = (0, 0, 1, 1, 1, 1, 1, 1)
    expected_b = (1, 1) + (0,) * 11
    a = next((x for x in a_profiles
              if x.bs == expected_a and x.flags == expected_flags), None)
    b = next((x for x in b_profiles
              if x.bs == expected_b and x.flags == (0,) * 13), None)
    assert a is not None, ("missing valid rooted order-9 profile", len(a_profiles))
    assert b is not None, ("missing valid root-free order-13 profile", len(b_profiles))
    bound = two_port_pair(a, b)
    assert bound is not None
    assert bound < cap_target(22, 6), (
        "order-9/13 two-cut profile not closed by current transport bound",
        bound, cap_target(22, 6)
    )
    print("PASS: omitted 9|13 two-cut boundary profile; exact margin",
          cap_target(22, 6) - bound)


_previous_main = main
def main():
    _previous_main()
    check_order9_two_cut_boundary_case()


if __name__ == "__main__":
    main()
