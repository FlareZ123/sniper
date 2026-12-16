#!/usr/bin/env python3
"""Exact checks for uniform-clique-palette separator constructions (no external packages)."""
from fractions import Fraction
from itertools import product, combinations
from math import ceil, log, sqrt


def count_by_tuples(k, lists, right):
    # C has k-1 vertices, all list D=range(k). Each leftover x has (k-1)! extensions.
    D=set(range(k)); N=k-1
    total=0
    for x in D:
        avail=[sorted(set(L)-(D-{x})) for L in lists]
        for tup in product(*avail):
            W=set(tup)
            ways=1
            for T in right:
                ways*=k-len(W&set(T))
            total+=ways
    return Fraction(total, k*N**len(right))


def shared_construction(k,r,t,blocks):
    assert 2<=t<=r-1<=k-2
    D=set(range(k)); N=k-1
    sizes=[k//t+(i<k%t) for i in range(t)]
    b=max(sizes); a=k-b
    U=set(range(k,k+b))
    L=[]; j=0
    for d in sizes:
        O=set(range(j,j+d)); j+=d
        L.append((D-O)|set(range(k,k+d)))
    L += [D]*(r-t)
    R=[U|{(s+i)%k for i in range(a)} for s in range(k)]*blocks
    return L,R


def two_special_formula(k,blocks):
    a=k//2; b=k-a; N=k-1
    m1=Fraction(2*a*a+a*b+b*b,k); m2=a*(b-1)
    q1=Fraction(k-2,N)**a
    q2=Fraction(k-3,N)**a*Fraction(k-2,N)**b
    return m1*q1**blocks+m2*q2**blocks


def guaranteed_blocks(k,t):
    b=(k+t-1)//t
    # Mathematical bound rounded up. Floating value used only to choose a candidate;
    # direct integer inequalities below certify strictness for each finite test.
    return ceil((k-1)/k*(log(4*b)+(t-1)*log(2))/(1-b/k))


def exact_upper(k,t,blocks):
    b=(k+t-1)//t; a=k-b; N=k-1
    from math import comb
    out=Fraction(0)
    for j in range(1,min(b,t)+1):
        q=Fraction(k-j-1,N)**a*Fraction(k-j,N)**b
        out+=comb(b,j)*j*(j+1)**(t-1)*q**blocks
    return out


def separated_groups(k,r,g):
    D=set(range(k)); B=set(range(k,2*k)); offset=k; L=[]
    for i in range(g):
        d=k//g+(i<k%g)
        bi=set(range(offset,offset+d)); offset+=d
        for j in range((k+d-1)//d):
            O={(j*d+h)%k for h in range(d)}
            L.append((D-O)|bi)
    assert len(L)<=r
    L += [D]*(r-len(L))
    return L,B


def check():
    n_exact=n_upper=n_group=0
    for k in range(4,10):
        for r in range(3,min(k,6)):
            for t in range(2,r):
                for blocks in (1,2,4):
                    L,R=shared_construction(k,r,t,blocks)
                    q=count_by_tuples(k,L,R)
                    assert q<=exact_upper(k,t,blocks)
                    if t==2: assert q==two_special_formula(k,blocks)
                    n_exact+=1
    for k in range(4,150):
        for t in range(2,min(k-1,12)):
            B=guaranteed_blocks(k,t)
            assert exact_upper(k,t,B)<1
            n_upper+=1
    for k in range(7,15):
        for r in range(6,k):
            g=1
            while (g+1)*(g+2)<=r:g+=1
            L,B=separated_groups(k,r,g)
            D=set(range(k))
            for x in D:
                avail=[set(l)-(D-{x}) for l in L]
                # Test by hitting sets of <g external colors. The group structure
                # also supplies a coloring with exactly g external colors.
                for j in range(g):
                    for W in combinations(B,j):
                        assert not all(A & ({x}|set(W)) for A in avail)
                assert any(all(A&({x}|set(W)) for A in avail) for W in combinations(B,g))
                n_group+=1
    print('tuple exact checks',n_exact,'rational strictness checks',n_upper,'group hitting-number checks',n_group)
    print('all PASS')


if __name__=='__main__':check()
