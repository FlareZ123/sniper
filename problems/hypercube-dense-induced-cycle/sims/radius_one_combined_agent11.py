#!/usr/bin/env python3
"""Finite certificate for radius-one induced cycles in Q_n, n >= 51.
Dependencies: the exact path-orbit construction of radius_one_simplex_agent42.
No solver or probabilistic search needed for verification.
"""
from radius_one_simplex_agent42 import C, A, B, NONPORTS, route_families

M = 43
I = (
    (58, 93, 93, 74, 39, 90, 9, 29, 18, 60, 35, 57, 37, 1, 48, 65, 53, 42, 22, 75, 58, 1, 17, 27, 45, 90, 86, 30, 83, 33, 14, 18),
    (89, 53, 67, 30, 7, 71, 73, 49, 90, 18, 12, 26, 61, 71, 37, 58, 34, 85, 23, 35, 60, 54, 44, 4, 93, 38, 14, 78, 87, 81, 85, 56),
    (67, 88, 89, 49, 24, 37, 21, 62, 13, 94, 51, 26, 30, 93, 89, 20, 43, 20, 78, 69, 35, 71, 52, 39, 26, 68, 84, 46, 65, 67, 0, 72),
    (89, 70, 49, 24, 18, 71, 85, 47, 87, 14, 30, 78, 65, 30, 30, 5, 54, 14, 28, 52, 62, 33, 9, 45, 64, 8, 10, 32, 45, 85, 73, 24),
    (26, 90, 3, 58, 89, 10, 50, 52, 21, 74, 67, 86, 13, 21, 56, 27, 37, 28, 28, 87, 88, 55, 62, 45, 32, 68, 46, 87, 65, 0, 0, 62),
    (84, 4, 36, 31, 32, 71, 10, 56, 90, 18, 42, 8, 62, 14, 78, 95, 24, 75, 89, 53, 66, 87, 6, 15, 39, 38, 12, 33, 7, 84, 53, 63),
    (8, 5, 15, 44, 60, 90, 33, 64, 43, 79, 80, 18, 49, 35, 60, 82, 44, 16, 45, 22, 88, 65, 80, 68, 13, 1, 30, 59, 28, 85, 76, 22),
    (56, 89, 78, 44, 28, 71, 12, 19, 83, 40, 74, 49, 31, 16, 86, 43, 10, 31, 27, 7, 32, 51, 24, 60, 62, 52, 67, 8, 65, 7, 43, 90),
    (38, 25, 34, 13, 57, 17, 31, 7, 37, 71, 86, 34, 74, 48, 27, 91, 4, 77, 61, 28, 79, 35, 47, 60, 11, 1, 35, 27, 60, 51, 69, 92),
    (53, 35, 0, 48, 54, 81, 41, 37, 30, 0, 81, 44, 40, 64, 91, 18, 54, 75, 31, 5, 38, 45, 18, 45, 50, 83, 51, 38, 12, 87, 73, 56),
    (22, 37, 43, 63, 52, 67, 83, 11, 9, 91, 73, 27, 47, 44, 33, 60, 79, 54, 23, 94, 82, 20, 45, 80, 22, 8, 63, 68, 38, 16, 66, 49),
    (63, 4, 3, 17, 34, 17, 7, 55, 60, 61, 72, 47, 22, 82, 91, 60, 77, 30, 33, 79, 31, 38, 12, 8, 60, 53, 72, 93, 80, 29, 50, 61),
    (18, 0, 6, 19, 32, 12, 22, 24, 38, 35, 22, 23, 21, 21, 2, 13, 7, 29, 31, 9, 28, 8, 5, 18, 27, 31, 3, 12, 17, 5, 32, 11),
    (1, 34, 24, 32, 12, 28, 20, 33, 36, 16, 35, 2, 7, 30, 10, 35, 26, 38, 39, 17, 15, 34, 31, 28, 16, 36, 3, 32, 6, 29, 8, 25),
    (34, 26, 24, 0, 29, 10, 22, 5, 38, 37, 28, 14, 24, 27, 32, 11, 0, 21, 3, 4, 34, 30, 23, 7, 29, 36, 21, 12, 18, 31, 6, 10),
    (24, 21, 35, 10, 21, 28, 23, 10, 17, 24, 33, 17, 6, 7, 3, 4, 12, 38, 9, 8, 34, 0, 31, 4, 16, 7, 2, 36, 29, 32, 14, 18),
    (8, 3, 30, 28, 20, 39, 25, 18, 38, 26, 4, 34, 13, 30, 21, 4, 0, 9, 23, 25, 26, 22, 8, 13, 11, 28, 5, 10, 6, 15, 7, 26),
    (1, 17, 38, 33, 28, 26, 24, 0, 5, 25, 34, 39, 4, 3, 22, 27, 25, 16, 39, 10, 3, 30, 37, 14, 17, 2, 18, 30, 10, 34, 8, 18),
    (18, 16, 28, 25, 31, 23, 6, 0, 20, 33, 0, 13, 17, 2, 14, 11, 26, 7, 0, 33, 9, 22, 37, 3, 19, 13, 29, 12, 32, 35, 23, 27),
    (5, 0, 29, 2, 13, 34, 38, 35, 19, 25, 33, 19, 37, 26, 11, 17, 34, 38, 5, 33, 18, 3, 21, 25, 1, 19, 12, 0, 22, 9, 7, 31),
    (18, 21, 24, 26, 34, 20, 24, 13, 30, 0, 13, 23, 15, 6, 17, 37, 22, 32, 30, 39, 11, 27, 24, 7, 29, 1, 17, 3, 25, 14, 33, 16),
    (23, 0, 16, 37, 5, 25, 19, 17, 21, 27, 39, 23, 33, 6, 10, 15, 36, 16, 8, 8, 16, 17, 20, 18, 21, 32, 19, 34, 27, 15, 35, 35),
    (9, 39, 33, 29, 27, 22, 7, 1, 23, 20, 6, 24, 11, 0, 14, 32, 23, 17, 8, 34, 2, 10, 24, 31, 15, 5, 38, 37, 31, 25, 26, 8),
    (30, 3, 26, 8, 27, 23, 10, 12, 15, 11, 39, 18, 33, 4, 11, 6, 38, 22, 9, 1, 21, 7, 28, 16, 34, 24, 24, 17, 23, 2, 14, 32),
)

def close(t):
    return (1 << t) | sum(1 << (t ^ (1 << i)) for i in range(7))

U = sum(1 << t for t in NONPORTS)

def masks():
    F = route_families()
    assert tuple(C) == (0,85,102,51,120,45,30,75)
    assert A == (0,102) and B == (85,51,120,45,30,75)
    assert len(I) == 24 and all(len(row) == 32 for row in I)
    P = []
    for t, row in enumerate(I):
        q,a,b = t//12, (t//6)%2, t%6
        R = []
        for j in row:
            path = F[A[a], B[b], q][j]
            assert path[0] == A[a] and path[-1] == B[b]
            assert len(set(path)) == len(path)
            assert all(0 <= v < 128 for v in path)
            assert all(((v^w).bit_count()==1) == (k==i+1)
                       for i,v in enumerate(path) for k,w in enumerate(path) if i<k)
            S = set(path)
            assert all(v in S or any(v^(1<<i) in S for i in range(7)) for v in range(128))
            assert (set(B)|{A[a]} <= S) if q else (S&set(C) == {A[a],B[b]})
            R.append(sum(1<<v for v in S))
        P.append(R)
    return P

def verify(P):
    def path(q,a,b,h):
        return P[12*q+6*a+b%6][h]
    def describe(x,m):
        q = x.bit_count()%2
        a = (x>>1).bit_count()%2
        p = (x&-x).bit_length()-1
        if p<0 or p>=m-1:
            return q,a,2,0
        b = (3*(p%2)+(x>>(p+2)).bit_count())%6
        h = p%16
        for i in range(p+2,m):
            if x>>i&1:
                h ^= i%32
        return q,a,b,h
    def extras(q,a,b):
        return close(A[a])|close(B[b]) if q else 0
    regular = 0
    # p=0,...,M-2: inspect only the guaranteed high prefix at dimension M.
    # p>=M-1: reduce p modulo 32 to [M-1,M+30], ignoring all high flips.
    for p in range(M+31):
        for s in (0,1):
            for k in range(6):
                for H in range(32):
                    q = (1+s+k)%2
                    a = q^(p==0)
                    b = (3*(p%2)+k)%6
                    h = (p%16)^H
                    covered = path(q,a,b,h)|path(1-q,1-a,b,h)|extras(q,a,b)
                    K = H^(p%32)^(s*((p+1)%32))
                    for i in range(p):
                        b1 = 3*(i%2)+1+s+k-(i==p-1)
                        h1 = (i%16)^K^((p%32) if i==p-1 else 0)
                        covered |= path(1-q,a^(i!=0),b1,h1)
                    for i in range(p+2,M):
                        j = h^(i%32)
                        covered |= path(1-q,1-a,b+1,j)&path(1-q,1-a,b-1,j)
                    assert U&~covered==0, (p,s,k,H)
                    regular += 1
    exceptional = 0
    for m in range(M,M+32):
        for x in (0,1<<(m-1)):
            q,a,b,h = describe(x,m)
            covered = path(q,a,b,h)|extras(q,a,b)
            for i in range(m):
                covered |= path(*describe(x^(1<<i),m))
            assert U&~covered==0, (m,x)
            exceptional += 1
    print(f"PASS: 768 paths, {regular} regular abstract states, {exceptional} exceptional states")

if __name__ == '__main__':
    verify(masks())
