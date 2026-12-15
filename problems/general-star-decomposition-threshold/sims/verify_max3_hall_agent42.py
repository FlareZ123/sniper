#!/usr/bin/env python3
"""Exact certificate for failure of maximum 3-matching Hall."""
from collections import Counter
from itertools import combinations
from math import comb

EDGES = (
    (0,2,7,16), (1,2,9,15), (2,10,14,15), (3,12,14,15),
    (1,5,8,15), (2,3,11,12), (6,7,9,16), (3,8,10,11),
    (3,4,8,16), (1,6,7,14), (3,5,12,13), (1,8,9,13),
    (0,1,2,4), (0,6,8,11), (4,6,10,14), (7,9,10,13),
    (6,10,11,16), (4,5,11,13), (4,12,13,16), (0,5,7,15),
    (5,9,12,14),
)
WITNESS = (0,2,3,4,6,7,9,10,12,13,17,18)
CAP2_WITNESS = (0,1,3,4,5,8,9,15,16,17,20)

def degrees(edges):
    return Counter(v for e in edges for v in e)

def main():
    assert len(EDGES) == len(set(EDGES)) == 21
    assert all(len(e) == len(set(e)) == 4 for e in EDGES)
    assert degrees(EDGES) == {0:4, **{v:5 for v in range(1,17)}}
    assert len(WITNESS) == len(set(WITNESS)) == 12
    d = degrees(EDGES[i] for i in WITNESS)
    assert max(d.values()) <= 3 and d[0] == 3
    d2 = degrees(EDGES[i] for i in CAP2_WITNESS)
    assert len(CAP2_WITNESS) == len(set(CAP2_WITNESS)) == 11
    assert d2[0] <= 2 and max(d2.values()) <= 3
    through0 = {i for i,e in enumerate(EDGES) if 0 in e}
    not0 = tuple(i for i in range(len(EDGES)) if i not in through0)
    incident = [sum(1<<i for i,e in enumerate(EDGES) if v in e) for v in range(17)]
    checked = 0
    for k in range(3):
        for a in combinations(sorted(through0), k):
            mask_a = sum(1<<i for i in a)
            for b in combinations(not0, 12-k):
                mask = mask_a | sum(1<<i for i in b)
                checked += 1
                assert any((mask & incident[v]).bit_count() >= 4 for v in range(1,17)), (a,b)
    assert checked == sum(comb(4,k)*comb(17,12-k) for k in range(3)) == 172380
    copies = tuple(tuple(tuple(3+17*j+v for v in e) for e in EDGES) for j in range(5))
    links = tuple((0,1,2,3+17*j) for j in range(5))
    H = tuple(e for copy in copies for e in copy) + links
    A = tuple(copy[i] for copy in copies for i in WITNESS)
    assert len(H) == len(set(H)) == 110 and degrees(H) == dict.fromkeys(range(88),5)
    assert len(A) == 60 and max(degrees(A).values()) <= 3
    assert all(t + 11*t + 12*(5-t) == len(A) for t in range(4))
    S = {0,1,2}
    aset = set(A)
    B = tuple(e for e in H if e not in aset)
    demand = sum(3-degrees(A)[v] for v in S)
    neighbors = sum(bool(set(e)&S) for e in B)
    overlap = sum(max(0,len(set(e)&S)-1) for e in B)
    assert (demand,neighbors,overlap) == (9,5,10) and overlap > 2*len(S)
    print(f'PASS: {checked:,} cap-2 size-12 subsets excluded; gadget optima 12 and 11.')
    print(f'PASS: simple 4-uniform 5-regular H, n={len(degrees(H))}, m={len(H)}, maximum |A|={len(A)}.')
    print(f'FAILURE of Hall: {demand} slots, {neighbors} neighbors, overlap {overlap} > {2*len(S)}.')

if __name__ == '__main__':
    main()
