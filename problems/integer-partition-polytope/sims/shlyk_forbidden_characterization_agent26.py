#!/usr/bin/env python3
"""Finite primitive forbidden dictionaries; independent exact hull diagnostics."""
from itertools import product,combinations
from functools import lru_cache
from shlyk_support_exception_agent26 import vertex, subset_sums
from shlyk_two_support_criterion_agent26 import inverses


def primitive_moves(W):
    M=max(W);d=len(W)
    if d<2:return ()
    # All primitive moves obey L1 <= 2M-1, and each coordinate <= M.
    candidates=[]
    def rec(prefix,weight,budget):
        i=len(prefix)
        if i==d-1:
            if weight%W[i]:return
            x=-weight//W[i]
            if abs(x)<=min(M,budget) and (x or any(prefix)):
                candidates.append(prefix+(x,))
            return
        for x in range(-min(M,budget),min(M,budget)+1):
            rec(prefix+(x,),weight+x*W[i],budget-abs(x))
    rec((),0,2*M-1)
    candidates.sort(key=lambda z:(sum(map(abs,z)),z))
    G=[]
    for z in candidates:
        if not any(all((0<=a<=b if b>=0 else b<=a<=0) for a,b in zip(g,z)) for g in G):
            G.append(z)
    return tuple(G)


def det(A):
    n=len(A)
    if n==0:return 1
    A=[list(row) for row in A];sign=1;prev=1
    for k in range(n-1):
        i=next((i for i in range(k,n) if A[i][k]),None)
        if i is None:return 0
        if i!=k:A[i],A[k]=A[k],A[i];sign=-sign
        pivot=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                x=A[i][j]*pivot-A[i][k]*A[k][j]
                assert x%prev==0
                A[i][j]=x//prev
            A[i][k]=0
        prev=pivot
    return sign*A[-1][-1]


def positive_circuit(ds):
    k=len(ds);d=len(ds[0])
    for rows in combinations(range(d-1),k-1):
        # Drop final coordinate (positive weights -> injective kernel projection).
        A=[[z[i] for z in ds] for i in rows]
        c=[(-1)**j*det([row[:j]+row[j+1:] for row in A]) for j in range(k)]
        if not any(c):continue
        # Any nonzero cofactor certifies rank >= k-1. Nullvector is unique if rank k-1.
        if not (all(v>0 for v in c) or all(v<0 for v in c)):return False
        return all(sum(v*z[i] for v,z in zip(c,ds))==0 for i in range(d))
    return False


def negmax(ds):
    return tuple(max(0,*(-z[i] for z in ds)) for i in range(len(ds[0])))


def dominates(x,y):
    return all(a>=b for a,b in zip(x,y))


@lru_cache(maxsize=None)
def forbidden(W):
    G=primitive_moves(W);F=[]
    for k in range(2,len(W)+1):
        for ds in combinations(G,k):
            f=negmax(ds)
            if any(dominates(f,h) for h in F):continue
            if positive_circuit(ds):
                F=[h for h in F if not dominates(h,f)]
                F.append(f)
    return tuple(sorted(F))


def vertex_by_dictionary(items):
    W,x=zip(*items)
    return not any(dominates(x,f) for f in forbidden(W))


def support_by_dictionary(items):
    return vertex_by_dictionary(items) and not any(vertex_by_dictionary(y) for y in inverses(items))


@lru_cache(maxsize=None)
def direct_vertex(items):
    p=tuple(a for a,m in items for _ in range(m))
    return subset_sums(p) is not None and vertex(p)


def direct_support(items):
    return direct_vertex(items) and not any(direct_vertex(y) for y in inverses(items))


def main():
    nv=ns=0
    for M in range(1,6):
        for s in range(1,min(M,4)+1):
            for T in combinations(range(1,M),s-1):
                W=T+(M,)
                for x in product(range(1,M+1),repeat=s):
                    I=tuple(zip(W,x))
                    v=vertex_by_dictionary(I)
                    assert v==direct_vertex(I),I
                    nv+=1
                    if s<=3:
                        h=support_by_dictionary(I)
                        assert h==direct_support(I),I
                        ns+=1
                    if v:
                        for i,c in enumerate(x):
                            if c==M:
                                z=list(x);z[i]+=M+1
                                J=tuple(zip(W,z))
                                assert vertex_by_dictionary(J)==direct_vertex(J)==v
                                nv+=1
                                if s<=3:
                                    assert support_by_dictionary(J)==direct_support(J)==h
                                    ns+=1
    Y=((3,2),(4,1),(5,1),(13,1))
    X=((4,1),(5,1),(6,1),(13,1))
    assert direct_vertex(X) and not direct_vertex(Y)
    assert vertex_by_dictionary(X) and not vertex_by_dictionary(Y)
    assert (2,1,1,0) in forbidden((3,4,5,13))
    print(nv,'vertex and',ns,'support comparisons, including unbounded-coordinate rays; n=28 exceptional predecessor PASS')

if __name__=='__main__':main()
