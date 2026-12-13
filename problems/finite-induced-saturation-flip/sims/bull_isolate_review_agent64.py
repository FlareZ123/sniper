"""Independent exact checker for the bull-plus-isolates certificates.

This does not import or call the author checker. Bull recognition uses the
structural degree/adjacency characterization, and toggle witnesses are found
from scratch rather than read from the submitted witness table.
"""
from itertools import combinations

BULL_DEGREES = [1, 1, 2, 3, 3]


def make_graph(n, distances, adjacent_at_distances=False):
    edges = set()
    for u, v in combinations(range(n), 2):
        d = min((u - v) % n, (v - u) % n)
        if (d in distances) == adjacent_at_distances:
            edges.add(frozenset((u, v)))
    return edges


def edge(E, u, v, flip=None):
    pair = frozenset((u, v))
    return (pair in E) ^ (pair == flip if flip is not None else False)


def degrees(E, X, flip=None):
    return {u: sum(edge(E, u, v, flip) for v in X if v != u) for u in X}


def is_bull(E, X, flip=None):
    """Exact bull test: degrees 3,3,2,1,1 and the specified paw structure."""
    if len(X) != 5:
        return False
    deg = degrees(E, X, flip)
    if sorted(deg.values()) != BULL_DEGREES:
        return False
    high = [v for v in X if deg[v] == 3]
    middle = next(v for v in X if deg[v] == 2)
    leaves = [v for v in X if deg[v] == 1]
    u, v = high
    if not (edge(E, u, v, flip) and edge(E, u, middle, flip)
            and edge(E, v, middle, flip)):
        return False
    leaf_neighbours = [next(w for w in X if w != z and edge(E, z, w, flip))
                       for z in leaves]
    return set(leaf_neighbours) == set(high)


def is_bull_plus_isolates(E, X, isolate_count, flip=None):
    if len(X) != 5 + isolate_count:
        return False
    deg = degrees(E, X, flip)
    isolates = [v for v, d in deg.items() if d == 0]
    return (len(isolates) == isolate_count
            and is_bull(E, [v for v in X if v not in isolates], flip))


def independent(E, X, flip=None):
    return all(not edge(E, u, v, flip) for u, v in combinations(X, 2))


def nonneighbours(E, n, v):
    return [w for w in range(n) if w != v and not edge(E, v, w)]


def find_h1_witness(E, n, d):
    flip = frozenset((0, d))
    rest = [v for v in range(n) if v not in (0, d)]
    for tail in combinations(rest, 4):
        X = (0, d) + tail
        if is_bull_plus_isolates(E, X, 1, flip):
            return X


def find_padding_witness(E, n, d, alpha):
    flip = frozenset((0, d))
    rest = [v for v in range(n) if v not in (0, d)]
    for tail in combinations(rest, 3):
        X = (0, d) + tail
        if is_bull(E, X, flip):
            return "bull", X
    for tail in combinations(rest, alpha - 1):
        X = (0, d) + tail
        if independent(E, X, flip):
            return "independent", X


def check_circulant_h1(n, D, alpha=None):
    E = make_graph(n, D)
    A = nonneighbours(E, n, 0)
    h1_free_tests = 0
    for X in combinations(A, 5):
        assert not is_bull(E, X), ("H1-free failure", n, X)
        h1_free_tests += 1
    witnesses = [find_h1_witness(E, n, d) for d in range(1, n // 2 + 1)]
    assert all(witnesses), ("missing H1 toggle", n)
    out = {"n": n, "H1-free-five-sets": h1_free_tests,
           "toggle-witnesses": len(witnesses)}
    if alpha is not None:
        I = (0, 1, 12, 13, 24, 25)
        assert independent(E, I)
        alpha_tests = list(combinations(A, alpha))
        assert all(not independent(E, X) for X in alpha_tests)
        out["alpha"] = alpha
        out["alpha-upper-tests"] = len(alpha_tests)
        paw = (0, 2, 10, 11)
        Z = (23, 35)
        actual = {frozenset((u, v)) for u, v in combinations(paw, 2)
                  if edge(E, u, v)}
        expected = {frozenset(x) for x in ((0, 2), (0, 10), (2, 10), (2, 11))}
        assert actual == expected
        assert independent(E, Z)
        assert all(not edge(E, u, v) for u in paw for v in Z)
        assert is_bull(E, (0, 1, 2, 5, 14))
        out["bull-and-paw-port"] = "PASS"
    print("CIRCULANT", out)


def check_padding(n, D, alpha, I):
    E = make_graph(n, D, adjacent_at_distances=True)
    all_five = 0
    for X in combinations(range(n), 5):
        assert not is_bull(E, X), ("padding contains bull", n, X)
        all_five += 1
    assert len(I) == alpha and independent(E, I)
    A = nonneighbours(E, n, 0)
    alpha_tests = list(combinations(A, alpha))
    assert all(not independent(E, X) for X in alpha_tests)
    witnesses = [find_padding_witness(E, n, d, alpha)
                 for d in range(1, n // 2 + 1)]
    assert all(witnesses), ("missing padding toggle", n)
    kinds = "".join("B" if kind == "bull" else "I" for kind, _ in witnesses)
    print("PADDING", {"n": n, "alpha": alpha, "bull-free-five-sets": all_five,
                      "alpha-upper-tests": len(alpha_tests),
                      "toggle-witnesses": len(witnesses), "fresh-witness-types": kinds})


def check_e27():
    n = 27
    D = {1, 2, 3, 4, 5, 6, 7, 10, 11}
    E = make_graph(n, D)
    A = nonneighbours(E, n, 0)
    I = tuple(range(8))
    assert independent(E, I)
    alpha_tests = list(combinations(A, 8))
    assert all(not independent(E, X) for X in alpha_tests)
    h3_free_tests = 0
    for tail in combinations(A, 2):
        J = (0,) + tail
        if not independent(E, J):
            continue
        common = [v for v in range(n) if v not in J
                  and all(not edge(E, v, u) for u in J)]
        for X in combinations(common, 5):
            assert not is_bull(E, X), ("H3-free failure", J, X)
            h3_free_tests += 1
    witnesses = []
    rest = [v for v in range(n) if v != 0]
    for d in range(1, n // 2 + 1):
        flip = frozenset((0, d))
        found = None
        other = [v for v in rest if v != d]
        for tail in combinations(other, 6):
            X = (0, d) + tail
            if is_bull_plus_isolates(E, X, 3, flip):
                found = X
                break
        witnesses.append(found)
    assert all(witnesses), "missing E27 H3 toggle witness"
    bull = (0, 1, 2, 10, 19)
    J = (3, 26)
    assert is_bull(E, bull) and independent(E, J)
    assert all(not edge(E, x, y) for x in bull for y in J)
    print("E27", {"H3-free-local-tests": h3_free_tests,
                 "alpha": 8, "alpha-upper-tests": len(alpha_tests),
                 "toggle-witnesses": len(witnesses), "bull-plus-2-isolates": "PASS"})


if __name__ == "__main__":
    check_circulant_h1(24, {1, 5, 6, 7, 8, 11, 12})
    check_circulant_h1(36, {1, 3, 6, 11, 12, 13, 15}, alpha=6)
    check_padding(14, {3, 4, 7}, 3, (0, 1, 2))
    check_padding(13, {2, 3}, 4, (0, 1, 5, 6))
    check_padding(20, {3, 7, 10}, 5, (0, 2, 4, 6, 8))
    check_e27()
