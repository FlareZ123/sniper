#!/usr/bin/env python3
"""Exact compressed integer shift-word certificate for a punctured near-hook.

r >= s >= 1, r >= 2. A word is represented by (multiplicity, shifts).
The proof in near-hook-residues-agent3.md establishes all-parameter budgets;
this script independently checks the finite boundary and literal count formula.
"""
from math import comb, factorial, prod


def parameters(r, s):
    assert r >= s >= 1 and r >= 2
    B = comb(r+s, s)
    U = comb(r+s, s-1) + comb(r+s, s+1)
    D = (r+s)*B - U
    M = B + U - r*comb(r+s-1, s-1)
    A = [r*s*comb(s-1,k)*comb(r-1,k) for k in range(s)]
    return D, M, A


def pair_rows(r, s):
    """Rows (missing shift, two replacement shifts, multiplicity)."""
    _, _, A = parameters(r, s)
    if s < r:
        rows = [(0,r-1,s,1), (0,1,s,1)]
    else:
        rows = [(0,r-1,r-1,1), (0,r-1,1,2), (0,1,1,1)]
    for k in range(1,s):
        q, rho = divmod(A[k], k*k)
        a, b = divmod(rho, k)
        if q: rows.append((k,0,0,q))
        if a: rows.append((k,0,k-a,1))
        if b: rows.append((k,k-b,k-1,1))
    got = [0]*s
    for k,i,j,m in rows:
        assert 0 <= i < r and 0 <= j < r and m > 0
        got[k] += m*(i-k)*(j-k)
    assert got == A
    return rows


def budget(r,s):
    D,M,_ = parameters(r,s)
    rows = pair_rows(r,s)
    L = D - sum(m for _,_,_,m in rows)
    C = M - sum(m*(i+j-k) for k,i,j,m in rows)
    assert 0 <= C <= (r-1)*L, (r,s,L,C,(r-1)*L-C)
    return L,C,(r-1)*L-C


def certificate(r,s):
    """Full degree-(r+s+1) words, not varying-degree monomials."""
    L,C,_ = budget(r,s)
    long = tuple(range(r))
    short = tuple(range(s))
    rows = [(m,long+short[:k]+short[k+1:]+(i,j))
            for k,i,j,m in pair_rows(r,s)]
    if L:
        q, rem = divmod(C,L)
        if L-rem: rows.append((L-rem,long+short+(q,)))
        if rem: rows.append((rem,long+short+(q+1,)))
    assert all(m > 0 and len(w) == r+s+1 and min(w) >= 0
               and max(w) < r for m,w in rows)
    return rows


def chain(t,k):
    return comb(t+k-1,k)


def literal(t,r,s):
    """Independent count by the actual label of the join cell."""
    return factorial(r+s+1)*sum(
        (chain(t,r)-chain(t-k,r))*(chain(t,s)-chain(t-k,s))
        for k in range(1,t+1))


def evaluate(rows,t):
    return sum(m*prod(t+j for j in w) for m,w in rows)


def main():
    print('Finite exceptional budgets (r,s,L,C,K*L-C):')
    for r in range(3,6):
        for s in range(3,r+1):
            print(r,s,*budget(r,s))
    print('Two by two:',budget(2,2))
    shapes = evaluations = full = 0
    for r in range(2,41):
        for s in range(1,r+1):
            rows=certificate(r,s)
            n=r+s+1
            ts=range(1,n+2) if r<=12 else range(1,5)
            if r<=12: full+=1
            for t in ts:
                assert evaluate(rows,t)==literal(t,r,s),(r,s,t)
                evaluations+=1
            shapes+=1
    stress=0
    for r in (41,64,100,200,500,1000):
        for s in sorted({1,2,3,5,r//2,r-1,r}):
            budget(r,s); stress+=1
    print(f'{shapes} shapes; {evaluations} independent weak-map evaluations; '
          f'{full} whole polynomial comparisons; {stress} large budget checks')
    print('PASS: all certificate words have literal degree N and allowed shifts.')

if __name__=='__main__':
    main()
