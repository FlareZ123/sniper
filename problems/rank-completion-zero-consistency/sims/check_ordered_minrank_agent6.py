#!/usr/bin/env python3
"""Independent exact finite diagnostics for ordered-minrank support encoding.
The probabilistic estimates and asymptotic statements are proved analytically.
"""
from itertools import combinations
from functools import lru_cache
from fractions import Fraction as F
import random


def rank(A):
    if not A or not A[0]:
        return 0
    B = [[F(x) for x in row] for row in A]
    h, w, r = len(B), len(B[0]), 0
    for j in range(w):
        p = next((i for i in range(r,h) if B[i][j]),None)
        if p is None: continue
        B[r],B[p] = B[p],B[r]
        v = B[r][j]
        for i in range(r+1,h):
            if B[i][j]:
                c = B[i][j]/v
                B[i][j:] = [x-c*y for x,y in zip(B[i][j:],B[r][j:])]
        r += 1
        if r==h: break
    return r


def sub(A,R,C):
    return [[A[i][j] for j in C] for i in R]


def transpose(A):
    return list(map(list,zip(*A)))


def solve(A,b):
    n=len(A)
    if n==0: return []
    B=[[F(x) for x in row]+[F(y)] for row,y in zip(A,b)]
    for j in range(n):
        p=next(i for i in range(j,n) if B[i][j])
        B[j],B[p]=B[p],B[j]
        z=B[j][j];B[j]=[x/z for x in B[j]]
        for i in range(n):
            if i==j: continue
            c=B[i][j]
            B[i]=[x-c*y for x,y in zip(B[i],B[j])]
    return [row[-1] for row in B]


def basis_encoding(A):
    n=len(A)
    R,C=[],[]
    for i in range(n-1,-1,-1):
        if rank(sub(A,R+[i],range(n)))>len(R): R.append(i)
    for j in range(n):
        if rank(sub(A,range(n),C+[j]))>len(C): C.append(j)
    assert len(R)==len(C)==rank(A)
    RR,CC=list(R),[]
    S,T=[],[]
    adds=removes=changes=0
    # Maintain a maximal nonsingular square after each single event.
    for i in range(n):
        if i and i-1 in RR:
            x=i-1;RR.remove(x);removes+=1
            if x in S:
                S.remove(x)
                q=rank(sub(A,RR,CC))
                if q>len(S):
                    y=next(y for y in RR if y not in S and rank(sub(A,S+[y],T))==q)
                    S.append(y)
                else:
                    j=next(j for j in T if rank(sub(A,S,[v for v in T if v!=j]))==q)
                    T.remove(j)
                changes+=1
            assert rank(sub(A,S,T))==len(S)==len(T)==rank(sub(A,RR,CC))
        if i in C:
            CC.append(i);adds+=1
            q=rank(sub(A,RR,CC))
            if q>len(S):
                y=next(y for y in RR if y not in S and rank(sub(A,S+[y],T+[i]))==q)
                S.append(y);T.append(i);changes+=1
            assert rank(sub(A,S,T))==len(S)==len(T)==q
        assert all(j<=i for j in T) and all(j>=i for j in S)
        assert len(S)==rank(sub(A,RR,CC))
        for j in range(i+1):
            z=solve(sub(A,S,T),[A[a][j] for a in S])
            assert sum(F(A[i][b])*w for b,w in zip(T,z))==A[i][j]
    return n*(n+1)//2,adds+removes,changes


@lru_cache(None)
def normal_exists(columns,k):
    # The span of fully observed columns contains no coordinate vector
    # iff its annihilator contains a full-support normal over an infinite field.
    if not columns: return True
    A=transpose(columns);r=rank(A)
    return r<k and all(rank([row for j,row in enumerate(A) if j!=i])==r for i in range(k))


def deficient_strip(M,rows):
    # Enumerate support of an arbitrary nonzero linear relation on the rows.
    # For columns with a missing support coordinate, that coordinate can be filled.
    for k in range(1,len(rows)+1):
        for S in combinations(rows,k):
            cols=[]
            for j in range(len(M[0])):
                v=tuple(M[i][j] for i in S)
                if 0 not in v: cols.append(v) # 0 denotes unobserved, not numeric zero
            if normal_exists(tuple(sorted(set(cols))),k): return True
    return False


def clique(M,h):
    return any(all(M[j][i]==1 for i,j in combinations(S,2)) for S in combinations(range(len(M)),h))


def verify_graph(M):
    n=len(M);MT=transpose(M)
    ordinary=strong=0
    for r in range(2,min(n,4)+1):
        sets=list(combinations(range(n),r))
        rows={S:deficient_strip(M,S) for S in sets}
        cols={S:deficient_strip(MT,S) for S in sets}
        assert (all(rows.values()) and all(cols.values())) == (not clique(M,r+1))
        strong+=1
        ok=True
        for R in sets:
            if rows[R]: continue
            for C in sets:
                if cols[C]: continue
                Q=sub(M,R,C)
                if all(all(row) for row in Q) and rank(Q)<r:
                    ok=False;break
            if not ok:break
        assert ok == (not clique(M,4 if r==2 else 2*r-1))
        ordinary+=1
    return ordinary,strong


def main():
    rng=random.Random(20261204)
    matrices=entries=events=changes=0
    for n in range(2,11):
        for trial in range(30):
            k=rng.randrange(1,n+1)
            if trial%3==0:
                # Dense or sparse class-support matrices; can have sparse lower support.
                c=[rng.randrange(k) for _ in range(n)]
                A=[[int(c[i]==c[j]) for j in range(n)] for i in range(n)]
            else:
                U=[[rng.randrange(-2,3) for _ in range(k)] for _ in range(n)]
                V=[[rng.randrange(-2,3) for _ in range(n)] for _ in range(k)]
                A=[[sum(U[i][a]*V[a][j] for a in range(k)) for j in range(n)] for i in range(n)]
            e,p,q=basis_encoding(A)
            matrices+=1;entries+=e;events+=p;changes+=q
    graphs=ordinary=strong=0
    for n in range(2,8):
        edges=list(combinations(range(n),2))
        masks=range(1<<len(edges)) if n<=5 else (rng.getrandbits(len(edges)) for _ in range(300))
        for mask in masks:
            M=[[2 if i==j else 0 for j in range(n)] for i in range(n)]
            for z,(i,j) in enumerate(edges):
                if mask>>z&1:M[j][i]=1
            a,b=verify_graph(M);graphs+=1;ordinary+=a;strong+=b
    print(f"basis matrices={matrices}; lower entries={entries}; pivot events={events}; profile changes={changes}")
    print(f"ordered graphs={graphs}; ordinary criteria={ordinary}; strong strip criteria={strong}; normal-cache={normal_exists.cache_info()}")


if __name__=='__main__': main()
