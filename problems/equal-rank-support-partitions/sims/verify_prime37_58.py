#!/usr/bin/env python3
"""Exact regression for binary rank thresholds modulo 7, 17, and 37.
Uses only the Python standard library. The universal proof is Hadamard's
inequality in the accompanying manuscript; this checks its integer margins
and compares exact rational and modular ranks on exhaustive/sampled matrices.
"""
from fractions import Fraction
from itertools import product, combinations
from random import Random

def rank_q(A):
    a = [[Fraction(x) for x in row] for row in A]
    m = len(a)
    n = len(a[0]) if m else 0
    r = 0
    for j in range(n):
        pivot = next((i for i in range(r, m) if a[i][j]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        q = a[r][j]
        a[r] = [x/q for x in a[r]]
        for i in range(m):
            if i != r and a[i][j]:
                q = a[i][j]
                a[i] = [x-q*y for x,y in zip(a[i],a[r])]
        r += 1
        if r == m:
            break
    return r

def rank_mod(A, p):
    a = [[x % p for x in row] for row in A]
    m = len(a)
    n = len(a[0]) if m else 0
    r = 0
    for j in range(n):
        pivot = next((i for i in range(r, m) if a[i][j]), None)
        if pivot is None:
            continue
        a[r], a[pivot] = a[pivot], a[r]
        inv = pow(a[r][j], -1, p)
        a[r] = [(x*inv) % p for x in a[r]]
        for i in range(m):
            if i != r and a[i][j]:
                q = a[i][j]
                a[i] = [(x-q*y) % p for x,y in zip(a[i],a[r])]
        r += 1
        if r == m:
            break
    return r

def check_hadamard_integer_margin():
    for prime, top in ((7,5),(17,6),(37,7)):
        for k in range(1,top+1):
            lhs = (k+1)**(k+1)
            rhs = (prime*(2**k))**2
            assert lhs < rhs, (prime,k,lhs,rhs)
    assert all(7 % d for d in range(2,3))
    assert all(17 % d for d in range(2,5))
    assert all(37 % d for d in range(2,7))

def check_exhaustive_small():
    count = 0
    for m,n in ((1,1),(2,2),(2,3),(3,3),(3,4),(3,5)):
        for bits in product((0,1), repeat=m*n):
            A = [bits[i*n:(i+1)*n] for i in range(m)]
            rq = rank_q(A)
            for p, cap in ((7,4),(17,5),(37,6)):
                rp = rank_mod(A,p)
                assert min(rq,cap+1) == min(rp,cap+1), (A,p,rq,rp)
            count += 1
    return count

def check_all_submatrices(A):
    m,n=len(A),len(A[0])
    for rm in range(1<<m):
        rows=[i for i in range(m) if rm>>i&1]
        for cm in range(1<<n):
            cols=[j for j in range(n) if cm>>j&1]
            if not rows or not cols:
                continue
            B=[[A[i][j] for j in cols] for i in rows]
            rq=rank_q(B)
            for p,cap in ((7,4),(17,5),(37,6)):
                rp=rank_mod(B,p)
                assert min(rq,cap+1)==min(rp,cap+1),(B,p,rq,rp)

def check_random_submatrices(A, rng, count=5000):
    m,n=len(A),len(A[0])
    for _ in range(count):
        rm=rng.randrange(1,1<<m); cm=rng.randrange(1,1<<n)
        rows=[i for i in range(m) if rm>>i&1]
        cols=[j for j in range(n) if cm>>j&1]
        B=[[A[i][j] for j in cols] for i in rows]
        rq=rank_q(B)
        for p,cap in ((7,4),(17,5),(37,6)):
            rp=rank_mod(B,p)
            assert min(rq,cap+1)==min(rp,cap+1),(B,p,rq,rp)

def check_sampled():
    rng=Random(0x37A58)
    matrices=0
    for m,n in ((4,7),(6,7),(7,7),(8,7)):
        for _ in range(2):
            A=[[rng.randrange(2) for _ in range(n)] for _ in range(m)]
            check_all_submatrices(A)
            matrices+=1
    for m,n in ((8,8),(9,9)):
        A=[[rng.randrange(2) for _ in range(n)] for _ in range(m)]
        check_random_submatrices(A,rng)
        matrices+=1
    return matrices

if __name__ == '__main__':
    check_hadamard_integer_margin()
    e=check_exhaustive_small()
    s=check_sampled()
    print('HADAMARD MARGINS: p=7 through k=5; p=17 through k=6; p=37 through k=7, PASS')
    print(f'EXHAUSTIVE: {e} binary matrices, exact truncated rank agreement for all three primes, PASS')
    print(f'SAMPLED: {s} binary matrices with exhaustive or 5,000 sampled submatrices each, exact truncated rank agreement for all three primes, PASS')
