"""Independent exact verification of the ten-index covariance completions.

This program imports no search code. It reconstructs prescribed entries
using literal positive integers and divisibility. It ignores supplied LDL
pivots and numerical optimization output. A pivoted fraction-free Schur
test checks the complete rational matrices, including level-kernel cases.

By default this checks the compact publication data and compares its full
orbit set against the independent sibling Redelmeier enumerator. Pass
--raw to verify the original JSON-lines search output instead.
"""

from collections import Counter
from fractions import Fraction
from hashlib import sha256
from math import lcm
from pathlib import Path
import json
import time


ROOT = Path(__file__).with_name('grid_search96')


def shape_key(raw):
    assert isinstance(raw, list) and len(raw) == 10
    assert all(isinstance(p, list) and len(p) == 2
               and all(type(t) is int for t in p) for p in raw)
    key = tuple(tuple(p) for p in raw)
    assert key == tuple(sorted(key)) and len(set(key)) == 10
    assert min(p[0] for p in key) == min(p[1] for p in key) == 0
    xmax, ymax = max(p[0] for p in key), max(p[1] for p in key)
    reflected = tuple(sorted((xmax-r, ymax-s) for r, s in key))
    assert key <= reflected
    todo = {key[0]}
    seen = set()
    while todo:
        r, s = todo.pop()
        seen.add((r, s))
        todo.update(q for q in ((r-1,s),(r+1,s),(r,s-1),(r,s+1))
                    if q in key and q not in seen)
    assert len(seen) == 10
    return key


def fraction_free_psd(M):
    """Return exact rank if PSD, else None; use positive diagonal pivots.

    Multiply by a positive common denominator. At a positive pivot p,
    replace the remaining block B by (p B - v v^T)/previous_pivot.
    The divisor is positive, so this is a positive multiple of a Schur
    complement. Bareiss divisibility is checked at every entry. If every
    diagonal is zero, PSD is equivalent to the entire block being zero.
    Thus no division by a zero pivot or floating sign test is possible.
    """
    n = len(M)
    assert all(len(row) == n for row in M)
    assert all(M[i][j] == M[j][i] for i in range(n) for j in range(n))
    denominator = lcm(*(x.denominator for row in M for x in row))
    B = [[int(x*denominator) for x in row] for row in M]
    previous_pivot = 1
    rank = 0
    while B:
        size = len(B)
        diagonal = [B[i][i] for i in range(size)]
        if min(diagonal) < 0:
            return None
        if max(diagonal) == 0:
            return rank if all(x == 0 for row in B for x in row) else None
        chosen = max(range(size), key=lambda i: diagonal[i])
        order = [chosen] + [i for i in range(size) if i != chosen]
        B = [[B[i][j] for j in order] for i in order]
        pivot = B[0][0]
        assert pivot > 0 and previous_pivot > 0
        remaining = []
        for i in range(1, size):
            row = []
            for j in range(1, size):
                numerator = pivot*B[i][j] - B[i][0]*B[0][j]
                quotient, remainder = divmod(numerator, previous_pivot)
                assert remainder == 0
                row.append(quotient)
            remaining.append(row)
        previous_pivot = pivot
        B = remaining
        rank += 1
    return rank


def reconstructed_matrix(record, key):
    indices = [4**r * 6**s for r, s in key]
    assert len(set(indices)) == len(indices)
    M = [[Fraction(int(i == j)) for j in range(10)] for i in range(10)]
    unknown = []
    for i in range(10):
        for j in range(i+1, 10):
            small, large = sorted((indices[i], indices[j]))
            quotient, remainder = divmod(large, small)
            if remainder:
                unknown.append((i, j))
            else:
                value = Fraction(1, 2) if quotient in (4, 6) else Fraction(0)
                M[i][j] = M[j][i] = value
    if record['status'] == 'exact-level-kernel':
        levels = [r+s for r, s in key]
        completed = [[Fraction(1 if levels[i] == levels[j] else 0)
                      + Fraction(1, 2)*int(abs(levels[i]-levels[j]) == 1)
                      for j in range(10)] for i in range(10)]
        # Compare with EVERY literal divisibility prescription, including
        # zeros. The record's bad9 flag is not trusted or used.
        free = set(unknown)
        for i in range(10):
            for j in range(i, 10):
                if (i, j) not in free:
                    assert completed[i][j] == M[i][j]
        return completed, unknown
    assert record['status'] in ('exact-zero', 'exact-psd')
    values = (record['certificate']['unknown_values']
              if 'certificate' in record else ['0']*len(unknown))
    assert len(values) == len(unknown)
    for (i, j), raw in zip(unknown, values):
        value = Fraction(raw)
        assert abs(value) <= 1
        if record['status'] == 'exact-zero':
            assert value == 0
        M[i][j] = M[j][i] = value
    return M, unknown


def verifier_self_checks():
    def mat(rows):
        return [[Fraction(x) for x in row] for row in rows]
    assert fraction_free_psd(mat([[1,1],[1,1]])) == 1
    assert fraction_free_psd(mat([[0,0],[0,1]])) == 1
    assert fraction_free_psd(mat([[0,1],[1,0]])) is None
    assert fraction_free_psd(mat([[1,2],[2,1]])) is None
    assert fraction_free_psd(mat([[0,0],[0,0]])) == 0
    assert fraction_free_psd(mat([[2,1],[1,2]])) == 2


def verify_eleven_obstruction():
    """Agent41's literal certificate, independently expanded here.

    Source: results/eleven-variable-obstruction.md, frozen proof blob
    dd0aeb74fa11393c5beac2a46b4ca2eb5f3e01ff. This is the upper bound;
    the exhaustive ten-point completions provide the new lower bound.
    """
    indices = [3,18,72,108,432,648,2592,3888,15552,93312,559872]
    A = [-185,370,-240,-315,500,0,-448,192,192,-128,64]
    B = [-80,160,180,-420,0,500,-336,-256,444,-296,148]
    total = sum(a*a+b*b for a,b in zip(A,B))
    unknown = []
    for i in range(11):
        for j in range(i+1,11):
            quotient, remainder = divmod(indices[j],indices[i])
            coefficient = A[i]*A[j]+B[i]*B[j]
            if remainder:
                assert coefficient == 0
                unknown.append([indices[i],indices[j]])
            elif quotient in (4,6):
                total += coefficient
    assert unknown == [[72,108],[432,648],[2592,3888]]
    assert total == -3750
    return {'size':11,'variance_sum':total,'unspecified_pairs_cancelled':unknown}


def compact_records(path):
    data = json.loads(path.read_text())
    assert data['format'] == 'grid-covariance-v1'
    assert data['size'] == data['stride'] == 10
    table = data['value_table']
    assert len(set(map(Fraction, table))) == len(table)
    for mask_string, payload in data['cases']:
        mask = int(mask_string, 16)
        assert 0 < mask < 1 << 100 and mask.bit_count() == 10
        points = sorted([k % 10, k // 10] for k in range(100) if mask & (1 << k))
        if payload == 'L':
            yield {'shape': points, 'status': 'exact-level-kernel'}
        elif payload == 'Z':
            yield {'shape': points, 'status': 'exact-zero'}
        else:
            assert isinstance(payload, list)
            assert all(type(k) is int and 0 <= k < len(table) for k in payload)
            yield {'shape': points, 'status': 'exact-psd',
                   'certificate': {'unknown_values': [table[k] for k in payload]}}


def main():
    import argparse
    parser = argparse.ArgumentParser()
    parser.add_argument('--raw', action='store_true')
    parser.add_argument('--report', help='Optional report path; default is stdout only')
    args = parser.parse_args()
    started = time.monotonic()
    verifier_self_checks()
    eleven = verify_eleven_obstruction()
    if args.raw:
        animal_file = ROOT/'animals-10.json'
        certificate_file = ROOT/'certificates-10.jsonl'
        raw_animals = json.loads(animal_file.read_text())
        animals = {shape_key(raw) for raw in raw_animals}
        assert len(animals) == len(raw_animals) == 18378
        records = (json.loads(line) for line in certificate_file.read_text().splitlines())
        provenance = {'animal_file_sha256': sha256(animal_file.read_bytes()).hexdigest()}
        report_file = ROOT/'independent-verification96.json'
    else:
        from redelmeier_enumeration96 import enumerate_redelmeier
        fixed = enumerate_redelmeier(10)
        animals = set()
        for shape in fixed:
            xmax, ymax = max(r for r,s in shape), max(s for r,s in shape)
            inverse = tuple(sorted((xmax-r, ymax-s) for r,s in shape))
            animals.add(min(shape, inverse))
        assert len(fixed) == 36446 and len(animals) == 18378
        certificate_file = Path(__file__).with_name('grid-completions-agent96.json')
        records = compact_records(certificate_file)
        enumeration_file = Path(__file__).with_name('redelmeier_enumeration96.py')
        provenance = {'independent_fixed_animals': len(fixed),
                      'independent_enumerator_sha256': sha256(enumeration_file.read_bytes()).hexdigest()}
        report_file = ROOT/'compact-verification96.json'
    seen = set()
    statuses, ranks = Counter(), Counter()
    entries_checked = 0
    for record in records:
        key = shape_key(record['shape'])
        assert key in animals and key not in seen
        seen.add(key)
        M, unknown = reconstructed_matrix(record, key)
        rank = fraction_free_psd(M)
        assert rank is not None, ('Not positive semidefinite', key)
        statuses[record['status']] += 1
        ranks[rank] += 1
        entries_checked += 55-len(unknown)
    assert seen == animals
    result = {
        'accepted': True,
        'distinct_ten_point_animals_verified': len(seen),
        'literal_divisibility_constraints_checked': entries_checked,
        'completion_statuses': dict(statuses),
        'exact_matrix_rank_counts': dict(sorted(ranks.items())),
        'zero_pivot_cases_fully_checked': sum(v for r,v in ranks.items() if r<10),
        'independently_checked_upper_bound': eleven,
        **provenance,
        'certificate_file_sha256': sha256(certificate_file.read_bytes()).hexdigest(),
        'seconds': time.monotonic()-started,
    }
    if args.report:
        destination = Path(args.report)
        destination.parent.mkdir(parents=True, exist_ok=True)
        destination.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
