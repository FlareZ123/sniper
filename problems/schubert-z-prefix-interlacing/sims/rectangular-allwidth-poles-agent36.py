#!/usr/bin/env python3
"""Exact low-width certificate for rectangular symbol pole inequalities."""
from fractions import Fraction


def op(F, a):
    return [a*F[0]] + [F[j-1]+(j+a)*F[j] for j in range(1,len(F))] + [F[-1]]


def polydata(c):
    F = []
    for l in range(c+1):
        p = [1]
        for i in range(c+1):
            if i != l:
                p = op(p, i)
        F.append(p)
    D = [2*v+((j+1)*F[0][j+1] if j<c else 0) for j,v in enumerate(F[0])]
    K = [sum((c+1-2*l)*(c+1-l)*F[l][j] for l in range(c+1))
         for j in range(c+1)]
    return D, K


def rem(a, b):
    a = list(map(Fraction,a))
    b = list(map(Fraction,b))
    while a and len(a) >= len(b):
        d = len(a)-len(b)
        q = a[-1]/b[-1]
        for i in range(len(b)):
            a[d+i] -= q*b[i]
        while a and a[-1] == 0:
            a.pop()
    return a


def certificate(c):
    D,K = polydata(c)
    R = [-v for v in rem(K,D)]
    a,b = D,R
    degree = c
    while b:
        assert len(a)==degree+1 and len(b)==degree and a[-1]>0 and b[-1]>0, (c,degree)
        a,b = b,[-v for v in rem(a,b)]
        degree -= 1
    assert degree==0 and len(a)==1


if __name__ == '__main__':
    for c in range(1,24):
        certificate(c)
        print(f'c={c:2d}: PASS ({c} positive PRS stages)', flush=True)
    print('All exact low-width certificates passed.')
