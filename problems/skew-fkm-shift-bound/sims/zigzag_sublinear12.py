#!/usr/bin/env python3
"""Exact odd square-coordinate identities; sample endpoint-ratio diagnostics.
All identities and positivity comparisons use integers/Fraction; displayed decimals
are diagnostics only, not part of the proof of the sublinear asymptotic theorem.
"""
from math import comb
from fractions import Fraction
from zigzag_radix12 import recurrences, mul, secants, endpoint_num
from zigzag_square_tail12 import tails


def tangents(M):
    T=[1]
    for m in range(1,M+1):
        T.append(sum(comb(2*m,2*j+1)*T[j]*T[m-1-j] for j in range(m)))
    return T


def ordinary(C,den):
    d=2*(len(C)-1)
    g=[sum(C[j]*comb(2*j,i) for j in range(len(C)))*2**i for i in range(d+1)]
    assert all(v%den==0 for v in g)
    return [v//den for v in g]


def main():
    M=80
    P,R=recurrences(M); E=secants(M); T=tangents(M);f=[1];fo=[1]
    for m in range(1,M+1):
        if m>1:
            f=mul(f,[(2*m-3)**2,1]);fo=mul(fo,[(2*m-2)**2,1])
        q=[x*y for x,y in zip(mul(fo,[-2*m,1]),T)]
        assert sum(q)==0
        C=[sum(q[j+1:]) for j in range(m)];assert min(C)>0
        tr=[sum((-1)**(j-i)*comb(j,i)*R[m][j+1]*2**(2*m-1-2*j)
                for j in range(i,m)) for i in range(m)]
        assert C==tr
        if m in [20,40,60,80]:
            for name,g in [('even',ordinary(tails(m,E,f),4**(m-1))),
                           ('odd',ordinary(C,2**(2*m-1)))]:
                d=len(g)-1;A=(m+9)//10
                L=max(Fraction((d-i+1)*g[i-1],m*g[i]) for i in range(1,d+1))
                en=endpoint_num(g,A)
                margin=min(Fraction(en[i],g[i]*A**i) for i in range(d+1))
                print(f'm={m} {name} A={A} max normalized ratio={float(L):.9f} min normalized endpoint={float(margin):.9g}')
    print(f'PASS odd central-factorial divided identities {M}/{M}')

if __name__=='__main__': main()
