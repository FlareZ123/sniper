"""Exact replay of the complete eleven-index covariance classification.

Only Python's standard library is needed. The fixed, independently checked
Redelmeier enumerator supplies every connected shape. Literal integer
divisibility supplies all prescriptions. Rational primal completions and
integer dual separators are both checked by exact fraction-free elimination.
No numerical optimizer, numerical margin, or saved pivot is a proof input.
"""
from __future__ import annotations

from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from math import gcd, lcm
from pathlib import Path
import argparse
import json
import time

HERE = Path(__file__).parent


def enumerate_redelmeier(n):
    """Independent anchored-frontier enumeration, not grow-and-deduplicate.

    The lexicographically least occupied vertex is anchored at (0,0).
    Skipped frontier vertices are forbidden in every later branch. This
    gives each connected translation class exactly one branch path.
    This is the frozen order-ten enumerator's general-size algorithm.
    """
    output = set()

    def visit(occupied, frontier, forbidden):
        remaining, blocked = set(frontier), set(forbidden)
        while remaining:
            p = min(remaining)
            remaining.remove(p)
            larger = occupied | {p}
            if len(larger) == n:
                xmin, ymin = min(x for x, y in larger), min(y for x, y in larger)
                representative = tuple(sorted((x-xmin, y-ymin) for x, y in larger))
                assert representative not in output
                output.add(representative)
            else:
                new = set(remaining)
                x, y = p
                for q in ((x+1,y), (x-1,y), (x,y+1), (x,y-1)):
                    allowed = q[0] > 0 or q[0] == 0 and q[1] >= 0
                    if allowed and q not in larger and q not in blocked:
                        new.add(q)
                visit(larger, new, blocked)
            blocked.add(p)

    visit(set(), {(0,0)}, set())
    return output


def fraction_free_psd(M):
    """Exact PSD/rank check by positive diagonal Schur pivots.

    Scaling by a common denominator makes the input integral. At pivot
    p>0, (pB-vv^T)/previous_pivot is a positive multiple of a Schur
    complement. All divisions are required to be exact. A remaining
    block with every diagonal zero is accepted only if it is zero.
    """
    n = len(M)
    assert all(len(row) == n for row in M)
    assert all(M[i][j] == M[j][i] for i in range(n) for j in range(n))
    denominator = lcm(*(x.denominator for row in M for x in row))
    B = [[int(x*denominator) for x in row] for row in M]
    previous_pivot, rank = 1, 0
    while B:
        size = len(B)
        diagonal = [B[i][i] for i in range(size)]
        if min(diagonal) < 0:
            return None
        if max(diagonal) == 0:
            return rank if all(x == 0 for row in B for x in row) else None
        chosen = max(range(size), key=lambda i: diagonal[i])
        order = [chosen]+[i for i in range(size) if i != chosen]
        B = [[B[i][j] for j in order] for i in order]
        pivot = B[0][0]
        assert pivot > 0 and previous_pivot > 0
        remaining = []
        for i in range(1, size):
            row = []
            for j in range(1, size):
                numerator = pivot*B[i][j]-B[i][0]*B[0][j]
                quotient, remainder = divmod(numerator, previous_pivot)
                assert remainder == 0
                row.append(quotient)
            remaining.append(row)
        B, previous_pivot = remaining, pivot
        rank += 1
    return rank


def canonical(shape):
    xmax, ymax = max(r for r, s in shape), max(s for r, s in shape)
    inverse = tuple(sorted((xmax-r, ymax-s) for r, s in shape))
    return min(shape, inverse)


def decode_mask(raw):
    assert isinstance(raw, str)
    mask = int(raw, 16)
    assert 0 < mask < 1 << 121 and mask.bit_count() == 11
    shape = tuple(sorted((k % 11, k // 11) for k in range(121) if mask >> k & 1))
    assert min(r for r, s in shape) == min(s for r, s in shape) == 0
    assert canonical(shape) == shape
    return shape


def prescriptions(shape):
    indices = [4**r * 6**s for r, s in shape]
    assert len(set(indices)) == 11
    M = [[F(int(i == j)) for j in range(11)] for i in range(11)]
    free = []
    for i in range(11):
        for j in range(i+1, 11):
            low, high = sorted((indices[i], indices[j]))
            q, rem = divmod(high, low)
            if rem:
                free.append((i, j))
            else:
                M[i][j] = M[j][i] = F(1, 2) if q in (4, 6) else F(0)
    return M, free


def primal(shape, row, table):
    M, free = prescriptions(shape)
    code = row[1]
    if code == 'L':
        assert len(row) == 2
        levels = [r+s for r, s in shape]
        C = [[F(1) if levels[i] == levels[j] else
              F(1, 2) if abs(levels[i]-levels[j]) == 1 else F(0)
              for j in range(11)] for i in range(11)]
        free_set = set(free)
        for i in range(11):
            for j in range(i, 11):
                if (i, j) not in free_set:
                    assert C[i][j] == M[i][j]
        M = C
    elif code == 'Z':
        assert len(row) == 2
    else:
        assert code == 'P' and len(row) == 3
        assert len(row[2]) == len(free)
        for (i, j), k in zip(free, row[2]):
            assert type(k) is int and 0 <= k < len(table)
            M[i][j] = M[j][i] = table[k]
    rank = fraction_free_psd(M)
    assert rank is not None, ('non-PSD completion', row[0])
    return rank, 66-len(free)


def dual(shape, row, duals):
    assert len(row) == 3 and row[1] == 'D'
    k = row[2]
    assert type(k) is int and 0 <= k < len(duals)
    lower = duals[k]
    assert isinstance(lower, list) and len(lower) == 66
    assert all(type(x) is int for x in lower)
    Q = [[F(0) for j in range(11)] for i in range(11)]
    offset = 0
    for i in range(11):
        for j in range(i+1):
            Q[i][j] = Q[j][i] = F(lower[offset])
            offset += 1
    M, free = prescriptions(shape)
    assert all(Q[i][j] == 0 for i, j in free)
    rank = fraction_free_psd(Q)
    assert rank is not None, ('non-PSD separator', row[0])
    pairing = sum(M[i][j]*Q[i][j] for i in range(11) for j in range(11))
    assert pairing < 0, ('nonnegative pairing', row[0], pairing)
    return rank, pairing, 66-len(free)


def colors(shape):
    M, free = prescriptions(shape)
    A = [[3 if i == j else int(2*M[i][j]) for j in range(11)] for i in range(11)]
    for i, j in free:
        A[i][j] = A[j][i] = 2
    return A


def degree_signature(A):
    counts = Counter((sum(x == 1 for x in row), sum(x == 2 for x in row)) for row in A)
    return tuple((p, f, count) for (p, f), count in sorted(counts.items()))


def verify_types(data, failures):
    types = data['obstruction_types']
    assert len(types) == 7
    signatures, classified = set(), set()
    multiplicities = []
    for group in types:
        rep = decode_mask(group['representative'])
        assert rep in failures
        A = colors(rep)
        signature = degree_signature(A)
        assert signature == tuple(map(tuple, group['degree_signature']))
        assert signature not in signatures
        signatures.add(signature)
        assert sum(A[i][j] == 1 for i in range(11) for j in range(i+1, 11)) == group['positive_edges']
        assert sum(A[i][j] == 2 for i in range(11) for j in range(i+1, 11)) == group['free_pairs']
        multiplicities.append(len(group['members']))
        for code, permutation in group['members']:
            key = decode_mask(code)
            assert key in failures and key not in classified
            classified.add(key)
            assert sorted(permutation) == list(range(11))
            B = colors(key)
            assert all(A[i][j] == B[permutation[i]][permutation[j]]
                       for i in range(11) for j in range(11))
    assert classified == failures
    assert multiplicities == [1, 1, 2, 1, 1, 2, 8]

    # Match the original Agent41 eleven-index witness to the seventh type.
    original = [3,18,72,108,432,648,2592,3888,15552,93312,559872]
    original_shape = []
    for value in original:
        q, rem = divmod(value, 3)
        assert rem == 0
        a = b = 0
        while q % 2 == 0:
            q //= 2
            a += 1
        while q % 3 == 0:
            q //= 3
            b += 1
        assert q == 1 and (a-b) % 2 == 0
        original_shape.append(((a-b)//2, b))
    original_key = canonical(tuple(sorted(original_shape)))
    assert original_key in {decode_mask(code) for code, _ in types[6]['members']}
    return multiplicities


def minimum_largest_integer(failures):
    candidates = []
    for shape in failures:
        xmax, ymax = max(r for r, s in shape), max(s for r, s in shape)
        for orientation in (shape, tuple((xmax-r, ymax-s) for r, s in shape)):
            indices = [4**r*6**s for r, s in orientation]
            common = gcd(*indices)
            primitive = sorted(n//common for n in indices)
            candidates.append((primitive[-1], primitive))
    bound, example = min(candidates)
    assert bound == 7776
    assert example == [1,4,6,24,36,144,216,864,1296,5184,7776]
    assert sum(value == bound for value, _ in candidates) == 1
    return bound, example


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('data', nargs='?', default=str(HERE/'grid11-classification-agent96-manifest.json'))
    parser.add_argument('--output')
    args = parser.parse_args()
    started = time.monotonic()
    path = Path(args.data)
    raw = path.read_bytes()
    data = json.loads(raw)
    assert data['format'] == 'grid-covariance-sharded-classification-v1'
    assert data['size'] == data['stride'] == 11
    table = [F(x) for x in data['value_table']]
    assert len(set(table)) == len(table)
    assert all(abs(x) <= 1 for x in table)
    fixed = enumerate_redelmeier(11)
    animals = {canonical(shape) for shape in fixed}
    assert len(fixed) == 135268 and len(animals) == 67792
    seen = set()
    codes, ranks, dual_ranks = Counter(), Counter(), Counter()
    pairing_distribution = Counter()
    constraints = 0
    used_duals = set()
    failures = set()
    records = []
    for shard in data['shards']:
        name = shard['file']
        assert Path(name).name == name
        content = path.with_name(name).read_bytes()
        assert len(content) == shard['bytes']
        assert sha256(content).hexdigest() == shard['sha256']
        decoded = json.loads(content)
        assert decoded['format'] == 'grid-covariance-shard-v1' and decoded['size'] == 11
        assert len(decoded['cases']) == shard['cases']
        records.extend(decoded['cases'])
    for row in records:
        assert isinstance(row, list)
        key = decode_mask(row[0])
        assert key in animals and key not in seen
        seen.add(key)
        codes[row[1]] += 1
        if row[1] == 'D':
            rank, pairing, count = dual(key, row, data['duals'])
            dual_ranks[rank] += 1
            pairing_distribution[str(pairing)] += 1
            used_duals.add(row[2])
            failures.add(key)
        else:
            rank, count = primal(key, row, table)
            ranks[rank] += 1
        constraints += count
    assert seen == animals
    assert used_duals == set(range(len(data['duals'])))
    assert codes['D'] == 16
    multiplicities = verify_types(data, failures)
    largest, smallest_example = minimum_largest_integer(failures)
    result = {
        'accepted': True,
        'fixed_animals': len(fixed),
        'central_inversion_orbits': len(animals),
        'completable_orbits': sum(ranks.values()),
        'noncompletable_orbits': sum(dual_ranks.values()),
        'status_counts': dict(sorted(codes.items())),
        'primal_ranks': dict(sorted(ranks.items())),
        'dual_ranks': dict(sorted(dual_ranks.items())),
        'negative_pairing_distribution': dict(sorted(pairing_distribution.items())),
        'literal_divisibility_constraints_checked': constraints,
        'prescription_matrix_types': len(multiplicities),
        'type_orbit_multiplicities': multiplicities,
        'minimum_largest_index_among_eleven_index_obstructions': largest,
        'unique_minimizing_integer_set': smallest_example,
        'manifest_sha256': sha256(raw).hexdigest(),
        'shards': data['shards'],
        'classification_verifier_sha256': sha256(Path(__file__).read_bytes()).hexdigest(),
        'seconds': round(time.monotonic()-started, 6),
    }
    print(json.dumps(result, indent=2))
    if args.output:
        Path(args.output).write_text(json.dumps(result, indent=2)+'\n')


if __name__ == '__main__':
    main()
