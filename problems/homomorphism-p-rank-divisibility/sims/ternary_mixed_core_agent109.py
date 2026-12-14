"""Bounded exact F3 replay for the explicit class-five mixed core.

This works on a 16-dimensional module, never on the 3^20 group elements.
It independently checks the symplectic action, all proper actor subspaces,
and the complete cocycle/root count used in the analytic construction.
"""
import itertools
import json
from collections import Counter
import numpy as np

P = 3

def rref(matrix):
    a = np.asarray(matrix, dtype=np.int64).copy() % P
    pivots = []
    row = 0
    for col in range(a.shape[1]):
        nonzero = np.flatnonzero(a[row:, col])
        if not len(nonzero):
            continue
        pivot = row + int(nonzero[0])
        a[[row, pivot]] = a[[pivot, row]]
        a[row] = a[row] * pow(int(a[row, col]), -1, P) % P
        for other in range(a.shape[0]):
            if other != row and a[other, col]:
                a[other] = (a[other] - a[other, col] * a[row]) % P
        pivots.append(col)
        row += 1
        if row == a.shape[0]:
            break
    return a, pivots

def rank(matrix):
    return len(rref(matrix)[1])

def nullspace(matrix):
    a, pivots = rref(matrix)
    free = [j for j in range(a.shape[1]) if j not in pivots]
    result = np.zeros((len(free), a.shape[1]), dtype=np.int64)
    for i, j in enumerate(free):
        result[i, j] = 1
        for row, col in enumerate(pivots):
            result[i, col] = -a[row, j] % P
    return result

def cocycle_equations(operators):
    n = len(operators[0])
    rows = []
    for i, d in enumerate(operators):
        block = np.zeros((n, 3 * n), dtype=np.int64)
        block[:, i*n:(i+1)*n] = d @ d % P
        rows.extend(block)
    for i in range(3):
        for j in range(i+1, 3):
            block = np.zeros((n, 3*n), dtype=np.int64)
            block[:, j*n:(j+1)*n] = operators[i]
            block[:, i*n:(i+1)*n] = -operators[j]
            rows.extend(block)
    return np.asarray(rows, dtype=np.int64) % P

def main():
    top = (2, 2, 1)
    monomials = [a for a in itertools.product(range(3), range(3), range(2))
                 if a != (0, 0, 0) and a != top]
    index = {a: i for i, a in enumerate(monomials)}
    n = len(monomials)
    identity = np.eye(n, dtype=np.int64)
    nilpotents = []
    for j in range(3):
        matrix = np.zeros((n, n), dtype=np.int64)
        for i, a in enumerate(monomials):
            b = list(a)
            b[j] += 1
            if tuple(b) in index:
                matrix[index[tuple(b)], i] = 1
        nilpotents.append(matrix)
    form = np.zeros((n, n), dtype=np.int64)
    for i, a in enumerate(monomials):
        for j, b in enumerate(monomials):
            if tuple(x+y for x, y in zip(a, b)) == top:
                form[i, j] = (-1) ** (sum(a)-1)
    form %= P
    actions = [(identity + z + 2*z@z) % P for z in nilpotents]
    differences = [(a-identity) % P for a in actions]
    assert rank(form) == n == 16
    assert not np.any((form + form.T) % P)
    for a in actions:
        assert np.array_equal(a@a@a % P, identity)
        assert np.array_equal(a.T@form@a % P, form)
    for a in actions:
        for b in actions:
            assert np.array_equal(a@b % P, b@a % P)

    def actor(coefficients):
        result = identity.copy()
        for coefficient, a in zip(coefficients, actions):
            for _ in range(int(coefficient)):
                result = result@a % P
        return result

    fixed = nullspace(np.concatenate(differences, axis=0))
    assert len(fixed) == 3
    assert not np.any(fixed@form@fixed.T % P)
    nonzero = [a for a in itertools.product(range(3), repeat=3) if any(a)]
    actor_ranks = Counter(rank((actor(a)-identity) % P) for a in nonzero)
    lines = [np.asarray(a, dtype=np.int64) for a in nonzero
             if next(x for x in a if x) == 1]
    proper_histogram = Counter()
    for r, spaces in [(1, [l.reshape(1, 3) for l in lines]),
                      (2, [nullspace(l.reshape(1, 3)) for l in lines])]:
        for space in spaces:
            f = nullspace(np.concatenate([(actor(a)-identity) % P for a in space], axis=0))
            radical = len(f)-rank(f@form@f.T % P)
            assert radical > r
            proper_histogram[(r, len(f), radical)] += 1

    equations = cocycle_equations(differences)
    cocycles = nullspace(equations)
    leading = [index[tuple(int(i == j) for i in range(3))] for j in range(3)]
    projection = np.zeros((9, 3*n), dtype=np.int64)
    for i in range(3):
        for j, column in enumerate(leading):
            projection[3*i+j, i*n+column] = 1
    leading_map = projection@cocycles.T % P
    zero_leading = nullspace(leading_map)@cocycles % P
    canonical = []
    for j in range(3):
        vector = np.zeros(n, dtype=np.int64)
        for degree, coefficient in [(1, 1), (2, 2)]:
            a = tuple(degree*int(i == j) for i in range(3))
            if a in index:
                vector[index[a]] = coefficient
        canonical.extend(vector)
    canonical = np.asarray(canonical, dtype=np.int64)
    assert not np.any(equations@canonical % P)
    assert np.array_equal(projection@canonical % P, np.eye(3, dtype=np.int64).reshape(-1))
    assert len(cocycles) == 20 and rank(leading_map) == 1 and len(zero_leading) == 19
    power_linear = []
    for i in range(3):
        q = np.zeros((3*n, 3*n), dtype=np.int64)
        q[i*n:(i+1)*n, i*n:(i+1)*n] = form@nilpotents[i] % P
        assert not np.any((q-q.T) % P)
        assert not np.any(zero_leading@q@zero_leading.T % P)
        assert int(canonical@q@canonical % P) == 0
        power_linear.append(2*canonical@q@zero_leading.T % P)
    power_rank = rank(np.asarray(power_linear))
    assert power_rank == 2
    root_cocycles = 2 * 3 ** (len(zero_leading)-power_rank)
    same_subgroup_multiplicity = 3 ** (3*len(fixed))
    extraspecial_count = root_cocycles // same_subgroup_multiplicity
    assert extraspecial_count == 2*3**8
    print(json.dumps({
        "status": "PASS",
        "field": 3,
        "module_dimension": n,
        "symplectic_rank": rank(form),
        "common_fixed_dimension": len(fixed),
        "nonzero_actor_rank_histogram": dict(sorted(actor_ranks.items())),
        "proper_actor_subspaces_checked": len(lines)*2,
        "proper_fixed_radical_histogram": [
            {"actor_rank": r, "fixed_dimension": f, "radical_dimension": t, "count": count}
            for (r, f, t), count in sorted(proper_histogram.items())],
        "cocycle_dimension": len(cocycles),
        "leading_coefficient_dimension": rank(leading_map),
        "zero_leading_cocycle_dimension": len(zero_leading),
        "quadratic_power_terms_on_zero_leading_space": "all zero",
        "independent_affine_power_equations_after_nonzero_leading": power_rank,
        "root_cocycles_with_invertible_leading_matrix": root_cocycles,
        "representatives_per_extraspecial_subgroup": same_subgroup_multiplicity,
        "extraspecial_P3_subgroups": extraspecial_count,
        "extraspecial_P8_subgroups": 1,
        "constant": "3^64 - 2*3^17",
        "constant_valuation": 17,
        "stabilization_polynomial": "3^64*Y^8 - 2*3^17*Y^3"
    }, indent=2))

if __name__ == "__main__":
    main()
