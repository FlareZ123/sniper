#!/usr/bin/env python3
"""Characteristic-uniform certificate for the rank-three outside-rowspace theorem.

Requires SymPy. This enumerates only the 576 binary coordinate symmetries of
the canonical aligned-double quotient, not finite-field points. Smith
invariants are powers of 2; rational upper bounds are valid modulo every p.
"""
import itertools as it
import collections as co
import sympy as sp
from sympy.matrices.normalforms import smith_normal_form
from sympy.polys.domains import ZZ

Y = ([(1, 1, 0)] * 2 + [(1, -1, 0)] * 2
     + [(1, 0, 1)] * 2 + [(1, 0, -1)] * 2
     + [(0, 1, -1)] * 2 + [(0, 1, 1)] * 2)

def smith(A):
    B = smith_normal_form(A, domain=ZZ)
    inv = [abs(int(B[i, i])) for i in range(min(B.shape)) if B[i, i]]
    assert all(n & (n-1) == 0 for n in inv), inv
    return inv

def key(A):
    return tuple(A.rref()[0])

# Mark at index zero by transitivity. Retain the full rowspaces, not just
# their restrictions, to check that the missing coordinate is unique.
spaces = {}
fullkeys = {}
for R in it.permutations(range(3)):
    for a, b in it.permutations(range(1, 4), 2):
        f = (0, a, b, a ^ b)
        for t, u in it.product(range(4), repeat=2):
            T = (t, u, t ^ u)
            cols = [Y[4*R[i//4] + (f[i%4] ^ T[i//4])]
                    for i in range(12)]
            A = sp.Matrix(cols).T
            B = A[:, 1:]
            assert len(smith(B)) == 3
            k = key(B)
            if k in fullkeys:
                assert fullkeys[k] == key(A)
            else:
                fullkeys[k] = key(A)
            spaces[k] = B
assert len(spaces) == len(set(fullkeys.values())) == 36

# Minimum triple classes, with the mark omitted from every representative.
duals = [sum(((a & g).bit_count() % 2) << j
             for j, g in enumerate(range(4, 16))) for a in range(16)]
classes = co.defaultdict(list)
for J in it.combinations(range(12), 3):
    m = sum(1 << j for j in J)
    classes[min(m ^ d for d in duals)].append(J)
avoid = [L for L in classes.values() if all(0 not in J for J in L)]
assert len(classes) == 116 and len(avoid) == 61

M = list(it.combinations_with_replacement(range(4), 3))
pairdist, ranks = co.Counter(), co.Counter()
sumspaces = set()
for A, B in it.combinations(spaces.values(), 2):
    C = A.col_join(B)
    r = len(smith(C))
    pairdist[r] += 1
    if r != 4:
        continue
    basis = C[list(C.T.rref()[1]), :]
    assert len(smith(basis)) == 4
    k = key(basis)
    assert k not in sumspaces
    sumspaces.add(k)
    cols = [(0, 0, 0, 0)] + [tuple(basis[:, i]) for i in range(11)]
    rows = []
    for L in avoid:
        c = co.Counter()
        for J in L:
            for inds in it.product(range(4), repeat=3):
                c[tuple(sorted(inds))] += (cols[J[0]][inds[0]]
                    * cols[J[1]][inds[1]] * cols[J[2]][inds[2]])
        rows.append([c[m] for m in M])
    # Integer rows; rank over any residue field <= rank over Q.
    ranks[sp.Matrix(rows).rank()] += 1
assert pairdist == {4: 54, 5: 270, 6: 306}, pairdist
assert ranks == {11: 9, 13: 36, 14: 9}, ranks
print("36 canonical outside rowspaces, each with a unique full extension")
print("combined ranks", dict(sorted(pairdist.items())))
print("rank-four sum-space avoiding ranks", dict(sorted(ranks.items())))
print("all relevant Smith invariants are powers of 2")
