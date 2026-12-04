#!/usr/bin/env python3
"""Exact standard-library diagnostics for the independent-scale rank-one theorem.
Universal proof is analytic, not based on this finite test.
"""
from fractions import Fraction as Q
from itertools import product
import random


def mm(A, B):
    n = len(A)
    return [[sum(A[i][k] * B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]


def eye(n):
    return [[int(i == j) for j in range(n)] for i in range(n)]


def power(A, n):
    R = eye(len(A))
    while n:
        if n & 1:
            R = mm(R, A)
        A = mm(A, A)
        n >>= 1
    return R


def tr(A):
    return sum(A[i][i] for i in range(len(A)))


def gram(V):
    return [[sum(a*b for a,b in zip(x,y)) for y in V] for x in V]


def deficit(A, B, a, b, order):
    u, v = len(a), len(b)
    m = u + v
    AA, BB = tr(power(A, m)), tr(power(B, m))
    AB = tr(mm(power(A, m-1), B))
    BA = tr(mm(A, power(B, m-1)))
    X = (m-1)*sum(x**m for x in a)-sum(a)*sum(x**(m-1) for x in a)
    Y = (m-1)*sum(x**m for x in b)-sum(b)*sum(x**(m-1) for x in b)
    T = eye(len(A))
    for i in order:
        T = mm(T, A if i == 0 else B)
    scale = 1
    for x in a+b:
        scale *= x
    return X*AA + Y*BB - sum(x**(m-1) for x in a)*sum(b)*AB - sum(a)*sum(x**(m-1) for x in b)*BA + m*scale*tr(T)


def main():
    # x=y**u eliminates all fractional exponents in the pointwise lemma.
    count = 0
    for u in range(2, 11):
        for v in range(u, 21):
            m = u+v
            for y,t in product([Q(i,12) for i in range(13)], [Q(1,9),Q(1,3),Q(2,3),Q(1),Q(3,2),Q(3),Q(9)]):
                x=y**u
                lhs=v*(t**(v-1)*(1-x)+t**(1-u)*(1-x**(m-1)))
                rhs=m*(1-y**v)
                assert lhs >= rhs, (u,v,y,t,lhs-rhs)
                if v>u and y<1:
                    assert lhs > rhs
                count += 1
    rng = random.Random(20261204)
    matrix_count = 0
    for u in range(1, 7):
        for v in range(1, 11):
            for i in range(24):
                d=rng.randrange(2,5)
                A=gram([[rng.randrange(-3,4)] for _ in range(d)])
                B=gram([[rng.randrange(-3,4) for _ in range(d)] for _ in range(d)])
                a=[rng.randrange(0,6) for _ in range(u)]
                b=[rng.randrange(0,6) for _ in range(v)]
                order=[0]*u+[1]*v
                rng.shuffle(order)
                g=deficit(A,B,a,b,order)
                assert g>=0, (u,v,A,B,a,b,order,g)
                matrix_count+=1
    # Outlier equality: rank-one A and arbitrary B agreeing along its ray.
    A=[[1,0],[0,0]]
    B=[[2,0],[0,9]]
    assert deficit(A,B,[6],[3,3,3,3],[0,1,1,1,1])==0
    assert deficit(A,B,[6],[3,3,3,4],[0,1,1,1,1])>0
    assert deficit(A,B,[6,6],[3,3,3,3],[0,1,0,1,1,1])>0
    print(f'PASS: {count} rational pointwise inequalities; {matrix_count} exact integer PSD tuples; 3 equality tests')


if __name__ == '__main__':
    main()
