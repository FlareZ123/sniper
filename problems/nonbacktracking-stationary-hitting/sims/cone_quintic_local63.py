#!/usr/bin/env python3
"""Exact integral local inverse certificates for all noncomplete five-vertex graphs."""
from collections import Counter
from hashlib import sha256
from itertools import combinations
import argparse
import json
from pathlib import Path

import sympy as sp


def build():
    x = sp.Symbol('x')
    edges = list(combinations(range(5), 2))
    all_factors = set()
    types = Counter()
    for mask in range((1 << len(edges)) - 1):
        adjacency = sp.zeros(5)
        for bit, (i, j) in enumerate(edges):
            if mask & (1 << bit):
                adjacency[i, j] = adjacency[j, i] = 1
        polynomial = sp.Poly((-adjacency).charpoly(x).as_expr(), x, domain=sp.ZZ).sqf_part()
        assert polynomial.LC() == 1
        # Verify the needed identity directly over the integers, before any
        # specialization to a finite field. Symmetric diagonalizability is
        # consequently not an assumption in the finite-characteristic use.
        residue = sp.zeros(5)
        for coefficient in polynomial.all_coeffs():
            residue = residue * (-adjacency) + coefficient * sp.eye(5)
        assert residue == sp.zeros(5)
        factors = []
        for factor, exponent in sp.factor_list(polynomial)[1]:
            assert exponent == 1 and factor.LC() == 1
            coefficients = tuple(int(c) for c in factor.all_coeffs())
            all_factors.add(coefficients)
            factors.append(coefficients)
        types[tuple(sorted(factors, key=lambda c: (len(c), c)))] += 1
    ordered = sorted(all_factors, key=lambda c: (len(c), c))
    ids = {coefficients: i for i, coefficients in enumerate(ordered)}
    result = {
        'matrix_count': sum(types.values()),
        'local_types': len(types),
        'factor_count': len(ordered),
        'factors': [
            {'coefficients': list(c), 'polynomial': str(sp.Poly.from_list(c, x).as_expr())}
            for c in ordered
        ],
        'types': sorted(
            [{'factor_ids': sorted(ids[c] for c in factors), 'labeled_graphs': count}
             for factors, count in types.items()],
            key=lambda item: item['factor_ids']),
    }
    assert (result['matrix_count'], result['local_types'], result['factor_count']) == (1023, 31, 27)
    assert all(sum(len(ordered[i])-1 for i in item['factor_ids']) <= 5 for item in result['types'])
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', default='cone-quintic-local63-output.json')
    parser.add_argument('--compare')
    args = parser.parse_args()
    result = build()
    if args.compare:
        reference = json.loads(Path(args.compare).read_text())
        reference['types'] = sorted(
            [{'factor_ids': sorted(item['factor_ids']), 'labeled_graphs': item['labeled_graphs']}
             for item in reference['types']], key=lambda item: item['factor_ids'])
        assert result == reference
    Path(args.output).write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({'all_pass': True, 'matrices': result['matrix_count'],
                      'types': result['local_types'], 'irreducible_factors': result['factor_count'],
                      'source_sha256': sha256(Path(__file__).read_bytes()).hexdigest()}))
