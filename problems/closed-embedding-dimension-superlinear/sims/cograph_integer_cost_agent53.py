"""Small exact diagnostic for the integer-complexity compression companion.

Dynamic programming is complete because the last operation is + or *, with
both arguments smaller than the target once multiplication by 1 is removed.
It then constructs the cotree graph literally and checks all faces/facets.
This diagnostic is not needed for the analytic equivalence theorem.
"""

from itertools import combinations
import json
from pathlib import Path


def costs(limit):
    cost = [0, 1]
    witness = [None, ('one',)]
    for n in range(2, limit + 1):
        options = [(cost[a] + cost[n-a], ('add', a, n-a))
                   for a in range(1, n//2 + 1)]
        options += [(cost[a] + cost[n//a], ('mul', a, n//a))
                    for a in range(2, n) if n % a == 0]
        value, expr = min(options)
        cost.append(value)
        witness.append(expr)
    return cost, witness


def graph(n, witness):
    expr = witness[n]
    if expr[0] == 'one':
        return 1, set()
    m1, e1 = graph(expr[1], witness)
    m2, e2 = graph(expr[2], witness)
    edges = e1 | {edge << m1 for edge in e2}
    if expr[0] == 'mul':
        assert expr[1] >= 2 and expr[2] >= 2
        edges |= {(1 << i) | (1 << j)
                  for i in range(m1) for j in range(m1, m1 + m2)}
    return m1 + m2, edges


def face_check(m, edges, target):
    faces = {S for S in range(1 << m) if all((1 << i) | (1 << j) in edges
             for i, j in combinations([q for q in range(m) if S >> q & 1], 2))}
    facets = {S for S in faces if not any((S | (1 << i)) in faces
              for i in range(m) if not S >> i & 1)}
    assert len(facets) == target
    for S in faces:
        cap = (1 << m) - 1
        containing = [F for F in facets if F & S == S]
        assert containing
        for F in containing:
            cap &= F
        assert cap == S, (S, cap)
    return len(faces)


def main():
    cost, witness = costs(64)
    rows = []
    for d in range(2, 24):
        m, edges = graph(d, witness)
        assert m == cost[d]
        faces = face_check(m, edges, d)
        rows.append({'dimension': d, 'base_vertices': m, 'neurons': m + 2,
                     'faces': faces, 'root_expression': witness[d]})
    assert cost[11] == 8 and cost[33] == 11
    edges11 = {(1 << i) | (1 << j) for i in range(3) for j in range(3, 7)}
    edges11.remove((1 << 0) | (1 << 3))
    assert face_check(7, edges11, 11) == 19
    edges33 = edges11 | {(1 << i) | (1 << j)
                         for i in range(7) for j in range(7, 10)}
    assert face_check(10, edges33, 33) == 76
    out = {'status': 'PASS', 'integer_complexities_1_to64': cost[1:],
           'cotree_checks': rows,
           'noncograph_11': {'base_vertices': 7, 'neurons': 9, 'facets': 11,
                            'faces': 19, 'words': 41,
                            'deleted_edges_0_based': [[0, 3]]},
           'noncograph_33': {'base_vertices': 10, 'neurons': 12, 'facets': 33,
                            'faces': 76, 'words': 155}}
    Path(__file__).with_suffix('.json').write_text(json.dumps(out, indent=2) + '\n')
    print('PASS: exact recurrence through64; cotree/face checks d2..23; noncograph11,33', flush=True)
    print('integer complexities1..23:', cost[1:24], flush=True)


if __name__ == '__main__':
    main()
