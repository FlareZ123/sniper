#!/usr/bin/env python3
"""Finite regression for the homogeneous bracket-line defect theorem.

A homogeneous map b: F_p^n -> F_p^z is specified by its values on normalized
projective representatives.  For each pair v,w impose
  b(v+w)-b(v)-b(w) in F_p B(v,w).
This is a linear system over F_p.  Row reduction is exact.  These small cases
are checks of the general analytic proof, not a basis for its induction.
"""
from itertools import product, combinations
import numpy as np


def defect_dimension(p, n, forms):
    z = len(forms)
    vectors = list(product(range(p), repeat=n))
    def rep(v):
        c = next((a for a in v if a), 0)
        if c == 0:
            return None, 0
        return tuple(a * pow(c, -1, p) % p for a in v), c
    reps = sorted({rep(v)[0] for v in vectors if any(v)})
    indices = {v: i for i,v in enumerate(reps)}
    coordinates = {v:(indices[r] if r else None,c) for v in vectors for r,c in [rep(v)]}
    width = z * len(reps)
    pivots = {}
    def insert(row):
        for pivot, old in sorted(pivots.items()):
            c = int(row[pivot])
            if c:
                row = (row - c*old) % p
        nz = np.flatnonzero(row)
        if len(nz):
            j = int(nz[0])
            pivots[j] = row * pow(int(row[j]),-1,p) % p
    for v,w in combinations(vectors[1:], 2):
        if coordinates[v][0] == coordinates[w][0]:
            continue
        s = tuple((a+b)%p for a,b in zip(v,w))
        B = [sum(c*(v[i]*w[j]-v[j]*w[i]) for i,j,c in f)%p for f in forms]
        k = next((i for i,a in enumerate(B) if a), None)
        # If B=0 all defect coordinates must vanish. Otherwise annihilate
        # the line via B[k]*defect[j]-B[j]*defect[k]=0 for every j != k.
        for j in range(z):
            if j == k:
                continue
            row = np.zeros(width, dtype=np.int64)
            for x,sign in [(s,1),(v,-1),(w,-1)]:
                index,c = coordinates[x]
                if index is None:
                    continue
                if k is None:
                    row[index*z+j] += sign*c
                else:
                    row[index*z+j] += sign*c*B[k]
                    row[index*z+k] -= sign*c*B[j]
            insert(row % p)
    return width-len(pivots), width-len(pivots)-n*z


def main():
    cases = [
        (3,2,[[(0,1,1)]],2,"rank-two scalar"),
        (5,2,[[(0,1,1)],[]],4,"rank-two scalar plus center"),
        (3,3,[[(0,1,1)],[(0,2,1)]],1,"fan d=2"),
        (5,3,[[(0,1,1)],[(0,2,1)]],1,"fan d=2 p=5"),
        (3,4,[[(0,1,1)],[(0,2,1)],[(0,3,1)],[]],1,"fan d=3 plus center"),
        (3,3,[[(0,1,1)],[(0,2,1)],[(1,2,1)]],0,"free rank three"),
        (5,3,[[(0,1,1)],[(0,2,1)],[(1,2,1)]],0,"free rank three p=5"),
        (3,4,[[(0,1,1),(2,3,1)]],0,"symplectic rank four"),
        (3,4,[[(0,1,1),(2,3,1)],[(0,2,1)]],0,"one high-rank and one low-rank form"),
        (3,4,[[(0,1,1)],[(2,3,1)]],0,"direct sum of two rank-two forms"),
    ]
    for p,n,forms,expected,name in cases:
        dim,defect=defect_dimension(p,n,forms)
        print(f"p={p} n={n} z={len(forms)} {name}: dim={dim}, quotient={defect}, expected={expected}",flush=True)
        assert defect==expected

if __name__ == '__main__':
    main()
