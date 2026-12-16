#!/usr/bin/env python3
"""Exact clean parallel-class obstruction for 12-line mass-204 zero pencils.
Uses the local conic-profile classifier in TwoDirection31.py.
"""
from TwoDirection31 import P, candidates, reps
from itertools import permutations
from math import prod


def weights(A):
    return [pow(prod((x-y)%P for y in A if x!=y)%P,-1,P) for x in A]


def census(a):
    b = 12-a
    h = (17-b)-5
    B_reps = []
    shape = {}
    for B in reps(b):
        cs = candidates(tuple(s for s in range(P) if s not in B))
        if not cs:
            continue
        assert len(cs) == 1
        d0 = cs[0][1][2]
        assert d0
        B_reps.append((B,d0))
        for u in range(1,P):
            for v in range(P):
                Bu = tuple(sorted((u*s+v)%P for s in B))
                d = d0*pow(u,2*h-2,P)%P
                assert Bu not in shape or shape[Bu] == d
                shape[Bu] = d
    A_reps = reps(a)
    if a == 5:
        assert len(B_reps) == 1
        assert set(shape.values()) == {B_reps[0][1],(-B_reps[0][1])%P}
        A_reps = [A for A in A_reps if len({pow(w,4,P) for w in weights(A)}) == 1]
        assert A_reps == [(0,1,2,5,14)]
    checks = 0
    survivors = []
    for A in A_reps:
        assert A[0:2] == (0,1)
        W = weights(A)
        for B0,d0 in B_reps:
            desired = [d0*W[0]**2*pow(w*w%P,-1,P)%P for w in W]
            # After normalizing B at x=0, a y shear removes the translation
            # of its affine orbit representative at x=1.
            Bs = {tuple(sorted(u*s%P for s in B))
                  for B,d in B_reps for u in range(1,P)
                  if d*pow(u,2*h-2,P)%P == desired[1]}
            for B1 in Bs:
                for C in permutations(B1):
                    checks += 1
                    # Each pairing from B0 to B1 fixes all b affine lines.
                    if all(shape.get(tuple(sorted(((1-x)*s+x*t)%P for s,t in zip(B0,C)))) == d
                           for x,d in zip(A[2:],desired[2:])):
                        survivors.append((A,B0,C,desired))
    print('a',a,'A reps',len(A_reps),'B reps',len(B_reps),
          'orbit union',len(shape),'checks',checks,'survivors',len(survivors),flush=True)
    assert checks == {5:40320,6:2540160}[a]
    assert not survivors, survivors[:10]


if __name__ == '__main__':
    census(5)
    census(6)
    print('PASS')
