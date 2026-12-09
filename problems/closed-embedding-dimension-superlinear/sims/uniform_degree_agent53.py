"""Independent exact canonical-form check of Agent 53's complex compression theorem.

The checker enumerates EVERY disjoint antecedent/consequent assignment, tests
the RF relation against the original list of codewords, and tests deletion of
each literal.  It does not generate canonical forms from the proposed theorem.
Only after that exhaustive calculation is the output compared to the formula.
No numerical or randomized computation is used.
"""

from collections import Counter
from itertools import combinations
import json
from pathlib import Path


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask ^= bit


def submasks(mask):
    sub = mask
    while True:
        yield sub
        if not sub:
            break
        sub = (sub - 1) & mask


def full_vertex_complex(m, K):
    K = set(K)
    return (0 in K and all(1 << i in K for i in range(m)) and
            all(S ^ b in K for S in K for b in bits(S)))


def minimal_nonfaces(m, K):
    return {T for T in range(1, 1 << m) if T not in K and
            all(T ^ b in K for b in bits(T))}


def facets(K):
    return {S for S in K if not any(S != T and S & T == S for T in K)}


def intersection_generated(m, K):
    """For each face, literally intersect every containing maximal face."""
    F = facets(K)
    for S in K:
        containing = [T for T in F if S & T == S]
        if not containing:
            return False
        cap = (1 << m) - 1
        for T in containing:
            cap &= T
        if cap != S:
            return False
    return True


def compressed_code(m, K):
    M, y, z = (1 << m) - 1, 1 << m, 1 << (m + 1)
    return {0, M, M | y} | {S | y for S in K} | {S | y | z for S in K}


def literal_canonical(n, C):
    """Enumerate all 3^n disjoint literal assignments and deletion witnesses."""
    C = sorted(C)
    full = (1 << n) - 1
    contains = [0] * (1 << n)
    avoids = [0] * (1 << n)
    for S in range(1 << n):
        for q, word in enumerate(C):
            if word & S == S:
                contains[S] |= 1 << q
            if not word & S:
                avoids[S] |= 1 << q
    out = set()
    for S in range(1, 1 << n):
        for T in submasks(full ^ S):
            if contains[S] & avoids[T]:
                continue
            if any(not (contains[S ^ b] & avoids[T]) for b in bits(S)):
                continue
            if any(not (contains[S] & avoids[T ^ b]) for b in bits(T)):
                continue
            out.add((S, T))
    return out


def claimed_canonical(m, K):
    M, y, z = (1 << m) - 1, 1 << m, 1 << (m + 1)
    N = minimal_nonfaces(m, K)
    out = {(z, y)}
    out.update((1 << i, y | (1 << j)) for i in range(m) for j in range(m) if i != j)
    out.update((T, b) for T in N for b in bits(M ^ T))
    out.update((T | z, 0) for T in N)
    return out


def check(m, K):
    K = set(K)
    assert full_vertex_complex(m, K)
    assert (1 << m) - 1 not in K
    observed = literal_canonical(m + 2, compressed_code(m, K))
    expected = claimed_canonical(m, K)
    assert observed == expected, (m, sorted(K), sorted(observed - expected), sorted(expected - observed))
    r = max(T.bit_count() for T in minimal_nonfaces(m, K))
    assert max(S.bit_count() + T.bit_count() for S, T in observed) == r + 1
    return Counter(S.bit_count() + T.bit_count() for S, T in observed)


def complexes(m):
    required = {0} | {1 << i for i in range(m)}
    optional = [S for S in range(1 << m) if S not in required]
    for selection in range(1 << len(optional)):
        K = required | {S for i, S in enumerate(optional) if selection >> i & 1}
        if (1 << m) - 1 not in K and full_vertex_complex(m, K):
            yield K


def clique_complex(m, edges):
    return {S for S in range(1 << m) if all((1 << i) | (1 << j) in edges
            for i, j in combinations([q for q in range(m) if S >> q & 1], 2))}


def binary_complex(d):
    """Start at discrete 2 or 3; double by join, increment by isolated vertex."""
    word = bin(d)[2:]
    start = int(word[:2], 2)
    m = start
    K = {0} | {1 << i for i in range(m)}
    for digit in word[2:]:
        a, b = 1 << m, 1 << (m + 1)
        K = K | {S | a for S in K} | {S | b for S in K}
        m += 2
        if digit == '1':
            K.add(1 << m)
            m += 1
    assert m == 2 * (d.bit_length() - 1) + d.bit_count() - 1
    assert len(facets(K)) == d
    assert intersection_generated(m, K)
    assert all(T.bit_count() == 2 for T in minimal_nonfaces(m, K))
    return m, K


def main():
    counts = {}
    count = 0
    for m in range(2, 5):
        for K in complexes(m):
            check(m, K)
            count += 1
    counts['all_full_vertex_proper_complexes_m2_to4'] = count
    print('all small complexes:', count, flush=True)

    uniform = []
    for m in range(2, 9):
        for k in range(1, m):
            K = {S for S in range(1 << m) if S.bit_count() <= k}
            by_degree = check(m, K)
            assert intersection_generated(m, K)
            uniform.append({'m': m, 'k': k, 'degree': max(by_degree),
                            'relations': sum(by_degree.values()), 'by_degree': dict(by_degree)})
    counts['uniform_cases'] = len(uniform)
    print('uniform cases:', len(uniform), flush=True)

    graph_count = 0
    for m in range(2, 6):
        pairs = [(1 << i) | (1 << j) for i, j in combinations(range(m), 2)]
        for mask in range((1 << len(pairs)) - 1):  # Exclude complete simplex.
            K = clique_complex(m, {p for j, p in enumerate(pairs) if mask >> j & 1})
            check(m, K)
            graph_count += 1
    counts['all_flag_complexes_m2_to5'] = graph_count
    print('all small flag complexes:', graph_count, flush=True)

    binary = []
    for d in range(2, 17):
        m, K = binary_complex(d)
        by_degree = check(m, K)
        binary.append({'d': d, 'neurons': m + 2, 'faces': len(K),
                       'words': 3 + 2 * len(K), 'by_degree': dict(by_degree)})
    counts['binary_exact_dimension_cases'] = len(binary)
    print('binary cases:', len(binary), flush=True)

    out = {'status': 'PASS', 'counts': counts, 'uniform': uniform, 'binary': binary}
    output = Path(__file__).with_suffix('.json')
    output.write_text(json.dumps(out, indent=2, sort_keys=True) + '\n')
    print(json.dumps(counts, sort_keys=True), flush=True)
    print('PASS: literal canonical forms match all stated families', flush=True)


if __name__ == '__main__':
    main()
