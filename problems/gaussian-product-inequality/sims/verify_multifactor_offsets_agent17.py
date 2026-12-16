#!/usr/bin/env python3
"""Exact diagnostics for q-integer majorization and Gaussian multi-factor bounds."""
from itertools import combinations_with_replacement
from math import ceil
from functools import reduce
from verify_gaussian_top_threshold_agent17 import G, mul, sub, ge, shift


def prod(ps):
    return reduce(mul, ps, (1,))


def qi(n):
    return (1,)*n


def factorial(n):
    return prod(qi(i) for i in range(1,n+1))


def main():
    maj=weighted=twotwo=boundary=shifted=0
    for m in range(6):
        for c in combinations_with_replacement(range(1,8),m):
            if any(sum(c[:j])<j*(j+1)//2 for j in range(1,m+1)):
                continue
            for x in range(3):
                for y in range(x+1,x+3):
                    for s in range(3):
                        N=x+y+m+s
                        L=mul(prod(qi(x+i) for i in c),G(N,y))
                        R=mul(prod(qi(y+i) for i in c),G(N,x))
                        assert ge(L,R),(c,x,y,N)
                        eq=s==0 and c==tuple(range(1,m+1))
                        assert (L==R)==eq
                        maj+=1
                        d=(y-x)*s
                        for h in {d//2,d,d+1}:
                            assert ge(L,shift(R,h))==(h<=d)
                            shifted+=1
    for m in range(1,5):
        for ks in combinations_with_replacement(range(1,4),m):
            K=sum(ks); S=sum(k*k for k in ks)
            T=(K*K+S+2*K-1)//(2*K)
            for ell in range(T,T+2):
                for a in range(ell,ell+2):
                    for b in range(a+1,a+3):
                        for s in range(2):
                            N=a+b+K-2*ell+s
                            F=prod(factorial(k) for k in ks)
                            L=mul(prod(G(a,k) for k in ks),G(N,b-ell))
                            R=mul(prod(G(b,k) for k in ks),G(N,a-ell))
                            assert ge(mul(F,L),mul(F,R)),(ks,a,b,ell,N)
                            weighted+=1
    for a in range(2,8):
        for b in range(a+1,10):
            for ell in range(a+1):
                for N in range(b-ell,a+b+5):
                    L=mul(mul(G(a,2),G(a,2)),G(N,b-ell))
                    R=mul(mul(G(b,2),G(b,2)),G(N,a-ell))
                    expected=ell>=3 and N>=a+b+4-2*ell
                    assert ge(L,R)==expected,(a,b,ell,N)
                    if expected:
                        assert L!=R
                    twotwo+=1
                    if ell==3 and N==a+b-2:
                        diff=sub(mul(G(a,2),G(N+1,b-2)),mul(G(b,2),G(N+1,a-2)))
                        residual=sub(shift(sub(L,R),3),diff)
                        assert not any(residual)
                        boundary+=1
    for m in range(4,9):
        L=mul(prod(qi(2) for _ in range(m)),qi(30))
        R=prod(qi(3) for _ in range(m))
        assert sub(L,R)[3]==1+m-m*(m-1)//2<0
    print(f'PASS {maj} majorization comparisons; {shifted} shifts; {weighted} factorial-weighted comparisons; {twotwo} two-factor threshold comparisons; {boundary} boundary identities; 5 persistent obstructions')

if __name__=='__main__':
    main()
