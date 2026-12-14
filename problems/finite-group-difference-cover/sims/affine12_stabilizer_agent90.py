#!/usr/bin/env python3
"""Exact affine-stabilizer certificate for the aperiodic 12-point specimen.

Python >=3.8, standard library only. Given one affinely spanning
six-point basis of T, every affine automorphism stabilizing T is
uniquely determined by its six ordered images in T. Exhaust 12P6
ordered candidates and count the ones mapping the entire T onto itself.
"""
from itertools import permutations
T=tuple(sorted((2,3,6,7,13,15,17,19,24,27,29,30)))
S=set(T)
def add_basis(v, bs):
    for b in bs:
        v=min(v,v^b)
    if v:
        bs.append(v)
        return True
    return False
x0=T[0]; X=[x0]; basis=[]
for x in T[1:]:
    if add_basis(x^x0,basis):
        X.append(x)
assert len(X)==6
def coords(x):
    for mask in range(32):
        y=x0
        for i in range(5):
            if mask>>i & 1:
                y^=X[i+1]^x0
        if y==x:
            return mask
    raise AssertionError("not in affine span")
C=[coords(x) for x in T]
stabilizer=0; injective=0
for Y in permutations(T,6):
    y0=Y[0]
    vec=[y^y0 for y in Y[1:]]
    images=[]
    for c in C:
        v=y0
        for i in range(5):
            if c>>i & 1:
                v^=vec[i]
        images.append(v)
    if len(set(images))!=12:
        continue
    # Injectivity on T does not itself imply the affine basis images
    # are independent; only a map preserving the full affinely spanning
    # T is necessarily an affine automorphism. The stabilizer count
    # uses set(images)==S, not the injectivity count.
    injective+=1
    if set(images)==S:
        stabilizer+=1
print({"source_basis":X,"injective_candidate_maps":injective,
       "affine_stabilizer":stabilizer})
assert stabilizer==384 and injective==375552
GL=1
for i in range(5):
    GL*=32-(1<<i)
assert GL==9999360
assert GL*32//stabilizer==833280
print("affine group size",GL*32,"orbit size",GL*32//stabilizer)
