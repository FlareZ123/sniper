#!/usr/bin/env python3
"""Exact algebra certificates for the five-direction lattice exclusion.

Each cross-multiplied radius formula is a polynomial of degree at most
5 in EACH parameter (Gram entries linear, determinant degree 3,
adjugate degree 2, quadratic diagonals, and numerator/denominator
degree at most 2/1). A 6-by-6 grid of distinct rational/integer values
therefore proves the identity by repeated univariate interpolation.
No floating point and no external algebra packages.
"""
from fractions import Fraction as F
from itertools import permutations, product

def dot(a,b): return sum(x*y for x,y in zip(a,b))
def add(a,b): return tuple(x+y for x,y in zip(a,b))
def mv(A,x): return tuple(dot(row,x) for row in A)
def det(M):
    if len(M)==1: return M[0][0]
    return sum((-1)**j*M[0][j]*det([row[:j]+row[j+1:] for row in M[1:]])
               for j in range(len(M)))
def adj(M):
    n=len(M)
    return [[(-1)**(i+j)*det([[M[r][c] for c in range(n) if c!=i]
                             for r in range(n) if r!=j])
             for j in range(n)] for i in range(n)]
SMALL=[(0,1,0),(1,-1,0),(0,0,-1)]
LARGE=[(-1,0,0),(1,-1,0),(0,1,-1)]
ORDERS=list(permutations(range(3)))

def gram(A,D):
    return [[A,A/2,A/2],[A/2,1,A/4+D],[A/2,A/4+D,1]]
def gram_t(t):
    return [[1,F(1,2),t],[F(1,2),1,F(1,2)],[t,F(1,2),1]]
def vertices(B,o):
    a,b,c=(B[i] for i in o)
    return [a,add(a,b),add(add(a,b),c)]
def radius_numden(G,B,o):
    vs=vertices(B,o)
    H=[[dot(a,mv(G,b)) for b in vs] for a in vs]
    d=[H[i][i] for i in range(3)]
    return dot(d,mv(adj(H),d)),4*det(H)

def small_formula(A,D,o):
    if o in [(0,1,2),(2,1,0)]:
        return -(A*A-4*A*D-4*A+8),4*(A+4*D-4)
    if o in [(0,2,1),(1,2,0)]:
        return -(A*A-8*A-16*D*D),16*A
    return -(A*A+4*A*D-4*A+8),4*(A-4*D-4)
def large_formula(A,D,o):
    if o in [(0,1,2),(2,1,0)]:
        return -(A*A+4*A*D-4*A+8),4*(A-4*D-4)
    return -2,A-4*D-4
def t_formula(t,o):
    if o in [(0,1,2),(2,1,0)]: return t+1,2*(2*t+1)
    if o in [(0,2,1),(1,2,0)]: return 2*t*t-t+1,2
    return 2*t-3,8*(t-1)

def certify_formulas():
    checked=0
    for A,D in product(map(F,range(6)),repeat=2):
        G=gram(A,D)
        for B,form in [(SMALL,small_formula),(LARGE,large_formula)]:
            for o in ORDERS:
                n,d=radius_numden(G,B,o)
                p,q=form(A,D,o)
                assert n*q==d*p
                checked+=1
    for t in map(F,range(6)):
        for o in ORDERS:
            n,d=radius_numden(gram_t(t),LARGE,o)
            p,q=t_formula(t,o)
            assert n*q==d*p
            checked+=1
    print(f"PASS: {checked} exact grid identities (polynomial degree <=5)")

def deepest_centers():
    # For the four equality permutations at D=A/4, the proposed
    # centers solve 2 <center, vertex> = ||vertex||^2 identically.
    # Gram is affine in A, so two distinct points certify each equation.
    cases=0
    for A in [F(0),F(1)]:
        G=gram(A,A/4)
        for o in ORDERS:
            if o in [(0,1,2),(0,2,1)]:
                c=(F(1,2),F(1,2),F(-1,2))
            elif o in [(1,2,0),(2,1,0)]:
                c=(F(1,2),F(-1,2),F(-1,2))
            else: continue
            for v in vertices(SMALL,o):
                assert 2*dot(c,mv(G,v))==dot(v,mv(G,v))
                cases+=1
    print(f"PASS: {cases} affine identities for the unique deepest residue")

def pair_grams():
    # The two orthogonal unit pairs in the five-direction family.
    for A in [F(0),F(1)]:
        G=gram(A,A/4)
        p,q=(0,1,0),(-1,0,1)
        r,s=(-1,1,0),(0,0,1)
        for a,b in [(p,q),(r,s)]:
            assert dot(a,mv(G,a))==dot(b,mv(G,b))==1
            assert dot(a,mv(G,b))==0
        assert add(p,q)==add(r,s)==(-1,1,1)
    print("PASS: orthogonal pair and shared coset identities")

if __name__=="__main__":
    certify_formulas()
    deepest_centers()
    pair_grams()
