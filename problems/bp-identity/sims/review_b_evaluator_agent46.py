"""Independent B46 supporting check: explicit recursion versus random access.

This finite diagnostic tests indexing and target/control discipline. It is not
the unbounded PSPACE reduction proof and is not an independent identity vote.
"""
from itertools import product


def expand(m, quant, depth, target):
    if depth == m:
        return [("matrix", target, None)]
    lo, hi = m + 2 * depth, m + 2 * depth + 1
    u = expand(m, quant, depth + 1, lo)
    v = expand(m, quant, depth + 1, hi)
    flip = ("not", depth, None)
    combine = (quant[depth], target, (lo, hi))
    return u + [flip] + v + [combine] + v[::-1] + [flip] + u[::-1]


def index_gate(m, quant, depth, target, j):
    while depth < m:
        child = 2 * 4 ** (m - depth - 1) - 1
        lo, hi = m + 2 * depth, m + 2 * depth + 1
        # Select among half-open intervals in the original word, rather than
        # recursively constructing or reversing any list.
        cuts = [0, child, child + 1, 2 * child + 1,
                2 * child + 2, 3 * child + 2, 3 * child + 3,
                4 * child + 3]
        seg = next(s for s in range(7) if cuts[s] <= j < cuts[s + 1])
        j -= cuts[seg]
        if seg in (1, 5):
            return ("not", depth, None)
        if seg == 3:
            return (quant[depth], target, (lo, hi))
        target = lo if seg in (0, 6) else hi
        if seg in (4, 6):
            j = child - 1 - j
        depth += 1
    assert j == 0
    return ("matrix", target, None)


def act(gate, state, m, table):
    kind, target, controls = gate
    if kind == "not":
        bit = 1
    elif kind == "matrix":
        assert target >= m
        bit = (table >> (state & ((1 << m) - 1))) & 1
    else:
        assert target not in controls
        a, b = ((state >> c) & 1 for c in controls)
        bit = (a & b) if kind == "forall" else (a | b)
    return state ^ (bit << target)


def truth(m, quant, table, i=0, prefix=0):
    if i == m:
        return (table >> prefix) & 1
    a = truth(m, quant, table, i + 1, prefix)
    b = truth(m, quant, table, i + 1, prefix | (1 << i))
    return (a & b) if quant[i] == "forall" else (a | b)


def main():
    indexing = 0
    for m in range(7):
        for quant in product(("forall", "exists"), repeat=m):
            word = expand(m, quant, 0, 3 * m)
            assert len(word) == 2 * 4 ** m - 1
            for j, explicit in enumerate(word):
                assert index_gate(m, quant, 0, 3 * m, j) == explicit
                indexing += 1
    dirty_checks = clean_checks = word_checks = 0
    # Exhaust every Boolean matrix, quantifier pattern, and dirty main state
    # for m <= 2. Every main-state bit, including the output, is arbitrary.
    for m in range(3):
        size = 1 << (3 * m + 1)
        for quant in product(("forall", "exists"), repeat=m):
            word = expand(m, quant, 0, 3 * m)
            for table in range(1 << (1 << m)):
                images = []
                for start in range(size):
                    state = start
                    for j in range(len(word)):
                        state = act(index_gate(m, quant, 0, 3 * m, j), state, m, table)
                    images.append(state)
                    inverse = state
                    for gate in word[::-1]:
                        inverse = act(gate, inverse, m, table)
                    assert inverse == start
                    dirty_checks += 1
                assert len(set(images)) == size
                for target in (0, 1):
                    start = target << (3 * m)
                    expected = (target ^ truth(m, quant, table)) << (3 * m)
                    assert images[start] == expected
                    clean_checks += 1
                # Directly compose A, U, B, U^-1 twice on all dirty states.
                inverse = [0] * size
                for a, b in enumerate(images):
                    inverse[b] = a
                bad = 1 ^ truth(m, quant, table)
                for y0, a0, b0 in product(range(size), (0, 1), (0, 1)):
                    y, a, b = y0, a0, b0
                    for _ in range(2):
                        a ^= y == 0
                        y = images[y]
                        b ^= a & (1 ^ ((y >> (3 * m)) & 1))
                        y = inverse[y]
                    assert (y, a, b) == (y0, a0, b0 ^ ((y0 == 0) & bad))
                    word_checks += 1
    print({"random_access_descriptors": indexing,
           "dirty_main_permutation_checks": dirty_checks,
           "clean_evaluations": clean_checks,
           "all_state_qbf_commutator_checks": word_checks,
           "result": "PASS"})


if __name__ == "__main__":
    main()
