#!/usr/bin/env python3
"""Exact finite certificate for the split-syndrome radius-one lift, n >= 59.
Uses the path orbit enumeration of radius_one_simplex_agent42.py.
No solver or probabilistic search is required for verification.
"""
from itertools import combinations
from random import Random
from radius_one_simplex_agent42 import C,A,B,NONPORTS,route_families

# Index into lexicographically sorted orbit family (a,b,q),
# where row = 12*q + 6*a_index + b_index and column = five-bit label.
I = (
    (52, 85, 31, 59, 59, 10, 15, 33, 25, 55, 57, 28, 61, 7, 83, 6, 53, 41, 30, 73, 78, 3, 15, 84, 46, 90, 8, 35, 92, 85, 2, 34),
    (93, 69, 36, 56, 25, 87, 11, 49, 91, 18, 40, 36, 78, 29, 43, 12, 27, 56, 27, 35, 60, 57, 83, 80, 6, 56, 53, 22, 21, 20, 87, 94),
    (60, 83, 90, 50, 53, 37, 17, 30, 10, 94, 47, 42, 72, 72, 89, 17, 62, 16, 28, 73, 49, 63, 48, 82, 33, 60, 78, 44, 95, 92, 3, 38),
    (88, 36, 52, 40, 23, 72, 85, 46, 58, 1, 25, 71, 69, 58, 30, 13, 74, 83, 40, 42, 68, 63, 16, 37, 9, 86, 2, 38, 57, 83, 18, 23),
    (24, 91, 2, 58, 93, 68, 66, 2, 19, 9, 67, 8, 13, 29, 55, 56, 64, 36, 65, 82, 27, 9, 74, 45, 52, 90, 76, 66, 56, 21, 5, 62),
    (89, 81, 29, 14, 26, 72, 15, 54, 4, 18, 43, 8, 87, 82, 44, 20, 28, 53, 47, 37, 67, 94, 78, 52, 52, 4, 5, 33, 44, 75, 22, 4),
    (8, 5, 15, 44, 60, 90, 33, 64, 43, 79, 80, 18, 49, 35, 12, 82, 44, 16, 45, 22, 88, 65, 80, 68, 13, 1, 30, 59, 28, 85, 76, 22),
    (56, 89, 78, 65, 28, 71, 2, 19, 88, 40, 74, 49, 60, 16, 86, 43, 10, 31, 27, 7, 32, 51, 24, 60, 62, 52, 67, 8, 65, 7, 43, 4),
    (38, 25, 34, 13, 57, 17, 31, 7, 37, 71, 86, 34, 74, 48, 27, 91, 4, 77, 61, 28, 79, 35, 47, 60, 11, 1, 35, 27, 60, 51, 69, 92),
    (53, 35, 16, 48, 54, 85, 41, 37, 30, 6, 81, 44, 40, 64, 91, 18, 54, 75, 31, 5, 38, 48, 18, 45, 50, 83, 36, 38, 70, 87, 7, 56),
    (22, 37, 43, 63, 52, 67, 83, 11, 9, 91, 73, 27, 47, 44, 33, 60, 79, 54, 23, 94, 82, 20, 45, 80, 22, 8, 63, 68, 38, 16, 66, 49),
    (63, 4, 2, 59, 34, 17, 3, 6, 60, 61, 72, 47, 22, 25, 91, 60, 77, 30, 33, 79, 31, 38, 12, 8, 60, 53, 72, 93, 80, 29, 62, 61),
    (23, 0, 33, 19, 0, 34, 2, 24, 38, 35, 35, 16, 30, 21, 18, 8, 7, 1, 31, 3, 29, 8, 5, 39, 27, 37, 12, 1, 17, 19, 11, 25),
    (0, 34, 24, 32, 12, 28, 20, 15, 21, 16, 35, 2, 7, 30, 10, 11, 26, 38, 39, 19, 15, 34, 31, 28, 17, 14, 3, 7, 19, 29, 8, 22),
    (8, 31, 25, 16, 2, 5, 6, 24, 39, 37, 23, 20, 34, 27, 32, 9, 0, 21, 17, 4, 34, 35, 22, 7, 29, 36, 39, 12, 18, 27, 7, 24),
    (24, 21, 35, 10, 34, 28, 23, 10, 22, 24, 33, 17, 6, 7, 3, 27, 12, 38, 9, 8, 34, 0, 30, 27, 16, 7, 2, 19, 17, 32, 15, 18),
    (8, 3, 19, 28, 0, 27, 15, 11, 39, 26, 4, 34, 21, 30, 13, 4, 28, 9, 10, 25, 23, 9, 37, 13, 17, 20, 5, 10, 6, 34, 7, 38),
    (1, 17, 38, 33, 10, 26, 24, 0, 38, 31, 34, 39, 4, 4, 22, 27, 25, 16, 39, 10, 3, 30, 37, 20, 35, 2, 18, 30, 10, 34, 8, 21),
    (18, 37, 17, 15, 31, 38, 10, 7, 11, 18, 0, 3, 33, 21, 13, 16, 27, 7, 3, 33, 9, 22, 16, 8, 25, 4, 34, 18, 12, 21, 23, 14),
    (5, 1, 14, 17, 13, 27, 1, 12, 38, 9, 33, 38, 36, 28, 11, 23, 34, 35, 8, 18, 38, 21, 33, 24, 0, 31, 12, 23, 22, 1, 16, 30),
    (18, 24, 24, 3, 27, 15, 39, 14, 12, 4, 13, 11, 32, 29, 17, 36, 22, 10, 16, 1, 12, 27, 21, 31, 28, 7, 31, 22, 33, 32, 27, 16),
    (23, 1, 16, 30, 37, 25, 1, 29, 7, 6, 26, 22, 32, 21, 12, 15, 36, 8, 8, 34, 27, 28, 10, 17, 18, 32, 19, 2, 31, 4, 38, 18),
    (14, 10, 33, 28, 27, 11, 26, 20, 23, 30, 6, 9, 36, 4, 34, 29, 22, 8, 31, 27, 2, 10, 34, 7, 5, 1, 19, 15, 30, 24, 37, 9),
    (30, 3, 7, 17, 27, 27, 17, 26, 31, 28, 26, 18, 33, 0, 11, 23, 38, 18, 8, 20, 17, 35, 32, 7, 16, 25, 4, 0, 19, 24, 34, 30),
)
R=32
L=16

def banks():
    F=route_families()
    return [[F[A[(s%12)//6],B[s%6],s//12][i] for i in row]
            for s,row in enumerate(I)]

def check_banks(P):
    assert tuple(C)==(0,85,102,51,120,45,30,75)
    assert A==(0,102) and B==(85,51,120,45,30,75)
    assert all((u^v).bit_count()==4 for u,v in combinations(C,2))
    assert len(P)==24 and all(len(row)==R for row in P)
    for s,row in enumerate(P):
        a,b,q=A[(s%12)//6],B[s%6],s//12
        for path in row:
            assert path[0]==a and path[-1]==b and len(set(path))==len(path)
            S=set(path)
            assert S<=set(range(128))
            assert all(((u^v).bit_count()==1)==(j==i+1)
                       for i,u in enumerate(path) for j,v in enumerate(path) if i<j)
            assert all(v in S or any(v^(1<<i) in S for i in range(7)) for v in range(128))
            assert (set(B)|{a}<=S) if q else (S&set(C)=={a,b})
    S=[[set(path) for path in row] for row in P]
    high=low=0
    for g in range(0,24,6):
        for b,b1 in combinations(range(6),2):
            if b%2==b1%2:
                assert NONPORTS<=set.union(*(S[g+b][j]&S[g+b1][j] for j in range(R)))
                high+=1
        for b in range(3):
            for H in range(0,R,L):
                for e in range(2):
                    assert NONPORTS<=set.union(*(S[g+b if j%2==e else g+b+3][j]
                                                 for j in range(H,H+L)))
                    low+=1
    assert (high,low)==(24,48)
    print('PASS: 768 indexed routes; 24 high-tail pair intersections; 48 low-prefix unions')
    return S

def typ(x,m):
    q=x.bit_count()%2
    a=(x>>1).bit_count()%2
    p=(x&-x).bit_length()-1
    b=(3*(p%2)+(x>>(p+2)).bit_count())%6 if 0<=p<m-1 else 2
    return 12*q+6*a+b

def label(x,m):
    p=(x&-x).bit_length()-1
    if not 0<=p<m-1:
        return 0
    h=p%L
    for i in range(p+2,m):
        if x>>i&1:
            h^=i%R
    return h

def fiber(x,m,P):
    s=typ(x,m)
    path=P[s][label(x,m)]
    if s>=12:
        return (path[0],)+tuple(v|128 for v in path)+(path[-1],)
    return path

def base_checks():
    for m in range(2,12):
        gray=[i^(i>>1) for i in range(1<<m)]
        M_A=set();M_B=set()
        for i,x in enumerate(gray):
            y=gray[(i+1)%len(gray)]
            assert (x^y).bit_count()==1
            (M_B if i%2 else M_A).add(tuple(sorted((x,y))))
        for x in range(1<<m):
            s=typ(x,m)
            for i in range(m):
                y=x^(1<<i);t=typ(y,m);edge=tuple(sorted((x,y)))
                assert ((s//6)%2==(t//6)%2)==(edge in M_A)
                assert (s%6==t%6)==(edge in M_B)
    print('PASS: direct matching-color comparisons against reflected Gray cycles through Q11')

def diagnostic(P):
    rng=Random(20261204)
    count=0
    for m in (51,52,59,80,127,128,256):
        X={0,1<<(m-1),(1<<m)-1}
        for p in range(m):
            X.update({1<<p,((1<<m)-1)^((1<<p)-1),
                      ((rng.getrandbits(m-p-1)<<(p+1))|(1<<p))})
        X.update(rng.getrandbits(m) for _ in range(100))
        for x in X:
            Q=set(fiber(x,m,P))
            covered=Q|{v^(1<<i) for v in Q for i in range(8)}
            for i in range(m):
                covered.update(fiber(x^(1<<i),m,P))
            assert covered==set(range(256)),(m,x)
            count+=1
    print('PASS: supplementary closed-star checks at',count,'large-dimensional base words')

if __name__=='__main__':
    P=banks()
    check_banks(P)
    base_checks()
    diagnostic(P)
