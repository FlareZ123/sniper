#!/usr/bin/env python3
"""Exact Gaussian Schur and resolvent identities without square roots."""
from fractions import Fraction as F
from math import prod


def solve(a, b):
    n = len(b)
    t = [list(row)+[rhs] for row, rhs in zip(a,b)]
    for i in range(n):
        pivot = next(j for j in range(i,n) if t[j][i])
        t[i],t[pivot]=t[pivot],t[i]
        d=t[i][i]
        t[i]=[x/d for x in t[i]]
        for j in range(n):
            if i != j:
                c=t[j][i]
                t[j]=[x-c*y for x,y in zip(t[j],t[i])]
    return [row[-1] for row in t]


def main():
    count=0
    for r in [F(1,2),F(2,3),F(3,4),F(1,5),F(5,7)]:
        for n in range(1,13):
            # After diagonal scaling: c_j = r^(j*j/2) z_j.
            a=[[r**(-i*j) for j in range(1,n+1)] for i in range(1,n+1)]
            c=solve(a,[F(1)]*n)
            assert 1-sum(c)==prod(1-r**j for j in range(1,n+1))
            assert c[0]==r*(1-r**n)/(1-r)
            count+=2
    print(f'{count} exact Gaussian Schur and first-resolvent-coordinate identities passed')


if __name__=='__main__':
    main()
