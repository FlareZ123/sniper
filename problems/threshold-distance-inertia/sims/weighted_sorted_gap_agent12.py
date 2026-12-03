#!/usr/bin/env python3
"""Exact admissible gap enumerator and augmented sorted-product diagnostic.

No numerical tolerances or diagonal cap: minimum-harmonic-value split,
positive child Schur complements, and D <= X*c+a give complete recursion.
"""
from functools import lru_cache
from itertools import product
from math import prod
import argparse


def det(diagonal, internal_weights):
    p, q = 1, 0
    for i, d in enumerate(diagonal):
        p, q = d*p-(internal_weights[i-1]*q if i else 0), p
    return p


@lru_cache(None)
def gaps(e):
    """Tuples (diagonals, D, first/last-deletion cofactors, trace)."""
    k = len(e)-1
    if not k:
        return [((), 1, 0, 0, 0)]
    result = {}
    for j in range(k):
        L, R = e[:j+1], e[j+1:]
        X = prod(L)
        for d, a, f, g, _ in gaps(L):
            for dd, c, ff, gg, _ in gaps(R):
                adj = e[j]*g*c+e[j+1]*ff*a
                for root in range(adj//(a*c)+1, (adj+X*c+a)//(a*c)+1):
                    D = root*a*c-adj
                    diagonal = d+(root,)+dd
                    if diagonal in result:
                        continue
                    f0 = det(diagonal[1:], e[2:-1]) if k>1 else 1
                    g0 = det(diagonal[:-1], e[1:-2]) if k>1 else 1
                    # Scaled harmonic vector (endpoints D,D).
                    prev, curr = D, e[0]*f0+1
                    if curr<D:
                        continue
                    for t in range(k):
                        prev, curr = curr, diagonal[t]*curr-e[t]*prev
                        if curr<D:
                            break
                    else:
                        assert curr==D
                        assert det(diagonal,e[1:-1])==D
                        result[diagonal] = (diagonal,D,f0,g0,sum(diagonal))
    return list(result.values())


@lru_cache(None)
def ordered(e):
    return 0 if len(e)==1 else prod(e)+max(ordered(e[1:]),ordered(e[:-1]))


@lru_cache(None)
def sorted_products(e):
    value, p = 0, 1
    for j, x in enumerate(sorted(e, reverse=True)):
        p *= x
        if j:
            value += p
    return value


def unimodal(e):
    peak = max(range(len(e)),key=e.__getitem__)
    return all(x<=y for x,y in zip(e[:peak],e[1:peak+1])) and all(x>=y for x,y in zip(e[peak:],e[peak+1:]))


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-edges',type=int,default=5)
    ap.add_argument('--max-weight',type=int,default=3)
    args=ap.parse_args()
    zs=(1,2,3,7,17,100)
    for m in range(2,args.max_edges+1):
        words=records=checks=unimodal_words=0
        for e in product(range(1,args.max_weight+1),repeat=m):
            words+=1
            W=prod(e)
            base=m+sum(e)
            H=ordered(e)
            U=sorted_products(e)
            is_unimodal=unimodal(e)
            if is_unimodal:
                unimodal_words+=1
                assert H==U
            maximum=None
            for diag,D,f,g,s in gaps(e):
                records+=1
                Vnum=D*s+e[0]*f+e[-1]*g+1+W
                for z in zs:
                    bound=sorted_products((z,)+e)-z*W
                    assert Vnum-base*D+z*(D-1)*D<=bound*D,(e,diag,D,z)
                    checks+=1
                if is_unimodal:
                    assert Vnum<=(base+H)*D
                    if D>1:
                        assert Vnum<(base+H)*D
                # The exact upper bound matches a determinant-one witness
                # on every unimodal word (not merely a finite comparison).
                if D==1:
                    maximum=Vnum if maximum is None else max(maximum,Vnum)
            if is_unimodal:
                assert maximum==base+H,(e,maximum,base+H)
        print(f'edges={m}: words={words}, admissible={records}, augmented_checks={checks}, unimodal={unimodal_words} PASS',flush=True)


if __name__=='__main__':
    main()
