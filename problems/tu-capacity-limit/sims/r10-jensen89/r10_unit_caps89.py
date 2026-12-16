"""Exact certificate: global Jensen for the fully unit-capped R10 fiber.

Run with Python 3 (standard library only).  Every mathematical acceptance
uses integer arithmetic.  The 17 stored slopes give affine upper supports
to log_2 of the fiber count, with denominator at most two.
"""
import collections
import itertools
import json

A = tuple(tuple(int(i == j) for i in range(5)) for j in range(5)) + tuple(
    tuple(-int(i == j) + int(i == (j+1) % 5) + int(i == (j-1) % 5)
          for i in range(5)) for j in range(5))
CENTER = (1, 1, 1, 1, 1)

# (representative p, N(p), orbit size, denominator d, numerator w)
# The exact assertion is N(q)^d <= N(p)^d * 2^(w dot (q-p)).
CERTIFICATE = (
    ((-1,1,0,0,1), 1,20,1,(3,1,1,1,1)),
    ((-1,1,0,0,2), 1,60,1,(3,3,3,1,-1)),
    ((-1,1,0,1,2), 1,40,1,(3,3,1,-1,-1)),
    ((-1,1,1,-1,3),1,20,1,(1,1,1,1,-1)),
    ((-1,1,1,0,3), 1,120,1,(3,3,1,-1,-3)),
    ((-1,1,2,0,3), 1,60,1,(3,1,-1,-1,-1)),
    ((-1,2,-1,2,2),1,10,1,(1,1,1,-1,-1)),
    ((0,0,0,0,0),  1,2,1,(1,1,1,1,1)),
    ((-1,1,1,0,2), 2,60,1,(3,2,0,0,0)),
    ((-1,2,1,0,3), 2,30,1,(2,0,0,0,-2)),
    ((-1,2,0,1,2), 3,40,1,(2,0,1,0,0)),
    ((0,0,1,0,1),  3,10,1,(2,2,0,1,1)),
    ((0,0,2,0,2),  3,10,1,(2,2,-1,-1,0)),
    ((0,1,0,1,1),  6,10,1,(1,1,1,0,0)),
    ((0,1,1,1,2),  6,20,1,(1,1,0,-1,-1)),
    ((0,1,1,0,2),  7,20,2,(1,1,1,1,-1)),
    ((1,1,1,1,1), 12,1,1,(0,0,0,0,0)),
)

def determinant(matrix):
    n = len(matrix)
    if not n:
        return 1
    if n == 1:
        return matrix[0][0]
    return sum((-1)**i * matrix[0][i] * determinant(
        [row[:i]+row[i+1:] for row in matrix[1:]])
        for i in range(n) if matrix[0][i])

def matrix_image(columns, vector):
    return tuple(sum(vector[j]*columns[j][i] for j in range(5))
                 for i in range(5))

def fiber_counts():
    counts = collections.Counter()
    for bits in itertools.product((0, 1), repeat=10):
        demand = tuple(sum(bits[j]*A[j][i] for j in range(10))
                       for i in range(5))
        counts[demand] += 1
    return counts

def column_automorphisms():
    """Exhaustive image-of-identity-basis construction; integer only."""
    ids = {column: i for i, column in enumerate(A)}
    maps = []
    for images in itertools.permutations(A, 5):
        permutation = []
        for column in A:
            image = matrix_image(images, column)
            if image not in ids:
                break
            permutation.append(ids[image])
        else:
            if len(set(permutation)) != 10:
                continue
            matrix = [list(row) for row in zip(*images)]
            assert abs(determinant(matrix)) == 1
            assert matrix_image(images, CENTER) == CENTER
            maps.append(images)
    assert len(set(maps)) == len(maps) == 120
    return maps

def check():
    minors = 0
    for k in range(1, 6):
        for rows in itertools.combinations(range(5), k):
            for columns in itertools.combinations(range(10), k):
                minor = [[A[j][i] for j in columns] for i in rows]
                assert abs(determinant(minor)) <= 1
                minors += 1
    assert minors == 3002
    counts = fiber_counts()
    assert len(counts) == 533 and sum(counts.values()) == 1024
    histogram = dict(sorted(collections.Counter(counts.values()).items()))
    assert histogram == {1:332, 2:90, 3:60, 6:30, 7:20, 12:1}
    transformations = column_automorphisms()
    covered = set()
    inequalities = 0
    for p, count, size, denominator, slope in CERTIFICATE:
        assert counts[p] == count
        orbit = set()
        for transform in transformations:
            displacement = matrix_image(transform, tuple(x-1 for x in p))
            for sign in (-1, 1):
                orbit.add(tuple(1+sign*x for x in displacement))
        assert len(orbit) == size
        assert not covered.intersection(orbit)
        assert all(counts[q] == count for q in orbit)
        covered.update(orbit)
        for q, other_count in counts.items():
            exponent = sum(w*(y-x) for w, x, y in zip(slope, p, q))
            left = other_count**denominator
            right = count**denominator
            if exponent >= 0:
                right <<= exponent
            else:
                left <<= -exponent
            assert left <= right, (p, q, left, right)
            inequalities += 1
    assert covered == set(counts)
    assert inequalities == 9061
    return {
        'status': 'PASS',
        'tu_minors': minors,
        'cube_assignments': sum(counts.values()),
        'feasible_integral_demands': len(counts),
        'count_histogram': histogram,
        'column_automorphisms': len(transformations),
        'orbit_representatives': len(CERTIFICATE),
        'covered_demands': len(covered),
        'exact_majorant_inequalities': inequalities,
        'largest_support_denominator': max(row[3] for row in CERTIFICATE),
    }

if __name__ == '__main__':
    print(json.dumps(check(), sort_keys=True, indent=2))
