#!/usr/bin/env python3
"""Finite diagnostic of the exact typed-gap weight-four theorem (not its proof)."""
from itertools import permutations, accumulate
from collections import defaultdict
import argparse

def canon(g):
    g = tuple(g)
    return min(g, g[::-1])

def value(g):
    n = sum(g)-1
    # Row sums bound eigenvalues in [-2,3], hence |coeff| <= 4^n.
    # Differences are < B, so exact evaluation at B is injective.
    B = 1 << (2*n+2)
    ones = set(accumulate(g[:-1]))
    u,v = 0,1
    for i in range(1,n+1):
        u,v=v,(B-(i in ones))*v-u
    return v

def predicted(a,e,interior):
    a,e=max(a,e),min(a,e)
    if a==e or tuple(sorted(interior)) != tuple(sorted((a,e,a+e))):
        return set()
    return {frozenset((canon((a,e,a,a+e,e)),canon((a,a+e,e,a,e))))}

def run(bound):
    groups=words=collisions=0
    for a in range(1,bound+1):
        for e in range(a,bound+1):
            for b in range(1,bound+1):
                for c in range(b,bound+1):
                    for d in range(c,bound+1):
                        interior=(b,c,d)
                        reps={canon((a,*p,e)) for p in permutations(interior)}
                        fibres=defaultdict(set)
                        for g in reps:
                            fibres[value(g)].add(g)
                        actual={frozenset(f) for f in fibres.values() if len(f)>1}
                        want=predicted(a,e,interior)
                        assert actual==want, (a,e,interior,actual,want)
                        groups+=1;words+=len(reps);collisions+=len(actual)
    print(f'PASS bound={bound} typed_groups={groups} reversal_representatives={words} nontrivial_fibres={collisions}')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--bound',type=int,default=12);run(p.parse_args().bound)
