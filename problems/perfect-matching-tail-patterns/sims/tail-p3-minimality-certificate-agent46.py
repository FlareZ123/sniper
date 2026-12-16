#!/usr/bin/env python3
"""Exact obstruction to universal p=1 or p=2 in the fixed tail core.

This standalone certificate enumerates the 3^5 core states for K=1 and
epsilon=(+1). For each state it multiplies the five attached-leaf factors,
truncated at degree two. It imports no author or previous review program.
"""

from argparse import ArgumentParser
from itertools import product
from math import comb
from pathlib import Path
import json


WEIGHTS = (48, 48, 16, 8, 9)
PREFERRED = (1, 1, -1, -1, -1)
# A1, A2, their two pendant B vertices, and the connector B.
ARROWS = ((0, 2), (1, 3), (0, 4), (1, 4))


def multiply_truncated(a, b, degree):
    out = [0] * (degree + 1)
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            if i + j <= degree:
                out[i + j] += ai * bj
    return out


def core_states():
    result = []
    for state in product((0, 1, -1), repeat=5):
        zeros = state.count(0)
        if zeros > 2:
            continue
        if any(state[a] == 1 and state[b] == -1 for a, b in ARROWS):
            continue
        choices = tuple(2 if s == 0 or s == preferred else 1
                        for s, preferred in zip(state, PREFERRED))
        result.append((zeros, choices))
    return result


def coefficients(p, states):
    answer = [0, 0, 0]
    for zeros, choices in states:
        degree = 2 - zeros
        polynomial = [1]
        for weight, nonempty_choices in zip(WEIGHTS, choices):
            leaves = p * weight
            factor = [comb(leaves, k) * nonempty_choices ** (leaves - k)
                      for k in range(min(degree, leaves) + 1)]
            polynomial = multiply_truncated(polynomial, factor, degree)
        for holes, value in enumerate(polynomial):
            answer[zeros + holes] += value
    return answer


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--reference', type=Path)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    states = core_states()
    reference = None
    if args.reference:
        raw = json.loads(args.reference.read_text())
        assert raw['pattern'] == [1] and raw['R'] == 2
        assert raw['weights'] == list(WEIGHTS)
        reference = {case['p']: case for case in raw['cases']}
    cases = []
    for p in (1, 2):
        s0, s1, s2 = coefficients(p, states)
        obstruction = s1 * s1 - s0 * s2
        assert obstruction > 0
        case = {'p': p, 'tree_order': 2 * (5 + p * sum(WEIGHTS)),
                'S0': str(s0), 'S1': str(s1), 'S2': str(s2),
                'S1_squared_minus_S0_S2': str(obstruction),
                'actual_sign_of_requested_expression': -1,
                'required_sign': 1}
        if reference is not None:
            for key in ('S0', 'S1', 'S2', 'S1_squared_minus_S0_S2'):
                assert int(reference[p][key]) == int(case[key]), (p, key)
        cases.append(case)
    result = {
        'status': 'PASS',
        'scope': 'Least positive integer universal p for the unchanged weighted construction',
        'universal_p3_dependency': '540ffaeb1391548d515110898de8129107a9e4d6',
        'pattern': [1], 'R': 2, 'weights': list(WEIGHTS),
        'arrows': [list(edge) for edge in ARROWS],
        'core_state_space': 3 ** 5,
        'legal_core_states_with_at_most_two_zeros': len(states),
        'method': 'Direct multiplication of five leaf polynomials (a+x)^(p*w)',
        'reference_matches': reference is not None,
        'cases': cases,
    }
    encoded = json.dumps(result, indent=2) + '\n'
    if args.output:
        args.output.write_text(encoded)
    else:
        print(encoded, end='')


if __name__ == '__main__':
    main()
