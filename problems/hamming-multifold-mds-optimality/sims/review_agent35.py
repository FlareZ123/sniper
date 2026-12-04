#!/usr/bin/env python3
"""Independent exact replay for the 66-word witness and H(3,3) upper bound.
Run: python3 review_agent35.py. No dependencies; all arithmetic integral.
"""
from collections import Counter
from itertools import permutations, product

# Decode the sixteen masks rather than the author's list/filter implementation.
MASKS = ('6014 0621 0298 240C 8382 4401 0246 90C1 '
         '010E D820 0158 1860 41C0 08A1 E100 2C02')
C = {(*divmod(i, 4), *divmod(j, 4))
     for i, mask in enumerate(MASKS.split()) for j in range(16)
     if int(mask, 16) & (1 << j)}
assert len(C) == 66
counts = Counter()
for v in product(range(4), repeat=4):
    # Generate exactly the center and its twelve distinct neighbors.
    ball = {v} | {v[:i]+(a,)+v[i+1:] for i in range(4)
                   for a in range(4) if a != v[i]}
    assert len(ball) == 13
    counts[len(C & ball)] += 1
assert counts == {0:2, 1:10, 2:22, 3:84, 4:138}
print('H(4,4) mask witness PASS', len(C), dict(sorted(counts.items())))


def compositions(total, k):
    if k == 1:
        if total <= 3:
            yield (total,)
        return
    for a in range(min(3, total)+1):
        for suffix in compositions(total-a, k-1):
            yield (a,)+suffix


def caps(A):
    # Remaining allowance for T(y,z) = total on the x-line.
    rows = [sum(A[3*r:3*r+3]) for r in range(3)]
    cols = [sum(A[c::3]) for c in range(3)]
    return tuple(3-rows[r]-cols[c]+2*A[3*r+c]
                 for r in range(3) for c in range(3))


def admissible_layer(A):
    cap = caps(A)
    return all(x<=y for x,y in zip(A,cap))


def canonical(A):
    return min(tuple(A[3*r+c] for r in rp for c in cp)
               for rp in permutations(range(3))
               for cp in permutations(range(3)))


# A 10-point multiset has x-slice total at most floor((27-10)/4)=4.
# After permuting x labels only (4,3,3) and (4,4,2) are possible.
D = {s: [(A,caps(A)) for A in compositions(s,9) if admissible_layer(A)]
     for s in (2,3,4)}
R = [(A,a) for A,a in D[4] if A==canonical(A)]
print('admissible layers', {s:len(D[s]) for s in D}, 'heavy orbits',len(R))
for s1,s2 in [(3,3),(4,2)]:
    pairs=triples=0
    for A,a in R:
        for B,b in D[s1]:
            P=tuple(x+y for x,y in zip(A,B))
            U=tuple(min(x,y) for x,y in zip(a,b))
            if any(x>y for x,y in zip(P,U)):
                continue
            pairs+=1
            for E,e in D[s2]:
                triples+=1
                T=tuple(x+y for x,y in zip(P,E))
                assert not all(t<=min(u,v) for t,u,v in zip(T,U,e)), (A,B,E)
    print('H(3,3) case', (4,s1,s2), 'pairs',pairs,'triples',triples,'UNSAT')
print('H(3,3) exact multiset maximum 9: no size 10, larger downsets excluded')
