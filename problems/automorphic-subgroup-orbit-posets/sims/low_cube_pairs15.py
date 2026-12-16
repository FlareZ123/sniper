#!/usr/bin/env python3
"""The 27 nonzero marked indecomposables p^3 E <= M <= E[p^3].

Each record uses descending cyclic exponents and independent marked
generators. Integer entries are literal lifts, so negative entries are valid.
No finite-field or equal-characteristic substitution is involved.
"""

from itertools import combinations
import json
import sys


EXCLUDED = {
    (4,),
    (0, 4), (1, 4), (2, 4),
    (0, 1, 4), (0, 2, 4), (1, 2, 4),
}


def pairs(p):
    out = []

    def add(name, exps, generators, orders, capacity, **extra):
        out.append(dict(name=name, exps=list(exps),
                        generators=[list(g) for g in generators],
                        orders=list(orders), capacity=list(capacity), **extra))

    for t in (1, 2, 3):
        add(f'zero_{t}', [t], [], [], (1, 0), kind='zero')

    for length in (1, 2, 3):
        for heights in combinations(range(5), length):
            if heights in EXCLUDED:
                continue
            ends = [i for i in range(length)
                    if i == length - 1 or heights[i+1] != heights[i] + 1]
            exps = [heights[i] + 1 for i in reversed(ends)]
            gen = [p ** (heights[i] - i) for i in reversed(ends)]
            high = len(exps) - int(heights[0] == 0)
            low = int(not (len(exps) == 1 and length == max(exps[0]-3, 0)))
            add('pole_' + '_'.join(map(str, heights)), exps, [gen],
                [length], (high, low), kind='cyclic', heights=list(heights))

    add('top_6', [6], [[p**3]], [3], (1, 0), kind='cyclic', heights=[3,4,5])
    add('A_31_42_2', [4,2], [[p,1], [0,p]], [3,1], (1,2), kind='noncyclic')
    add('B_31_52_3', [5,2], [[p*p,1], [0,p]], [3,1], (1,1), kind='noncyclic')
    add('C_31_53_31', [5,3], [[p*p,p], [0,p*p]], [3,1], (2,1), kind='noncyclic')
    add('D_31_531_32', [5,3,1], [[p*p,p,1], [0,p*p,0]], [3,1], (2,1), kind='noncyclic')
    add('Z_32_531_31', [5,3,1], [[-p*p,p,0], [0,-p,1]], [3,2], (2,2), kind='noncyclic')
    assert len(out) == 27
    assert len({x['name'] for x in out}) == 27
    return out


if __name__ == '__main__':
    print(json.dumps(pairs(int(sys.argv[1]) if len(sys.argv)>1 else 2), indent=2))
