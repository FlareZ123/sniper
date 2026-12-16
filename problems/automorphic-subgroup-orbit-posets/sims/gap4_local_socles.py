#!/usr/bin/env python3
"""Universal local socle-action diagnostics for the 55 (7,3) primitives."""
import json
from pathlib import Path
import sys
from fractions import Fraction

BASE = Path(__file__).resolve().parent
from universal_padic15 import Series, kernel_certificate
from low_cube_socle15 import hom_system


def load_pairs(p):
    raw = json.loads((BASE / 'low_cube_gap4_pairs15.json').read_text())
    return [dict(obj, generators=[[0 if e is None else p**e for e in row]
                                 for row in obj['monomial_generators']]) for obj in raw]


def rational_rank(rows):
    if not rows:
        return 0
    a = [[Fraction(x) for x in row] for row in rows]
    k = 0
    for j in range(len(a[0])):
        pivot = next((i for i in range(k, len(a)) if a[i][j]), None)
        if pivot is None:
            continue
        a[k], a[pivot] = a[pivot], a[k]
        u = a[k][j]
        a[k] = [x/u for x in a[k]]
        for i in range(k+1, len(a)):
            u = a[i][j]
            if u:
                a[i] = [x-u*y for x,y in zip(a[i],a[k])]
        k += 1
    return k


def local_data(obj, transpose_top=False):
    n = len(obj['exps'])
    q = Series.variable(7)
    rows, nvars, length = hom_system(obj, obj, q)
    answer = kernel_certificate(rows, nvars, length, list(range(n*n)))
    algebra = []
    for v in answer['residue_basis']:
        if transpose_top:
            a = [[v[j*n+i] if obj['exps'][j] <= obj['exps'][i] else 0
                  for j in range(n)] for i in range(n)]
        else:
            a = [[v[i*n+j] if obj['exps'][i] >= obj['exps'][j] else 0
                  for j in range(n)] for i in range(n)]
        if any(any(row) for row in a):
            algebra.append(a)
    upper = all(not a[i][j] for a in algebra for i in range(n) for j in range(i))
    common = all(a[i][i] == a[0][0] for a in algebra for i in range(n))
    steps = [next((k for k, a in enumerate(algebra) if abs(a[j-1][j]) == 1), None)
             for j in range(1,n)]
    rank = rational_rank([[x for row in a for x in row] for a in algebra])
    return dict(name=obj['name'], exps=obj['exps'], socle_dimension=n,
                end_socle_image_rank=rank, upper_triangular=upper,
                common_diagonal=common, adjacent_unit_witnesses=steps,
                uniserial_flag_certified=upper and common and all(k is not None for k in steps),
                full_upper_dimension=rank == 1+n*(n-1)//2,
                matrices=algebra)


if __name__ == '__main__':
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--transpose-top', action='store_true')
    args = parser.parse_args()
    ps = load_pairs(Series.variable(7))
    data = [local_data(obj, args.transpose_top) for obj in ps]
    target = BASE / ('gap3_dual_local_actions.json' if args.transpose_top else 'gap4_local_socles.json')
    target.write_text(json.dumps(data, indent=2)+'\n')
    print('primitives',len(data),'flag passes',sum(x['uniserial_flag_certified'] for x in data))
    for x in data:
        if not x['uniserial_flag_certified']:
            print(json.dumps({k:v for k,v in x.items() if k != 'matrices'}))
