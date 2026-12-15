#!/usr/bin/env python3
"""Independent exact regression for integral CRT fooling-set Smith theorems.
No external libraries. Smith reduction uses only elementary integer operations.
The manuscript's all-parameter arguments are analytic; this is a finite check.
"""
from itertools import product
from math import gcd, lcm, isqrt
import random


def smith(A):
    """Positive nonzero invariant factors by gcd row/column elimination."""
    A = [list(row) for row in A]
    nr, nc = len(A), len(A[0]) if A else 0
    out = []
    for k in range(min(nr, nc)):
        hit = next(((i, j) for i in range(k, nr) for j in range(k, nc) if A[i][j]), None)
        if hit is None:
            break
        i, j = hit
        A[k], A[i] = A[i], A[k]
        for row in A:
            row[k], row[j] = row[j], row[k]
        while True:
            # Euclidean elimination, preserving earlier diagonal factors.
            if A[k][k] < 0:
                A[k] = [-v for v in A[k]]
            a = A[k][k]
            assert a > 0
            i = next((i for i in range(k + 1, nr) if A[i][k]), None)
            if i is not None:
                c = A[i][k] // a
                A[i] = [x - c*y for x, y in zip(A[i], A[k])]
                if A[i][k]:
                    A[i], A[k] = A[k], A[i]
                continue
            j = next((j for j in range(k + 1, nc) if A[k][j]), None)
            if j is not None:
                c = A[k][j] // a
                for row in A:
                    row[j] -= c * row[k]
                if A[k][j]:
                    for row in A:
                        row[k], row[j] = row[j], row[k]
                continue
            # A Smith pivot must divide every entry of the trailing matrix.
            hit = next(((i,j) for i in range(k+1,nr) for j in range(k+1,nc)
                        if A[i][j] % a), None)
            if hit is None:
                break
            i, _ = hit
            A[k] = [x+y for x,y in zip(A[k],A[i])]
        out.append(A[k][k])
    assert all(b % a == 0 for a,b in zip(out,out[1:]))
    assert all(A[i][j] == (out[i] if i == j and i < len(out) else 0)
               for i in range(nr) for j in range(nc))
    return out


def combine_cyclic_factors(factors):
    """Invariant factors of direct sum of cyclic groups, with unit padding."""
    fs = list(factors)
    for i in range(len(fs)):
        for j in range(i+1, len(fs)):
            fs[i], fs[j] = gcd(fs[i], fs[j]), lcm(fs[i], fs[j])
    assert all(b % a == 0 for a,b in zip(fs,fs[1:]))
    return fs


def tournament(p, H):
    return [[int((j-i)%p in H) for j in range(p)] for i in range(p)]


def quotient_matrix(B):
    # Coordinates of R modulo constants: R_t-R_0, t>=1.
    return [[B[0][j]-B[t][j] for j in range(1,len(B))] for t in range(1,len(B))]


def full_crt(p,q,H):
    # Literal cyclic indexing, not the margin-coordinate formula.
    n = p*q
    f = [int(d%q == 0)-int(d%p in H) for d in range(n)]
    assert f[0] == 1 and all(f[d]*f[-d] == 0 for d in range(1,n))
    return [[f[(j-i)%n] for j in range(n)] for i in range(n)]


def check_reduced(p,q,H):
    m = (p-1)//2
    c = p-q*m
    B = tournament(p,H)
    D = quotient_matrix(B)
    # After removing the q-1 free identity coordinates, R_0=constant
    # and R'_0=0. Top rows are D, last row is W=sum(R)-q(BR)_0.
    v = [1-q*B[0][j] for j in range(1,p)]
    G = [row+[0] for row in D]+[v+[c]]
    # Explicit integral row elimination: a*p=q (mod c).
    a = q*pow(p,-1,abs(c)) % abs(c) if abs(c)>1 else 0
    corrected = [v[j]+a*sum(D[i][j] for i in range(p-1)) for j in range(p-1)]
    assert all(x%c==0 for x in corrected)
    # Column elimination subtracts corrected[j]/c times the last column.
    assert all(x-(x//c)*c == 0 for x in corrected)
    ds = smith(D)
    assert len(ds)==p-1
    expected = combine_cyclic_factors(ds+[abs(c)])
    assert smith(G)==expected
    return [1]*(q-1)+expected, ds


def modular_rank(A, ell):
    A = [[v%ell for v in row] for row in A]
    rank = 0
    for j in range(len(A[0])):
        i = next((i for i in range(rank,len(A)) if A[i][j]), None)
        if i is None:
            continue
        A[i],A[rank] = A[rank],A[i]
        inv=pow(A[rank][j],-1,ell)
        for i in range(rank+1,len(A)):
            if A[i][j]:
                c=A[i][j]*inv % ell
                for k in range(j,len(A[0])):
                    A[i][k]=(A[i][k]-c*A[rank][k])%ell
        rank += 1
    return rank


def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))


def main():
    reduced=full=paley=modchecks=extremal=0
    for p in range(3,12,2):
        m=(p-1)//2
        for bits in product(range(2),repeat=m):
            H={i if not b else p-i for i,b in enumerate(bits,1)}
            for q in range(2,8):
                if gcd(p,q)>1: continue
                sf,ds=check_reduced(p,q,H); reduced+=1
                if p<=7 or (not any(bits) or all(bits)):
                    M=full_crt(p,q,H)
                    assert smith(M)==sf
                    full+=1
                    for ell in (2,3,5,7,11):
                        assert modular_rank(M,ell)==sum(v%ell!=0 for v in sf)
                        modchecks+=1
                if H==set(range(1,m+1)):
                    assert ds==[1]*(p-1)
                    assert sf==[1]*(p+q-2)+[abs(p-q*m)]
                # Equality in the universal tournament quotient rank bound
                # is equivalent to constant periodic overlap mod ell.
                B=tournament(p,H);D=quotient_matrix(B)
                for ell in (2,3,5,7):
                    r=sum(d%ell!=0 for d in ds)
                    assert r>=m
                    equal=all((sum(int((h+t)%p in H) for h in H)-m)%ell==0
                              for t in range(1,p))
                    assert (r==m)==equal
                    if equal:
                        assert m*(m+1)%ell==0
                        extremal+=1
    for p in range(3,48,4):
        if not prime(p): continue
        m=(p-1)//2;k=(p+1)//4
        H={x*x%p for x in range(1,p)}
        assert len(H)==m and not any(-x%p in H for x in H)
        assert all(sum((h+t)%p in H for h in H)==k-1 for t in range(1,p))
        B=tournament(p,H);D=quotient_matrix(B)
        assert smith(D)==[1]*m+[k]*m
        for q in sorted({2,max(2,m),m+1,p+1,3*p+1}):
            sf,ds=check_reduced(p,q,H);paley+=1
            assert sf==[1]*(q-1)+combine_cyclic_factors([1]*m+[k]*m+[abs(p-q*m)])
            if p<=11 and q<=p+1:
                assert smith(full_crt(p,q,H))==sf;full+=1
            for ell in (2,3,5,7,11,13,17,19):
                r=sum(d%ell!=0 for d in sf)
                expected=p+q-1-(m if k%ell==0 else 0)-int((p-q*m)%ell==0)
                assert r==expected
                if q==m+1 and k%ell==0:
                    assert r==p and p*q==r*(r+1)//2
                if q==m and k%ell==0:
                    assert r==p-1-int(ell==2)
    print(f'PASS {reduced} general reduced Smith cases; {full} literal cyclic Smith cases; '
          f'{modchecks} independent modular ranks; {paley} Paley Smith cases; '
          f'{extremal} extremal quotient checks')

if __name__=='__main__':
    main()
