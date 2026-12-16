#!/usr/bin/env python3
"""Exact rational certificates for the symmetrized asymmetric theorem.
All reported comparisons use integers/Fraction; decimals are display only.
"""
from fractions import Fraction as F
from math import comb
from itertools import combinations


def rank(xs):
    """GF(2) rank of a list of column bit-vectors."""
    basis = {}
    for x in xs:
        while x:
            j = x.bit_length()-1
            if j in basis:
                x ^= basis[j]
            else:
                basis[j] = x
                break
    return len(basis)


def rank_table(xs):
    return [rank([x for i,x in enumerate(xs) if mask>>i&1])
            for mask in range(1<<len(xs))]


def dual_table(R):
    full = len(R)-1
    return [a.bit_count()+R[full^a]-R[full] for a in range(len(R))]


def tutte(R,x,y):
    r=R[-1]
    return sum((x-1)**(r-s)*(y-1)**(a.bit_count()-s)
               for a,s in enumerate(R))


def minors(R,e):
    n=(len(R)-1).bit_length()
    A=[(a&((1<<e)-1))|((a>>e)<<(e+1)) for a in range(1<<(n-1))]
    return [R[a] for a in A],[R[a|(1<<e)]-R[1<<e] for a in A]


def two_sum(R,S,e,f):
    D,K=minors(R,e);E,L=minors(S,f)
    return [d+v-(d-k)*(v-l) for v,l in zip(E,L) for d,k in zip(D,K)]


def permuted_equal(R,S,perm):
    return all(r==S[sum(1<<p for i,p in enumerate(perm) if a>>i&1)]
               for a,r in enumerate(R))


def direct_tests():
    tested=0
    for cols in ([1,2,3], [1,2,4,3,5,6,7], [1,1,2,3], [1,2,3,3]):
        R=rank_table(cols)
        n=len(cols)
        for h in (1,2):
            if n*h>12:
                continue
            V=rank_table([x for x in cols for _ in range(h)])
            for x,y in ((F(3,2),F(14,5)),(F(0),F(2,3)),(F(1),F(1)),(F(2,3),F(0))):
                S=sum(y**j for j in range(h))
                assert tutte(V,x,y)==S**R[-1]*tutte(R,1+(x-1)/S,y**h)
                tested+=1
        S=dual_table(R)
        for e in range(n):
            if R[1<<e]==0 or R[-1]>R[(len(R)-1)^(1<<e)]:
                continue
            P=two_sum(R,S,e,e)
            n1=n-1
            assert permuted_equal(P,dual_table(P),list(range(n1,2*n1))+list(range(n1)))
            D,K=minors(R,e);E,L=minors(S,e)
            assert tutte(P,F(1),F(1))==tutte(D,F(1),F(1))**2+tutte(K,F(1),F(1))**2
            for x in (F(1,2),F(1),F(3,2),F(14,5)):
                assert tutte(P,x,F(0))==tutte(R,x,F(0))*tutte(S,x,F(0))/x-tutte(K,x,F(0))*tutte(L,x,F(0))
                tested+=1
    print('Exact rank-table identities:',tested,'checks')


def uniform_axis_exact(m,r,h,x):
    s=sum(x**j for j in range(h));xp=1-1/s;yp=x**h
    a=sum(comb(m-j-1,m-r-1)*x**j for j in range(1,r+1))
    b=s**r*(sum(comb(m-j-1,m-r-1)*xp**j for j in range(1,r+1))+
            sum(comb(m-j-1,r-1)*yp**j for j in range(1,m-r+1)))
    return a,b


def upper_exact(m,r,h,x):
    if x<=1:
        return F(comb(m,r)),F(comb(m,r))*sum(x**j for j in range(h))**r
    u=x-1;alpha=x**h-1
    return (sum(comb(m,j)*u**(r-j) for j in range(r+1)),
            sum(comb(m,j)*alpha**j for j in range(r,m+1))/u**r)


def delta_exact(m,r,q=2):
    s=min(r,m-r)
    return sum(F(8*comb(m,a),q**((u:=(min(s,a)+1)//2)*(u+max(0,s-a))))
               for a in range(1,m//2+1))


def finite_checks():
    a,b=F(3,2),F(14,5);h=2
    assert a*b>4 and (a*b)**3>81*(a-1)*(b-1)
    m,r=700,490
    A,B=uniform_axis_exact(m,r,h,a);C,D=uniform_axis_exact(m,r,h,b)
    exact=A*B*C*D/(h**r*comb(m,r))**4
    assert exact<F(213,1000)
    print('Uniform four-axis exact ratio < 0.213:',float(exact))
    m,r=1000,701
    d=delta_exact(m,r)
    assert d<F(1,28)
    A,B=upper_exact(m,r,h,a);C,D=upper_exact(m,r,h,b)
    ratio=(4/(a*b))*A*B*C*D/F(h**r*comb(m,r),4)**4
    assert ratio<F(151,250)
    print('Connected self-dual finite-field witness:',2*h*m-2,'elements, bound',float(ratio),'; delta',float(d))


if __name__=='__main__':
    direct_tests()
    finite_checks()
