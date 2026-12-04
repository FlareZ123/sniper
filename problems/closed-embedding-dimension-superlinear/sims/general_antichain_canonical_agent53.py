"""Exact small diagnostic for arbitrary-antichain canonical forms.

The direct RF enumerator uses only codewords and one-literal deletion tests.
The predicted form is computed separately from facet closure and nonfaces.
No geometric or extremal conclusion is inferred from this finite diagnostic.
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
    value = mask
    while True:
        yield value
        if not value:
            break
        value = (value - 1) & mask


def source(m, facets):
    intersections = set()
    for facet in facets:
        intersections |= {facet} | {facet & old for old in intersections}
    full, y, z = (1 << m) - 1, 1 << m, 1 << (m + 1)
    code = {0, full, full | y}
    code |= {s | y for s in intersections}
    code |= {s | y | z for s in intersections}
    assert len(code) == 3 + 2 * len(intersections)
    return code, intersections


def direct_canonical(code, n):
    full = (1 << n) - 1

    def valid(a, b):
        return all(word & a != a or word & b for word in code)

    answer = set()
    for a in range(1, full + 1):
        for b in submasks(full ^ a):
            if not valid(a, b):
                continue
            if any(valid(a ^ bit, b) for bit in bits(a)):
                continue
            if any(valid(a, b ^ bit) for bit in bits(b)):
                continue
            answer.add((a, b))
    return answer


def predicted_canonical(m, facets):
    full, y, z = (1 << m) - 1, 1 << m, 1 << (m + 1)

    def face(a):
        return any(f & a == a for f in facets)

    def closure(a):
        if not a:
            return 0
        cap = full
        for f in facets:
            if f & a == a:
                cap &= f
        return cap

    common = full
    for f in facets:
        common &= f
    ans = {(z, y)}
    ans |= {(head, j) for j in bits(common) for head in (y, z)}
    for a in range(1, full + 1):
        for j in bits(closure(a) & (full ^ a)):
            if all(not closure(a ^ i) & j for i in bits(a)):
                ans.add((a, j))
    ans |= {(i, y | j) for i in bits(full) for j in bits(full ^ i)
            if not closure(i) & j}
    ans |= {(t | z, 0) for t in range(1, full + 1) if not face(t)
            and all(face(t ^ i) for i in bits(t))}
    return ans


def check(m, facets):
    code, intersections = source(m, facets)
    actual = direct_canonical(code, m + 2)
    predicted = predicted_canonical(m, facets)
    assert actual == predicted, {
        'm': m, 'facets': facets, 'missing': sorted(actual - predicted),
        'spurious': sorted(predicted - actual)}
    histogram = Counter(a.bit_count() + b.bit_count() for a, b in actual)
    return {'base_labels': m, 'facets': list(facets), 'words': len(code),
            'intersection_count': len(intersections),
            'canonical_count': len(actual), 'degree': max(histogram),
            'degree_histogram': dict(sorted(histogram.items()))}, actual


def antichains(m):
    subsets = range(1, (1 << m) - 1)
    for size in range(2, 1 << m):
        for family in combinations(subsets, size):
            if all(a & b not in (a, b) for a, b in combinations(family, 2)):
                yield family


def main():
    summaries = []
    for m in range(2, 5):
        count, by_degree, largest_cubic = 0, Counter(), 0
        for facets in antichains(m):
            row, _ = check(m, facets)
            count += 1
            by_degree[row['degree']] += 1
            if row['degree'] == 3:
                largest_cubic = max(largest_cubic, len(facets))
        summaries.append({'base_labels': m, 'antichains_checked': count,
                          'degree_histogram': dict(sorted(by_degree.items())),
                          'largest_degree_three_facet_count': largest_cubic})
    assert [row['antichains_checked'] for row in summaries] == [1, 11, 151]
    path, _ = check(3, (0b011, 0b110))
    path_ghost, _ = check(4, (0b0011, 0b0110))
    # Base labels a,b,c,d,p,q,s; facets abcd,abp,acq,bcs.
    quartic, relations = check(7, (0b0001111, 0b0010011,
                                  0b0100101, 0b1000110))
    assert {(a, b) for a, b in relations
            if a.bit_count() + b.bit_count() > 3} == {(0b0000111, 0b0001000)}
    assert quartic['degree_histogram'] == {2: 10, 3: 63, 4: 1}
    output = {'status': 'PASS', 'all_antichains': summaries,
              'path': path, 'path_with_ghost': path_ghost,
              'flag_with_unique_quartic': quartic}
    Path(__file__).with_suffix('.json').write_text(json.dumps(output, indent=2) + '\n')
    print('PASS: all163 antichains on2..4 base labels; common/ghost cases; unique quartic flag example')
    print(json.dumps(summaries, sort_keys=True))


if __name__ == '__main__':
    main()
