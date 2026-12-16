"""Exact finite check of the tight-cut split/atom bounds.
All directed relations on 4 vertices; positive integer vertex masses.
A cut is an outward-closed vertex set. Its SCCs are code atoms.
"""
from itertools import product
import random


def check(n, arcs, weights, rng):
    reach = [1 << i for i in range(n)]
    for i, j in arcs:
        reach[i] |= 1 << j
    for k in range(n):
        for i in range(n):
            if reach[i] >> k & 1:
                reach[i] |= reach[k]
    atoms = set()
    for i in range(n):
        atoms.add(sum(1 << j for j in range(n)
                      if reach[i] >> j & 1 and reach[j] >> i & 1))
    cuts = [s for s in range(1 << n)
            if all(not (s >> i & 1) or not (reach[i] & ~s)
                   for i in range(n))]
    mass = [sum(weights[i] for i in range(n) if s >> i & 1)
            for s in range(1 << n)]
    partition = [(1 << n)-1]
    checks = 0
    for cut in rng.sample(cuts, len(cuts)):
        partition = [c & side for c in partition for side in
                     (cut, ((1 << n)-1) ^ cut) if c & side]
        total_beta = 0
        outside = 0
        for cell in partition:
            a = max(mass[t] for t in atoms if t & cell)
            beta = max(min(mass[cell & d], mass[cell & ~d]) for d in cuts)
            assert mass[cell]-a <= 2*beta
            assert beta <= mass[cell]-a
            if mass[cell] > 4*beta:
                big = [t for t in atoms if t & cell and 2*mass[t] > mass[cell]]
                assert len(big) == 1 and mass[big[0]] == a
            total_beta += beta
            outside += mass[cell]-a
            checks += 1
        assert outside <= 2*total_beta
    assert set(partition) == atoms
    return checks


def main():
    rng = random.Random(69)
    n = 4
    possible = [(i,j) for i in range(n) for j in range(n) if i != j]
    checks = 0
    for mask in range(1 << len(possible)):
        arcs = [e for k,e in enumerate(possible) if mask >> k & 1]
        for weights in [(1,)*n, tuple(rng.randrange(1,20) for _ in range(n))]:
            checks += check(n, arcs, weights, rng)
    for _ in range(1000):
        n = rng.randrange(5,9)
        arcs = [(i,j) for i in range(n) for j in range(n)
                if i != j and rng.randrange(5) == 0]
        checks += check(n, arcs, tuple(rng.randrange(1,30) for _ in range(n)), rng)
    print(f'PASS: 8192 exhaustive weighted graph cases + 1000 random cases; {checks} cell inequalities')

if __name__ == '__main__':
    main()
