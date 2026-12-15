#!/usr/bin/env python3
"""Independent exact enumeration of a cactus blow-up counterexample.
No external dependencies. Matrices are ordered tuples of column bitvectors;
2-by-2 edge labels are packed column-major as four bits.
"""
from itertools import product
from collections import Counter


def dot(a, b):
    return (a & b).bit_count() & 1


def gram(a, b):
    return sum(dot(x, y) << (i + len(a)*j)
               for j, y in enumerate(b) for i, x in enumerate(a))


def frames(d):
    # Two distinct nonzero vectors are independent over F2.
    return [(x,y) for x in range(1,1<<d) for y in range(1,1<<d) if x != y]


def rank1(w):
    return sum(((w >> i) & 1)*((w >> j) & 1) << (i+2*j)
               for i in range(2) for j in range(2))


def scalar_check():
    v = 1
    count=0
    for M,C,N,H in product(range(2),repeat=4):
        witness = next(((u,x,y) for u in range(4) for x in range(1,4) for y in range(1,4)
                        if dot(v,u)==M and dot(u,x)==C and dot(u,y)==N and dot(x,y)==H),None)
        assert witness is not None, (M,C,N,H)
        count += 1
    core = 0
    for A,B,H in product(range(2),repeat=3):
        assert any(dot(v,a)==A and dot(v,b)==B and dot(a,b)==H
                   for a,b in product(range(4),repeat=2))
        core += 1
    return count,core


def block_check(d=4):
    F = frames(d)
    I = 9  # identity columns 01,10
    # The zero leaf and the three rank-one leaves all have label I
    # on the bridge, zero on U-X and X-Y, and N on U-Y.
    labels = [0]+[rank1(w) for w in (1,2,3)]
    orth = {u:[x for x in F if gram(u,x)==0] for u in F}
    core = {v:any(gram(a,b)==I for a in orth[v] for b in orth[v]) for v in F}
    # Directly enumerate each U,X,Y and all literal dot-product equations.
    realizable = {}
    for u in F:
        realizable[u] = {gram(u,y) for x in orth[u] for y in orth[x]}
    masks=Counter(); masks_core=Counter(); surviving=[]
    for v in F:
        choices = [u for u in F if gram(v,u)==I]
        mask = sum((any(n in realizable[u] for u in choices)) << k
                   for k,n in enumerate(labels))
        masks[mask] += 1
        if core[v]:
            masks_core[mask] += 1
            if mask == 15: surviving.append(v)
    if d==4:
        assert not surviving, surviving
    return len(F), sum(core.values()), dict(sorted(masks.items())), dict(sorted(masks_core.items())),surviving


if __name__ == '__main__':
    print('scalar fixed-root checks:', scalar_check())
    for d in (4,5):
        count,core,masks,masks_core,surviving=block_check(d)
        print(f'd={d}: full-rank central frames {count}, core feasible {core}')
        print('all masks:',masks)
        print('core-compatible masks:',masks_core)
        print('core-compatible all-four frames:',len(surviving))
    print('PASS: all scalar edge labellings extend; explicit t=2 block labelling has no four-row realization.')
