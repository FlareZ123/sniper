#!/usr/bin/env python3
"""Finite exact tests of the analytic augmented-lattice residue formulas.
The infinite Cauchy growth and positivity arguments are proved in the note.
"""
from fractions import Fraction as F
from math import prod


def rad(q,k):
    return F(q)**k+F(q)**(-k)-2


def signed(b,k):
    return F(b)**k-F(b)**(-k)


def base_residues(q,N):
    Q=F(1,q)
    G=[F(1)]
    for i in range(1,2*N+1):
        G.append(G[-1]*(1-Q**i))
    return [F(1)]+[(-1)**k*(1+Q**k)*Q**(k*(k-1)//2)*G[N]**2/(G[N-k]*G[N+k]) for k in range(1,N+1)]


def poly_product(x,roots):
    return prod(x-r for r in roots)


def check_family(q,N,signed_base,T,P):
    u=[rad(q,k) for k in range(N+1)]
    c=base_residues(q,N)
    if signed_base:
        b=int(q**0.5)
        assert b*b==q
        nodes=[signed(b,k) for k in range(-N,N+1)]
        base=[c[abs(k)]/(2 if k else 1) for k in range(-N,N+1)]
        A=lambda x:x*prod(1-x*x/v for v in u[1:])
    else:
        nodes=u
        base=c
        A=lambda x:x*prod(1-x/v for v in u[1:])
    full=nodes+T
    assert len(set(full))==len(full)
    lead=(-1)**N/prod(u[1:])
    Pfun=lambda x:poly_product(x,P)
    r=[Pfun(x)*v/poly_product(x,T) for x,v in zip(nodes,base)]
    r += [Pfun(t)/(A(t)*poly_product(t,[v for v in T if t!=v])) for t in T]
    for x,v in zip(full,r):
        assert v==Pfun(x)/(lead*poly_product(x,[y for y in full if y!=x]))
    # The analytic limit uses these exact cancellation identities.
    degree=len(full)-1-len(P)
    for m in range(degree):
        assert sum(v*x**m for v,x in zip(r,full))==0
    for z in [F(-13,17),F(4,17),F(11,17)]:
        if z not in full:
            assert sum(v/(z-x) for x,v in zip(full,r))==Pfun(z)/(A(z)*poly_product(z,T))
    return len(full)+degree+3


def check_signs():
    # gap index b_i gives sign of canonical product; the H' factor
    # contributes (-1)^(s-1-i). Consecutive sign changes occur precisely
    # when gap indices have the same parity.
    from itertools import combinations_with_replacement
    count=0
    for s in range(1,7):
        for gaps in combinations_with_replacement(range(7),s):
            signs=[(-1)**(g+s-1-i) for i,g in enumerate(gaps)]
            v=sum(x!=y for x,y in zip(signs,signs[1:]))
            assert v==sum((y-x)%2==0 for x,y in zip(gaps,gaps[1:]))
            # construct a polynomial whose roots lie precisely between sign changes
            t=[F(i+1) for i in range(s)]
            roots=[(t[i]+t[i+1])/2 for i in range(s-1) if signs[i]!=signs[i+1]]
            vals=[poly_product(x,roots) for x in t]
            sign=1 if vals[0]*signs[0]>0 else -1
            assert all(sign*x*y>0 for x,y in zip(vals,signs))
            assert len(roots)==v
            count+=1
    return count


def check_augmented():
    checks=0
    for q in (2,3,4,5,9,16):
        for N in range(2,7):
            for s in range(1,min(4,N)+1):
                T=[(rad(q,i)+rad(q,i+1))/2 for i in range(s)]
                checks+=check_family(q,N,False,T,[])
                if s>=2:
                    checks+=check_family(q,N,False,T,[F(1,19)])
                if q in (4,9,16):
                    b=int(q**.5)
                    T=[(signed(b,i)+signed(b,i+1))/2 for i in range(-s//2,-s//2+s)]
                    checks+=check_family(q,N,True,T,[])
                    if s>=2:
                        checks+=check_family(q,N,True,T,[F(1,19)])
    return checks


if __name__=='__main__':
    print('augmented residue/cancellation checks:',check_augmented())
    print('sign pattern checks:',check_signs())
    print('PASS')
