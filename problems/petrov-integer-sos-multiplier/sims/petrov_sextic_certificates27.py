#!/usr/bin/env python3
"""Exact compact integer-SOS certificates for Agent25's Petrov sextic.

Agent27 supplies the optimized parametric upper family and the exact m=3
seven-square certificate. All arithmetic and all coefficient checks are exact.
Weights denote literal repeated squares; the displayed polynomial has degree6.
"""

import argparse
import json
from math import isqrt


def verify(record):
    m, N = record['m'], record['N']
    if type(m) is not int or m < 2 or type(N) is not int or N <= 0:
        raise ValueError('the certificate requires m>=2 and a positive integer multiplier')
    D = m*m - 1
    target = [N*m, N, N*D*D, 0, -2*N*D, 0, N]
    actual = [0]*7
    count = 0
    for term in record['terms']:
        weight, coeffs = term['multiplicity'], term['coefficients']
        if type(weight) is not int or weight <= 0 or len(coeffs) > 4:
            raise ValueError('invalid integer-polynomial square')
        if any(type(x) is not int for x in coeffs):
            raise ValueError('nonintegral coefficient')
        count += weight
        for i, a in enumerate(coeffs):
            for j, b in enumerate(coeffs):
                actual[i+j] += weight*a*b
    if actual != target:
        raise ValueError('literal polynomial coefficient identity failed')
    return {'coefficient_check': 'pass', 'coefficients': actual,
            'number_of_literal_squares': count}


def optimized(m):
    if type(m) is not int or m < 2:
        raise ValueError('m must be an integer at least2')
    D = m*m - 1
    c = isqrt(2*m*m - 2) - m
    A = 2*m*m - 4*c*m - 2*c*c - 3
    K = m*m - 4*c*c - 2
    N = 4*c*(1+c*m) + 2*A*m
    assert 0 <= c and (m+c)**2 <= 2*m*m-2 < (m+c+1)**2
    assert 2*c <= m and A >= 1 and K >= 0 and N >= 2*m
    assert N == 4*m**3 - 8*c*m*m - 6*m + 4*c
    weighted = [(1, [-2*c, -m*m, 0, 1]),
                (2, [c*m-D, c, 1]), (A, [m, 1]),
                (K, [1]), (N-1, [0, -D, 0, 1])]
    result = {'schema': 'petrov-sextic-sos-v1', 'm': m, 'N': N,
              'construction': 'optimized integer square-root parameter',
              'c': c, 'A': A, 'K': K,
              'terms': [{'multiplicity': w, 'coefficients': p}
                        for w, p in weighted if w]}
    result.update(verify(result))
    return result


def m3_seven():
    polys = [[-5, 1, 1], [-5, 1, 1], [2, 1], [2, 9, 0, -1],
             [1, -24, 0, 3], [-1, -24, 0, 3], [0, -8, 0, 1]]
    result = {'schema': 'petrov-sextic-sos-v1', 'm': 3, 'N': 20,
              'construction': 'exact least multiplier and seven squares at m=3',
              'terms': [{'multiplicity': 1, 'coefficients': p} for p in polys]}
    result.update(verify(result))
    return result


def self_check():
    parameters = [2, 3, 4, 5, 10, 100, 1000, 10**20+3]
    for m in parameters:
        verify(optimized(m))
    verify(m3_seven())
    damaged = optimized(4)
    damaged['terms'][0]['coefficients'][0] += 1
    try:
        verify(damaged)
    except ValueError:
        pass
    else:
        raise AssertionError('damaged certificate was accepted')
    return {'status': 'pass', 'exact_certificates': len(parameters)+1,
            'damaged_certificate_rejected': True}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('m', type=int, nargs='?')
    parser.add_argument('--m3-seven', action='store_true')
    parser.add_argument('--self-check', action='store_true')
    args = parser.parse_args()
    if args.self_check:
        result = self_check()
    elif args.m3_seven:
        result = m3_seven()
    elif args.m is not None:
        result = optimized(args.m)
    else:
        parser.error('specify m, --m3-seven, or --self-check')
    print(json.dumps(result, indent=2, sort_keys=True))
