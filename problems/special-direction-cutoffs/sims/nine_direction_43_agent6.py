#!/usr/bin/env python3
"""Exact direct and moment checks for the F_43 nine-direction witness."""
from collections import Counter
from math import comb
P, N = 43, 21
D = (43, 0, 1, 6, 7, 8, 9, 14, 15)
A = (33, 37, 29, 7, 36, 7, 36, 14, 6)
C = (0, 21, 21, 21, 21, 21, 21, 21, 21)

def ell(t, x, y):
    return y if t == P else (x+t*y) % P

def profile(i, u):
    return (A[i]*pow(u,7,P)+C[i]) % P

def main():
    assert len(set(D)) == 9 and all(0 <= t <= P for t in D)
    prof = [[profile(i,u) for u in range(P)] for i in range(9)]
    assert all(sum(z) == P*N for z in prof)
    rawvar = [sum((v-N)**2 for v in z) for z in prof]
    assert all(v > 0 and v % P == 0 for v in rawvar)
    variances = [v//P for v in rawvar]
    assert sum(variances) == N*(P-N)
    coeff = [sum((a if j == 7 else 0) if t == P else a*comb(7,j)*pow(t,j,P)
                 for a,t in zip(A,D))%P for j in range(8)]
    assert coeff == [0]*8
    assert sum(C) % P == (8*N) % P
    W = {(x,y): sum(profile(i,ell(t,x,y)) for i,t in enumerate(D))
         for x in range(P) for y in range(P)}
    assert Counter(W.values()) == {8*N:P*(P-N),8*N+P:P*N}
    S = {z for z,w in W.items() if w==8*N+P}
    assert len(S)==P*N
    special=[]
    for t in range(P+1):
        counts = [0]*P
        for x,y in S: counts[ell(t,x,y)]+=1
        expect = prof[D.index(t)] if t in D else [N]*P
        assert counts == expect
        if len(set(counts))>1: special.append(t)
    assert set(special)==set(D)
    packed=sum(1<<(P*x+y) for x,y in S)
    print('variances',variances,'sum',sum(variances))
    print('homogeneous coefficients',coeff)
    print('W histogram',dict(sorted(Counter(W.values()).items())))
    print('points',len(S),'special',special,'ordinary',P+1-len(special))
    print('packed membership',packed)

if __name__=='__main__': main()
