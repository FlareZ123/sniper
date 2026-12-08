#!/usr/bin/env python3
"""Exact small F5 systems for the m=6 basis fiber.
No external dependencies.  Exhaust all unordered anchor triples, no symmetry.
"""
from itertools import product, combinations_with_replacement
from collections import defaultdict

def monomials(d,degree):
    return [e for e in product(range(5),repeat=d) if sum(e)==degree]

def linear(v):
    return {tuple(int(i==j) for i in range(len(v))):c for j,c in enumerate(v) if c}

def multiply(A,B):
    C=defaultdict(int)
    for e,a in A.items():
        for f,b in B.items():
            t=tuple(x+y for x,y in zip(e,f))
            if max(t)<5:C[t]=(C[t]+a*b)%5
    return {e:c for e,c in C.items() if c}

def feasible(rows,n):
    # Eliminate a pivot, multiplying each equation by its nonzero pivot.
    for _ in range(n):
        p=next((r for r in rows if r[0]),None)
        if p is None:rows=[r[1:] for r in rows]
        else:
            rows=[[(p[0]*x-r[0]*y)%5 for x,y in zip(r[1:],p[1:])] for r in rows]
            rows=[r for r in rows if any(r)]
    return all(r[0]==0 for r in rows)

def run(d,s,l):
    vs=[v for v in product(range(5),repeat=d) if sum(v)%5==1]
    L=[linear(v) for v in vs];xs=monomials(d,s)
    targets={k:[e for e in monomials(d,s+k) if all(x>=y for x,y in zip(e,l))] for k in (2,3)}
    def rows(P,k):
        return [[P.get(tuple(x-y for x,y in zip(e,b)),0) for b in xs]+[1] for e in targets[k]]
    pairs={(i,j):multiply(L[i],L[j]) for i,j in combinations_with_replacement(range(len(vs)),2)}
    pr={ij:rows(P,2) for ij,P in pairs.items()}
    survivors=[];total=0
    for i,j,k in combinations_with_replacement(range(len(vs)),3):
        total+=1
        R=pr[i,j]+pr[i,k]+pr[j,k]+rows(multiply(pairs[i,j],L[k]),3)
        if feasible(R,len(xs)):survivors.append((vs[i],vs[j],vs[k]))
    print(d,s,l,'directions',len(vs),'triples',total,'unknowns',len(xs),'survivors',survivors)
    return survivors,total

if __name__=='__main__':
    assert run(2,1,(1,2))==([((0,1),(0,1),(1,0))],35)
    assert run(3,3,(1,1,1))==([((0,0,1),(0,1,0),(1,0,0))],2925)
    print('PASS')
