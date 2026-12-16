#!/usr/bin/env python3
"""Cap-four line theorem: unrestricted pair-repair/terminal-pair dichotomy.
Run without -O. Dependency: four_line19.py, blob
42c1666a0b1d2e67e4d193a016cd844c981a4287. No external packages.
"""
from itertools import permutations
from four_line19 import case, cc_cases, ct_cases, points
import argparse, json, time

RESIDUAL = {'CC00', 'CTS_3_12_15_18', 'CTS_6_12_15_18', 'CTS_9_12_15_18'}

def terminal_pairs(R, T, i):
    """All bijections from source tokens to missing target tokens."""
    B = dict(T)[i]
    return tuple(tuple((B ^ (1 << b)) | (1 << a)
                       for a, b in zip(points(R[i]), p))
                 for p in permutations(points(B)))

def run():
    D = []
    configs = list(cc_cases(False)) + list(ct_cases(False))
    assert len(configs) == 21
    assert RESIDUAL <= {name for name, *_ in configs}
    for name, R, T, L in configs:
        i = 0 if name.startswith('CC') else T[1][0]
        H = terminal_pairs(R, T, i) if name in RESIDUAL else ()
        D.append(case(name, R, T, L, hard=H, budget=6, disjoint=False))
    print('PROVED', len(D), 'cases;', sum(len(d[-1]) for d in D), 'DAG nodes')
    return D

if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--json', help='write finite proof DAGs for independent checking')
    args = p.parse_args()
    start = time.time()
    D = run()
    if args.json:
        with open(args.json, 'w') as f:
            json.dump(D, f, separators=(',', ':'))
    print('elapsed %.3f s' % (time.time() - start))
