#!/usr/bin/env python3
"""Exact ordered three-stage kernel, checked against every gap history n<=9."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, permutations
from math import factorial
from cophenetic_cubic3 import moments


def kernel(n,i,j):
    """F(i,j) in E[X_a X_i X_j]=(h_a/h_j)*v_j*F(i,j), a<=i<=j."""
    den=(j+4)*(j+5)
    return (F(j*j-6*j*n-3*j+6*n*n-4,den)
            -F(2*n*(n+1),i+1)
            +F(4*(j+2)*(n+2)*(2*j*n+3*j+8*n+9),(i+2)*den)
            -F(6*(j+2)*(j+3)*(n+2)*(n+3),(i+3)*den))


def three(n,a,b,c):
    """Exact unnormalized joint centered third moment of sorted stages."""
    return F((a-1)*(c+1),(a+1)*(c-1))*moments(n,c)[1]*kernel(n,b,c)


def self_test():
    total=checks=0
    for n in range(2,10):
        triples=list(combinations_with_replacement(range(2,n+1),3))
        sums=[0]*len(triples)
        for order in permutations(range(n-1)):
            left=list(range(n)); right=list(range(n)); sizes=[1]*n
            Q=0; x=[0]*(n+1)
            for k,g in zip(range(n,1,-1),order):
                x[k]=(k+1)*Q-n*(n-k)
                l=left[g];r=right[g+1];a=sizes[l];b=sizes[g+1]
                Q+=a*b;sizes[l]=a+b;left[r]=l;right[l]=r
            for p,(a,b,c) in enumerate(triples):
                sums[p]+=x[a]*x[b]*x[c]
        count=factorial(n-1)
        for (a,b,c),v in zip(triples,sums):
            exact=F(v,count*(a+1)*(b+1)*(c+1))
            assert exact==three(n,a,b,c),(n,a,b,c,exact,three(n,a,b,c))
        total+=count;checks+=len(triples)
        print(f'n={n}: all {len(triples)} ordered triple moments pass')
    print(f'{checks} exact triple identities over {total} uniform histories')


if __name__=='__main__':
    self_test()
