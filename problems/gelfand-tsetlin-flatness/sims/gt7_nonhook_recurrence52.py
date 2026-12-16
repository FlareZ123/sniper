#!/usr/bin/env python3
"""Exact replay of the (4,2,1) seven-mark second-difference relation.

Only Python's standard library. The affine parts are triples (constant,x,y).
For every positive x,y, the seven arcs (y,x,1,1,1,1,2) are positive.
Terms omitted in the projected relation have <5 parts, or exactly five
parts of which at least four are literally 1. No other terms are omitted.
"""
from collections import Counter
from functools import lru_cache
from itertools import permutations, product

K = 7
ONE = (1, 0, 0)
ARCS = ((0, 0, 1), (0, 1, 0), ONE, ONE, ONE, ONE, (2, 0, 0))
PERMS = list(permutations(range(K)))
WITNESS = (
    (865, 810), (874, -10576), (875, -7690), (883, -5670),
    (885, 405), (936, 16386), (937, 16120), (1569, 30),
    (1691, 780), (1713, 10550), (1714, -2624), (1722, 294),
    (1731, -15190), (1733, -14500), (1739, 900), (1748, 2270),
    (2099, -1305), (2103, 9220), (2105, -780),
)
MULTIPLIER = 360


def cycles(p):
    seen = set()
    result = []
    for i in range(len(p)):
        if i not in seen:
            c = []
            j = i
            while j not in seen:
                c.append(j)
                seen.add(j)
                j = p[j]
            result.append(tuple(c))
    return result


def cycle_type(p):
    return tuple(sorted(map(len, cycles(p))))


@lru_cache(None)
def character(typ):
    # Frobenius coefficient: [z^(mu+delta)] Vandermonde * prod p_l(z).
    # mu=(4,2,1), delta=(2,1,0), target=(6,3,1).
    target = (6, 3, 1)
    answer = 0
    for d in permutations((2, 1, 0)):
        sign = (-1) ** sum(d[i] < d[j] for i in range(3) for j in range(i+1, 3))
        wanted = tuple(t-u for t, u in zip(target, d))
        if min(wanted) < 0:
            continue
        for assignment in product(range(3), repeat=len(typ)):
            powers = [0, 0, 0]
            for i, size in zip(assignment, typ):
                powers[i] += size
            if tuple(powers) == wanted:
                answer += sign
    return answer


def merge_parts(p):
    return tuple(sorted(tuple(sum(ARCS[j][u] for j in c) for u in range(3))
                        for c in cycles(p)))


def keep(key):
    return len(key) >= 5 and not (len(key) == 5 and key.count(ONE) >= 4)


def g(a, b):
    return tuple(sorted((ONE, ONE, ONE, a, b)))


def main():
    assert len(PERMS) == 5040
    assert character((1,)*7) == 35
    assert sum(character(cycle_type(p))**2 for p in PERMS) == 5040
    assert all(c >= 0 and x >= 0 and y >= 0 and c+x+y > 0 for c,x,y in ARCS)
    assert tuple(map(sum, zip(*ARCS))) == (6, 1, 1)
    assert MULTIPLIER == 2**3 * 3**2 * 5
    keys = [merge_parts(s) for s in PERMS]
    result = Counter()
    for i, weight in WITNESS:
        tau = PERMS[i]
        # chi(tau^-1 sigma)=chi(tau sigma^-1), by conjugacy and inversion.
        inv = tuple(tau.index(j) for j in range(K))
        for sig, key in zip(PERMS, keys):
            if keep(key):
                val = character(cycle_type(tuple(inv[sig[j]] for j in range(K))))
                result[key] += weight*val
    target = {
        g((0,1,0),(3,0,1)): 1,   # G(x)
        g((1,1,0),(2,0,1)): -2,  # G(x+1)
        g((2,1,0),(1,0,1)): 1,   # G(x+2)
        g((3,0,0),(0,1,1)): -1,  # -G(3)
        g((2,0,0),(1,1,1)): 2,   # 2G(2)
    }
    assert {k:v for k,v in result.items() if v} == {k:MULTIPLIER*v for k,v in target.items()}
    print('PASS: 19 integer character rows, multiplier 360, exact five-term affine identity')
    print('PASS: all length >=6 and all other length-5 projected coefficients cancel')
    print('Characters:', sorted({cycle_type(p): character(cycle_type(p)) for p in PERMS}.items()))


if __name__ == '__main__':
    main()
