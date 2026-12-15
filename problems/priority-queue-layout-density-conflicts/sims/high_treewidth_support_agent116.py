"""High-treewidth NA support obstruction and exact color-set compression.
Standard library only. Run with python3 -S.
"""
from itertools import product, combinations


def grounded_l_graph(m):
    n = 2 * m
    reach = [n] * m + [i + 1 for i in range(m, n)]
    height = [0] * m + [1] * m
    edges = set()
    for i in range(n):
        for j in range(i + 1, n):
            if j + 1 <= reach[i] and height[i] < height[j]:
                edges.add((i, j))
    return n, edges


def complete_bipartite_edges(m):
    return {(i, j) for i in range(m) for j in range(m, 2 * m)}


def connected(vertices, edges):
    vertices = set(vertices)
    if not vertices:
        return False
    seen = {next(iter(vertices))}
    while True:
        new = set(seen)
        for u, v in edges:
            if u in seen and v in vertices:
                new.add(v)
            if v in seen and u in vertices:
                new.add(u)
        if new == seen:
            return seen == vertices
        seen = new


def anticomplete(A, B, edges):
    return not any((min(a, b), max(a, b)) in edges for a in A for b in B)


def alternating(A, B):
    for a1, a2 in combinations(sorted(A), 2):
        for b1, b2 in combinations(sorted(B), 2):
            if a1 < b1 < a2 < b2 or b1 < a1 < b2 < a2:
                return True
    return False


def verify_na_exhaustive(m):
    n, edges = grounded_l_graph(m)
    subsets = [set(i for i in range(n) if (mask >> i) & 1)
               for mask in range(1, 1 << n)]
    connected_sets = [S for S in subsets if connected(S, edges)]
    for A in connected_sets:
        for B in connected_sets:
            if A.isdisjoint(B) and antocomplete(A, B, edges):
                assert not alternating(A, B), (m, A, B)


def verify_k_clique_minor(m):
    # Branch sets for K_{m+1}: {a_i,b_i}, i<m-1, plus {a_{m-1}}, {b_{m-1}}.
    branch = [{i, m + i} for i in range(m - 1)] + [{m - 1}, {2 * m - 1}]
    assert all(branch[i].isdisjoint(branch[j])
               for i in range(len(branch)) for j in range(i))
    assert set.union(*branch) == set(range(2 * m))
    n, edges = grounded_l_graph(m)
    assert all(connected(S, edges) for S in branch)
    for i in range(len(branch)):
        for j in range(i + 1, len(branch)):
            assert any((min(u, v), max(u, v)) in edges
                       for u in branch[i] for v in branch[j])
    return branch


def verify_tree_decomposition(m):
    # Star decomposition: central bag A and leaves A union {b_j}.
    bags = [set(range(m))] + [set(range(m)) | {m + j} for j in range(m)]
    n, edges = grounded_l_graph(m)
    assert set.union(*bags) == set(range(n))
    assert all(any(u in B and v in B for B in bags) for u, v in edges)
    for v in range(n):
        ids = [i for i, B in enumerate(bags) if v in B]
        if v < m:
            assert ids == list(range(m + 1))
        else:
            assert ids == [v - m + 1]
    return max(map(len, bags)) - 1


def weighted_color_set_formula(left_lists, right_lists, q, left_weights=None, right_weights=None):
    """Weighted list-coloring partition function of K_{m,n}."""
    left_weights = left_weights or [[1] * q for _ in left_lists]
    right_weights = right_weights or [[1] * q for _ in right_lists]
    total = 0
    for S_mask in range(1 << q):
        S = {c for c in range(q) if (S_mask >> c) & 1}
        exact_left = 0
        for T_mask in range(1 << q):
            T = {c for c in range(q) if (T_mask >> c) & 1}
            if not T <= S:
                continue
            term = 1
            for L, W in zip(left_lists, left_weights):
                term *= sum(W[c] for c in L if c in T)
            exact_left += (-1) ** (len(S) - len(T)) * term
        right_factor = 1
        for L, W in zip(right_lists, right_weights):
            right_factor *= sum(W[c] for c in L if c not in S)
        total += exact_left * right_factor
    return total


def mat_zero(d):
    return tuple(tuple(0 for _ in range(d)) for _ in range(d))


def mat_identity(d):
    return tuple(tuple(int(i == j) for j in range(d)) for i in range(d))


def mat_add(A, B):
    return tuple(tuple(A[i][j] + B[i][j] for j in range(len(A)))
                 for i in range(len(A)))


def mat_mul(A, B):
    d = len(A)
    return tuple(tuple(sum(A[i][k] * B[k][j] for k in range(d))
                       for j in range(d)) for i in range(d))


def mat_sum(mats, d):
    out = mat_zero(d)
    for M in mats:
        out = mat_add(out, M)
    return out


def matrix_subset_dp(lists, matrices, q, d):
    """For each exact used-color set S, sum ordered left matrix products."""
    dp = {0: mat_identity(d)}
    for L, by_color in zip(lists, matrices):
        nxt = {}
        for used, prefix in dp.items():
            for c in L:
                key = used | (1 << c)
                term = mat_mul(prefix, by_color[c])
                nxt[key] = mat_add(nxt.get(key, mat_zero(d)), term)
        dp = nxt
    return dp


def matrix_color_set_formula(left_lists, right_lists, left_matrices,
                             right_matrices, q, d):
    """Noncommutative matrix partition function of list-colorings of K_{m,n}."""
    left_by_used = matrix_subset_dp(left_lists, left_matrices, q, d)
    total = mat_zero(d)
    for S in range(1 << q):
        prefix = left_by_used.get(S, mat_zero(d))
        suffix = mat_identity(d)
        for L, by_color in zip(right_lists, right_matrices):
            allowed = [by_color[c] for c in L if not ((S >> c) & 1)]
            suffix = mat_mul(suffix, mat_sum(allowed, d))
        total = mat_add(total, mat_mul(prefix, suffix))
    return total


def brute_weighted_colorings(left_lists, right_lists, q, left_weights=None, right_weights=None):
    left_weights = left_weights or [[1] * q for _ in left_lists]
    right_weights = right_weights or [[1] * q for _ in right_lists]
    total = 0
    for left in product(*left_lists):
        used = set(left)
        lw = 1
        for c, W in zip(left, left_weights):
            lw *= W[c]
        for right in product(*right_lists):
            if used.intersection(right):
                continue
            rw = 1
            for c, W in zip(right, right_weights):
                rw *= W[c]
            total += lw * rw
    return total


def brute_matrix_colorings(left_lists, right_lists, left_matrices,
                           right_matrices, q, d):
    total = mat_zero(d)
    for left in product(*left_lists):
        used = set(left)
        prefix = mat_identity(d)
        for c, by_color in zip(left, left_matrices):
            prefix = mat_mul(prefix, by_color[c])
        for right in product(*right_lists):
            if used.intersection(right):
                continue
            term = prefix
            for c, by_color in zip(right, right_matrices):
                term = mat_mul(term, by_color[c])
            total = mat_add(total, term)
    return total


def main():
    for m in range(2, 11):
        n, edges = grounded_l_graph(m)
        assert edges == complete_bipartite_edges(m)
        branch = verify_k_clique_minor(m)
        width = verify_tree_decomposition(m)
        assert width == m and len(branch) == m + 1
        print(f"PASS K_{{{m},{m}}}: grounded-L exact, K_{{{m+1}}} minor, tw={m}")

    for m in range(2, 5):
        verify_na_exhaustive(m)
    print("PASS exhaustive NA check for K_{m,m}, m=2..4")

    nonempty = [tuple(c for c in range(3) if (mask >> c) & 1)
                for mask in range(1, 1 << 3)]
    checked = 0
    for profile in product(nonempty, repeat=4):
        left, right = profile[:2], profile[2:]
        exact = weighted_color_set_formula(left, right, 3)
        brute = brute_weighted_colorings(left, right, 3)
        assert exact == brute, (left, right, exact, brute)
        checked += 1
    print("PASS K_{2,2} list-coloring inclusion-exclusion profiles:", checked)

    # Noncommuting 2x2 matrix weights: test the ordered subset-DP identity.
    left = ((0, 1), (1, 2), (0, 2))
    right = ((0, 1, 2), (0, 2))
    def make_matrix(seed, c):
        return ((seed + c + 1, 2 * seed - c + 1),
                (3 * seed + c + 2, seed - 2 * c + 5))
    lm = tuple(tuple(make_matrix(2 + i, c) for c in range(3)) for i in range(3))
    rm = tuple(tuple(make_matrix(7 + j, c) for c in range(3)) for j in range(2))
    exact_matrix = matrix_color_set_formula(left, right, lm, rm, 3, 2)
    brute_matrix = brute_matrix_colorings(left, right, lm, rm, 3, 2)
    assert exact_matrix == brute_matrix
    print("PASS noncommutative matrix-valued K_{3,2} color-set identity")


if __name__ == "__main__":
    main()
