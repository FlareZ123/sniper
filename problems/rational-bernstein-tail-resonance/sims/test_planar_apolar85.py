#!/usr/bin/env python3
"""Exact diagnostics for binomial-normalized binary jets.
Not a substitute for the analytic recurrence-localization proof.
No external dependencies. All random seeds and arithmetic are reproducible.
"""
from fractions import Fraction as Q
from math import comb, factorial, isqrt
from random import Random

RNG = Random(851226)


def mul(p,q):
    out = [Q(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):
            out[i+j] += a*b
    return out


def polynomial(roots):
    p=[Q(1)]
    for lam in roots:
        p=mul(p,[-lam,Q(1)])
    return p


def recurrence(roots,L):
    p=polynomial(roots)
    r=len(roots)
    if r==0:
        return [Q(0)]*(L+1)
    d=[Q(RNG.randint(-5,5)) for _ in range(r)]
    while len(d)<=L:
        d.append(-sum(p[j]*d[-r+j] for j in range(r)))
    return d


def rank(mat):
    mat=[list(row) for row in mat]
    nr=len(mat)
    nc=len(mat[0]) if nr else 0
    k=0
    for col in range(nc):
        piv=next((i for i in range(k,nr) if mat[i][col]),None)
        if piv is None:
            continue
        mat[k],mat[piv]=mat[piv],mat[k]
        v=mat[k][col]
        mat[k]=[x/v for x in mat[k]]
        for i in range(k+1,nr):
            v=mat[i][col]
            if v:
                mat[i]=[x-v*y for x,y in zip(mat[i],mat[k])]
        k+=1
        if k==nr:
            break
    return k


def hilbert(d):
    L=len(d)-1
    return [rank([[d[i+j] for j in range(k+1)] for i in range(L-k+1)])
            for k in range(L+1)]


def check_hilbert(d):
    if not any(d):
        return 0
    L=len(d)-1
    H=hilbert(d)
    r=next((k for k,h in enumerate(H) if h<k+1),L+1)
    assert 2*r<=L+2
    assert H==H[::-1]
    assert H==[min(k+1,L-k+1,r) for k in range(L+1)]
    assert sum(H)==r*(L+2-r)
    return 1


def check_stride(d,roots,q):
    p=polynomial([a**q for a in roots])
    count=0
    for j in range(len(d)-(len(p)-1)*q):
        assert sum(p[k]*d[j+k*q] for k in range(len(p)))==0
        count+=1
    return count


def main():
    # Full factorial cancellation, independently of recurrence generation.
    factorial_tests=0
    for L in range(1,30):
        for r in range(1,L+1):
            for j in range(L-r+1):
                for k in range(r+1):
                    J=j+k
                    got=comb(L,J)*(factorial(J)//factorial(j))*(factorial(L-J)//factorial(L-r-j))
                    expected=factorial(L)//(factorial(j)*factorial(L-r-j))
                    assert got==expected
                    factorial_tests+=1
    # Generic and confluent binary catalecticants, including endpoint roots.
    rank_tests=stride_tests=0
    pool=[Q(-5,3),Q(-1,4),Q(1,100),Q(1,2),Q(1),Q(2),Q(17)]
    for L in range(1,22):
        for _ in range(12):
            rank_tests+=check_hilbert([Q(RNG.randint(-2,2)) for j in range(L+1)])
            r=RNG.randint(1,(L+2)//2)
            a=RNG.randint(0,r)
            b=RNG.randint(0,r-a)
            roots=[RNG.choice(pool) for j in range(r-a-b)]
            inner=recurrence(roots,L-a-b)
            d=[Q(RNG.randint(-3,3)) for j in range(a)]+inner+[Q(RNG.randint(-3,3)) for j in range(b)]
            rank_tests+=check_hilbert(d)
            for q in range(1,5):
                stride_tests+=check_stride(inner,roots,q)
    # Exactly evaluate normalized weighted l2 moments for widely spaced,
    # clustered, and repeated roots, plus destructive cancellation.
    # These are finite stress diagnostics, not universal constants.
    moment_tests=0
    worst={k:Q(0) for k in (1,2,4)}
    for L in (20,50,100,250,600,1200):
        for roots in ([Q(1)], [Q(1,10000),Q(10000)], [Q(1),Q(1)],
                      [Q(999,1000),Q(1),Q(1001,1000)],
                      [Q(1,3),Q(1,3),Q(-1,3),Q(3),Q(3)],
                      [Q(3,2)]*min(8,L//2)):
            r=len(roots)
            d=recurrence(roots,L)
            c=[comb(L,j)*d[j] for j in range(L+1)]
            norm=sum(x*x for x in c)
            if not norm:
                continue
            w=isqrt(r*(L+1))
            w+=w*w<r*(L+1)
            J=[Q(0),Q(L)]+[L*abs(a)/(1+abs(a)) for a in roots]
            for k in worst:
                ratio=sum((1+min(abs(j-x) for x in J)/w)**(2*k)*v*v
                          for j,v in enumerate(c))/norm
                worst[k]=max(worst[k],ratio)
                moment_tests+=1
    print('factorial normalization checks:',factorial_tests)
    print('exact catalecticant Hilbert profiles:',rank_tests)
    print('exact powered-root stride equations:',stride_tests)
    print('exact weighted moment stress diagnostics:',moment_tests)
    print('largest observed weighted moment ratios:',{k:round(float(v),6) for k,v in worst.items()})
    print('PASS; finite diagnostics only, no universal numerical proof.')


if __name__=='__main__':
    main()
