#!/usr/bin/env python3
"""Exhaustive GF(3) checks for the canonical rank-three local lemmas.
Analytic proof applies over every field of characteristic != 2.
"""
from itertools import product

def rank(a, p):
    a = [list(a[3*i:3*i+3]) for i in range(3)]
    r = 0
    for j in range(3):
        k = next((k for k in range(r, 3) if a[k][j] % p), None)
        if k is None:
            continue
        a[r], a[k] = a[k], a[r]
        v = pow(a[r][j] % p, -1, p)
        a[r] = [x*v % p for x in a[r]]
        for k in range(r+1, 3):
            c = a[k][j] % p
            a[k] = [(x-c*y) % p for x, y in zip(a[k], a[r])]
        r += 1
    return r

def diag(a,b,c,p):
    return (a%p,0,0,0,b%p,0,0,0,c%p)

def add(a,b,p):
    return tuple((x+y)%p for x,y in zip(a,b))

def neg(a,p):
    return tuple(-x%p for x in a)

def shear(i,j,c,p):
    a = list(diag(-1,-1,-1,p)); a[3*i+j] = c%p
    return tuple(a)

def main():
    p=3
    T = [diag(1,1,-1,p),diag(1,-1,1,p),diag(-1,1,1,p)]
    D = diag(-1,-1,-1,p)
    Q = T+[D]
    exceptional = {shear(i,j,c,p) for i in range(3) for j in range(3) if i!=j for c in range(1,p)}
    matrices = [a for a in product(range(p),repeat=9) if rank(a,p)==3]
    assert len(matrices)==11232
    checked_triangle=checked_quad=checked_diamond=0
    found=set()
    for B in matrices:
        if B not in {neg(A,p) for A in T}:
            rs=[rank(add(B,A,p),p) for A in T]
            checked_triangle+=1
            if rs==[1,1,1]:
                assert B==D
            elif sum(rs)<5:
                assert sorted(rs)==[1,1,2]
                found.add(B)
        if B not in {neg(A,p) for A in Q}:
            assert sum(rank(add(B,A,p),p) for A in Q)>=6
            checked_quad+=1
    assert found==exceptional
    for X in sorted(exceptional):
        S=T+[X]
        for B in matrices:
            if B not in {neg(A,p) for A in S}:
                assert sum(rank(add(B,A,p),p) for A in S)>=6
                checked_diamond+=1
    print(f'PASS GL3(F3)={len(matrices)}; triangle={checked_triangle}; '
          f'quadruple={checked_quad}; diamond={checked_diamond}; exceptional={len(found)}')

if __name__=='__main__':
    main()
