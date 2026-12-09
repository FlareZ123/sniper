#!/usr/bin/env python3
"""Exact diagnostics for centered signed-alphabet residual theorem (not proof)."""
from fractions import Fraction as F
from math import comb
import random


def conv(a, b, d):
    return [sum((a[i]*b[k-i] for i in range(k+1)), F(0)) for k in range(d+1)]


def e_finite(alphabet, d):
    a = [F(1)] + [F(0)]*d
    for x in alphabet:
        for k in range(d, 0, -1):
            a[k] += x*a[k-1]
    return a


def neg_geometric(p, rho, d):
    a = [F(1)]
    for k in range(1, d+1):
        a.append(-rho*p**k*a[-1]/(1-p**k))
    return a


def e_signed(q, rho, d):
    p = 1/q
    positive = [1/(q**l-1) for l in range(1,d+1) for _ in range(2*(d-l+1))]
    return conv(e_finite(positive,d),neg_geometric(p,rho,d),d)


def shifted(a, M, d):
    return [sum((comb(M-j,k-j)*a[j] for j in range(k+1)),F(0)) for k in range(d+1)]


def det(a):
    a = [list(map(F,row)) for row in a]
    n = len(a)
    out = F(1)
    for j in range(n):
        i = next((i for i in range(j,n) if a[i][j]),None)
        if i is None: return F(0)
        if i != j:
            a[j],a[i] = a[i],a[j]
            out = -out
        p = a[j][j]
        out *= p
        for i in range(j+1,n):
            if not a[i][j]: continue
            c = a[i][j]/p
            for k in range(j+1,n):
                a[i][k] -= c*a[j][k]
            a[i][j] = F(0)
    return out


def coeff(a, k):
    return a[k] if 0 <= k < len(a) else F(0)


def partitions(w,h):
    if not h:
        yield ()
    else:
        for i in range(w,-1,-1):
            for tail in partitions(i,h-1):
                yield (i,)+tail


def schur_e(a, lam):
    w = lam[0] if lam else 0
    cols = [sum(x >= j for x in lam) for j in range(1,w+1)]
    return det([[coeff(a,cols[i]-i+j) for j in range(w)] for i in range(w)])


def h_from_e(a, n):
    out=[F(1)]
    for k in range(1,n+1):
        out.append(sum(((-1)**(j-1)*a[j]*out[k-j] for j in range(1,min(k,len(a)-1)+1)),F(0)))
    return out


def schur_h(a,lam):
    return det([[coeff(a,lam[i]-i+j) for j in range(len(lam))] for i in range(len(lam))])


def main():
    rng=random.Random(101169)
    rect=shapes=res=0
    for h in range(1,7):
        for case in range(5):
            weights = [rng.randrange(1,50) for _ in range(case+1)]
            neg=[-F(99*w,100*sum(weights)) for w in weights]
            e=e_finite([F(1)]*(2*h)+neg,2*h+len(neg))
            H=h_from_e(e,2*h+9)
            for w in range(1,8):
                assert schur_h(H,(w,)*h)>0
                assert schur_h(H,(w,)*h)==schur_e(e,(w,)*h)
                rect+=1
            for _ in range(10):
                lam=tuple(sorted((rng.randrange(1,8) for _ in range(rng.randrange(1,h+1))),reverse=True))
                assert schur_h(H,lam)>=0
                assert schur_h(H,lam)==schur_e(e,lam)
                shapes+=1
    for d in range(1,9):
        for q in (F(1001,1000),F(101,100),F(7,6),F(2),F(5)):
            rho=F(999,1000)
            a=e_signed(q,rho,d)
            for r in range(1,d+2):
                h=d-r+1
                for lam in partitions(r,h):
                    assert schur_e(a,lam)>=0,(d,q,r,lam)
                    shapes+=1
                assert schur_e(a,(r,)*h)>0
                rect+=1
            for sigma in (1,3):
                E=shifted(a,d*(d+1)+sigma-1,d)
                for r in range(1,d+2):
                    A0=tuple(range(r))
                    assert (-1)**(r*(r-1)//2)*det([[coeff(E,d-i-j) for j in A0] for i in A0])>0
                    res+=1
                    for _ in range(8):
                        A=sorted(rng.sample(range(d+1),r));B=sorted(rng.sample(range(d+1),r))
                        assert (-1)**(r*(r-1)//2)*det([[coeff(E,d-i-j) for j in B] for i in A])>=0
                        res+=1
    print(f'PASS rectangles={rect} Schur_shapes={shapes} residual_minors={res}')


if __name__=='__main__': main()
