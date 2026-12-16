#!/usr/bin/env python3
"""Diagnostics for the two-list wire obstruction; proof is analytic."""
from itertools import product
import random


def overlap(a, b):
    return bool(a & b and a & ~b and b & ~a)


def components(A):
    todo=set(range(len(A))); out=[]
    while todo:
        v=todo.pop(); C=[v]
        for v in C:
            hit=[w for w in todo if overlap(A[v],A[w])]
            todo.difference_update(hit); C.extend(hit)
        out.append(C)
    return out


def check_family(A, N):
    C=components(A)
    U=[0 for _ in C]
    for i,c in enumerate(C):
        for v in c: U[i]|=A[v]
    inside=lambda i,j: U[i]&~U[j]==0 and all(U[i]&A[v] in (0,U[i]) for v in C[j])
    for i in range(len(C)):
        for j in range(i):
            if U[i]&U[j]: assert inside(i,j)!=inside(j,i)
    rows=[[] for _ in C]
    for f in range(N):
        active=[i for i in range(len(C)) if U[i]>>f&1]
        if not active: continue
        deepest=[i for i in active if all(i==j or inside(i,j) for j in active)]
        assert len(deepest)==1
        rows[deepest[0]].append(f)
    for i,row in enumerate(rows):
        if row:
            outside=set(range(len(A)))-set(C[i])
            assert all(len({A[v]>>f&1 for f in row})==1 for v in outside)
    return C, U, rows


def exhaustive_laminar():
    # Universe has 5 points, point 0 is outside every feature set.
    candidates=[x<<1 for x in range(1,16)]
    total=0
    for mask in range(1<<15):
        A=[a for i,a in enumerate(candidates) if mask>>i&1]
        check_family(A,5); total+=1
    return total


def random_2sat_trials():
    R=random.Random(121); tested=0; transitions=0
    for _ in range(10000):
        n=R.randrange(1,10)
        bad=[(R.randrange(n),R.randrange(2),R.randrange(n),R.randrange(2)) for _ in range(R.randrange(0,4*n+1))]
        F=[f for f in product(range(2),repeat=n) if not any(f[u]==a and f[v]==b for u,a,v,b in bad)]
        if not F: continue
        # Collapse actual equality/negation, orient by a common base.
        feat={sum((f[i]!=F[0][i])<<j for j,f in enumerate(F)) for i in range(n)}-{0}
        A=sorted(feat); N=len(F)
        C,U,rows=check_family(A,N)
        P={tuple(A[v]>>f&1 for v in range(len(A))) for f in range(N)}
        # For every solution pair, test a path of single-coordinate flips
        # that never changes a coordinate already equal to the target.
        pairs=[(R.choice(tuple(P)),R.choice(tuple(P))) for _ in range(min(25,len(P)**2))]
        for a,b in pairs:
            while a!=b:
                steps=[]
                for i,(x,y) in enumerate(zip(a,b)):
                    if x!=y:
                        c=a[:i]+(y,)+a[i+1:]
                        if c in P: steps.append(c)
                assert steps
                a=steps[0]; transitions+=1
        # Give each overlap component a private binary decoder. Singleton
        # components can also stand for shared carriers. Test the sharp bound.
        # Random arbitrary decoder tables on each component's feature patterns.
        tables=[]
        for c in C:
            vals={tuple(A[v]>>f&1 for v in c) for f in range(N)}
            tables.append({w:R.randrange(2) for w in vals})
        decoded={tuple(t[tuple(A[v]>>f&1 for v in c)] for c,t in zip(C,tables)) for f in range(N)}
        assert len(decoded)<=1+len(C)
        tested+=1
    return tested,transitions


if __name__=='__main__':
    print('exhaustive feature families:',exhaustive_laminar())
    print('satisfiable random 2SAT trials, checked flips:',random_2sat_trials())
