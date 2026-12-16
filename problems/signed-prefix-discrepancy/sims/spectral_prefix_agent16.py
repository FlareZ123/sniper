#!/usr/bin/env python3
"""Exact diagnostics for the two-reservoir signed-prefix proof.
No test of the infinitary phase extraction or spectral theorem is claimed.
"""
from fractions import Fraction as F
from random import Random

R = F(297, 1000)
DELTA = ETA = F(1, 20000)
assert 2*R*(1+R)**2 < 1 < 2*F(298, 1000)*(1+F(298, 1000))**2
assert (2*R+DELTA+ETA)*(1+R)**2 < 1
GAMMA = DELTA+R*(1+DELTA)
K = 1
while GAMMA > ETA*((1+DELTA)**K-1):
    K *= 2
assert K >= 2
# For finite experiments use adaptive blocks with exact old-deletion budget.
def check(a, chosen):
    S = 0
    bins = [0, 0]
    last = [0, 0]
    R0 = 0
    j = -1
    block_mass = 0
    block_start = 0
    deletion = False
    block_prev = 0
    ncheck = endpoints = 0
    for i, b in enumerate(a):
        if i >= 12:
            assert b <= R*S
            if block_mass == 0:
                j += 1
                block_start = S
                block_prev = R0
                deletion = bool(chosen(j, block_start, R0))
                if deletion:
                    assert R0 <= ETA*S
            m = min(bins)
            assert R*S <= m, (i, S, bins, b)
            ncheck += 1
            if deletion:
                assert block_prev+block_mass <= (ETA+DELTA)*S
            block_mass += b
            if deletion:
                R0 += b
            if block_mass >= DELTA*block_start:
                if deletion:
                    endpoints += 1
                block_mass = 0
        else:
            deletion = False
        if not deletion:
            k = 0 if bins[0] <= bins[1] else 1
            assert i < 12 or b <= bins[k]
            bins[k] += b
            last[k] = b
        S += b
    return ncheck, endpoints
def main():
    rng = Random(20261202)
    checks = ends = 0
    for variant in range(600):
        a = [1]*12
        S = 12
        for i in range(220):
            cap = (R.numerator*S)//R.denominator
            if variant % 4 == 0:
                b = cap
            elif variant % 4 == 1:
                b = rng.randint(1, cap)
            elif variant % 4 == 2:
                b = cap if rng.randrange(3) else 1
            else:
                b = rng.randint(max(1, cap//2), cap) if i%7 else 1
            a.append(b)
            S += b
        z = check(a, lambda j,S,R0: R0<=ETA*S and j>=3 and rng.randrange(4)==0)
        checks += z[0]
        ends += z[1]
    padded = 0
    for B in range(1, 101):
        for w in range(1, int(R*B)+1):
            for e in range(1, int(R*(B+w))+1):
                assert B+w+e <= (1+R)**2*B
                padded += 1
    print(f'{checks} retained/deleted prefix checks; {ends} deleted endpoints; {padded} exact padded states PASS')
    print('strict threshold inequalities PASS')
if __name__ == '__main__':
    main()
