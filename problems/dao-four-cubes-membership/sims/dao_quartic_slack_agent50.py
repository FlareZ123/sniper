#!/usr/bin/env python3
"""Finite arithmetic diagnostics for the quartic syzygy proof, not a proof of geometry."""
from itertools import combinations_with_replacement, product


def lane(d, l):
    w = l + 2*d - 16
    if w < 0:
        return False
    if d == 0:
        return True
    if w < 2:
        return False
    if w == 2 and (d, l) != (3, 12):
        return False
    if w == 3 and l <= 8 and d < 8:
        return False
    return True


def main():
    lanes = [(d,l) for d in range(17) for l in range(25) if lane(d,l)]
    survivors = []
    checked = 0
    for a,b,c in combinations_with_replacement(lanes,3):
        ds, ls = sum(x[0] for x in (a,b,c)), sum(x[1] for x in (a,b,c))
        if ds <= 16 and ls <= 24:
            checked += 1
            assert ds == 16, (a,b,c)
            survivors.append((a,b,c))
    assert checked > 0
    for d in range(2,8):
        assert 2*(4*d-6) > d*(d-1)
    for r in range(2,26):
        n = (1-r) % 3
        cost = 2*(r-1)+4*(n-1)
        assert cost >= 2
        assert (cost <= 3) == (r == 4)
    cases = 0
    for p,q,k,j in product(range(1,17),range(1,17),range(17),range(17)):
        if p+3*k*p*q == q+3*j*p*q:
            assert p == q and k == j
            cases += 1
    for s,a,b in product(range(1,25),range(2),range(2)):
        if (s-(b-a)) % (3*s) == 0:
            assert (s,a,b) == (1,0,1)
    print(f"PASS: {len(lanes)} scalar lanes, {checked} pooled triples, "
          f"{cases} equal-weight diagnostic cases; geometry not tested")
    for triple in survivors:
        print(triple)

if __name__ == '__main__':
    main()
