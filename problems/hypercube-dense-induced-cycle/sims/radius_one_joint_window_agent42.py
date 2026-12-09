#!/usr/bin/env python3
"""Exact joint-window certificate: dominating induced cycles for n>=49."""
from itertools import combinations
from radius_one_simplex_agent42 import C,A,B,NONPORTS,route_families,check_path

I = tuple(tuple(map(int,row.split())) for row in """78 55 95 89 36 1 83 52 18 13 57 28 21 22 50 40 69 12 62 72 47 11 53 4 46 90 72 71 81 22 8 41
95 78 92 51 29 87 59 47 41 0 82 76 77 92 9 12 59 74 21 93 60 74 2 15 92 68 73 88 76 91 31 28
24 45 84 6 48 20 63 79 93 75 71 42 15 48 25 16 43 67 75 71 49 58 73 16 79 84 23 44 95 9 3 74
89 80 44 22 23 73 82 47 27 54 90 38 3 93 60 13 74 29 23 33 68 19 2 1 52 0 84 76 57 21 3 63
52 1 89 10 36 33 11 46 14 74 67 55 13 42 55 32 64 36 12 81 29 28 72 2 82 59 69 66 56 43 5 19
90 35 79 84 56 72 59 59 37 17 58 37 12 43 18 13 21 53 24 10 69 58 92 29 95 8 17 64 55 32 32 8
61 64 40 13 60 78 33 90 11 9 43 21 80 35 62 30 48 93 63 44 88 83 14 44 13 2 28 59 70 81 77 88
57 91 14 94 36 6 75 86 72 87 30 49 76 63 85 11 94 48 38 39 74 38 24 60 68 16 57 12 23 92 43 58
52 25 83 72 57 45 78 33 20 39 95 3 42 49 84 20 81 91 61 28 38 39 60 93 11 1 82 8 12 46 69 89
3 22 53 82 54 55 49 16 74 5 29 47 85 42 91 11 73 26 29 0 37 85 21 24 31 18 38 75 93 52 7 56
0 37 9 65 58 25 36 11 49 32 74 29 90 44 34 1 76 56 67 68 25 20 83 80 35 4 15 64 6 42 66 49
34 29 15 16 74 62 63 6 17 9 26 45 87 41 91 73 37 30 0 39 90 20 71 18 67 10 31 4 9 95 24 61
36 0 37 19 7 34 0 14 39 6 35 23 11 21 35 8 10 1 0 9 29 8 2 33 37 31 3 18 17 7 28 25
1 18 24 32 12 28 20 15 0 17 35 2 7 30 10 8 26 38 39 19 15 34 31 28 17 14 3 7 22 29 8 22
8 31 28 16 3 5 2 24 39 37 24 20 34 27 19 9 28 21 28 8 34 30 22 1 28 36 39 33 14 22 6 24
24 21 17 39 19 11 23 10 13 24 33 36 6 16 20 27 12 38 9 8 34 0 30 26 16 0 2 4 23 32 14 18
8 3 9 28 35 27 0 11 38 24 34 34 21 18 13 4 5 31 10 25 23 14 15 24 17 20 27 10 6 2 7 38
1 17 38 35 10 26 24 14 13 20 34 39 19 18 22 27 25 20 39 10 3 23 37 17 10 2 18 25 36 34 8 21
18 37 12 25 31 4 20 7 16 1 0 23 33 19 13 16 27 5 15 33 9 13 6 8 13 4 35 32 10 21 23 8
3 0 14 26 13 27 0 12 38 6 33 33 36 28 11 23 34 8 4 15 21 20 8 24 17 26 12 23 22 1 3 30
18 24 24 0 27 15 39 14 8 33 13 11 39 29 17 18 22 0 25 31 12 15 36 31 17 5 35 22 30 32 13 16
23 10 29 21 5 25 18 16 13 6 14 22 32 30 12 20 36 8 8 26 26 21 20 17 37 32 19 2 31 0 35 18
16 10 33 28 27 11 8 20 23 31 6 39 36 15 28 9 22 8 31 27 2 33 33 7 5 1 11 38 12 24 37 37
30 7 7 17 27 33 17 34 10 24 26 6 33 35 11 23 38 17 9 20 28 34 18 7 16 24 0 25 19 5 15 30""".splitlines())

def check():
    F=route_families()
    U=set(NONPORTS)
    assert tuple(C)==(0,85,102,51,120,45,30,75)
    assert A==(0,102) and B==(85,51,120,45,30,75)
    assert all((u^v).bit_count()==4 for u,v in combinations(C,2))
    assert len(I)==24 and all(len(row)==32 for row in I)
    S=[]
    for r,row in enumerate(I):
        q,a,b=r//12,(r%12)//6,r%6
        paths=F[A[a],B[b],q]
        rowsets=[]
        for i in row:
            assert 0<=i<len(paths)
            p=paths[i]
            check_path(p,A[a],B[b],q)
            rowsets.append(set(p)&U)
        S.append(rowsets)
    def P(q,a,b,j):
        return S[12*q+6*a+b%6][j]
    high=low=0
    for q in range(2):
        for a in range(2):
            for b,d in combinations(range(6),2):
                if b%2==d%2:
                    assert set.union(*(P(q,a,b,j)&P(q,a,d,j) for j in range(32)))==U
                    high+=1
            for b in range(3):
                for H in (0,16):
                    for e in range(2):
                        assert set.union(*(P(q,a,b if j%2==e else b+3,j)
                                           for j in range(H,H+16)))==U
                        low+=1
    assert (high,low)==(24,48)
    cases=0
    for m in range(41,51):
        count=0
        for p in range(m-33,18):
            assert 2<=p<m-1 and m-p-2<32 and p-2<16
            for w in range(6):
                for e in range(2):
                    q=a=(1+e+w)%2
                    b=(3*(p%2)+w)%6
                    for k in range(32):
                        h=(p%16)^k
                        K=k^(p%32)^((p+1)%32 if e else 0)
                        # Self, flip 0, flip p+1, flip p-1.
                        cover=set(P(q,a,b,h))
                        cover|=P(1-q,a,1+e+w,K)
                        cover|=P(1-q,1-a,b,h)
                        cover|=P(1-q,1-a,3*((p-1)%2)+e+w,
                                 ((p-1)%16)^k^((p+1)%32 if e else 0))
                        for i in range(1,p-1):
                            cover|=P(1-q,1-a,1+e+w+3*(i%2),K^(i%16))
                        for i in range(p+2,m):
                            j=h^(i%32)
                            cover|=P(1-q,1-a,b-1,j)&P(1-q,1-a,b+1,j)
                        assert cover==U,(m,p,w,e,k,U-cover)
                        count+=1
        assert count==384*(51-m)
        print(m,count,"joint states PASS")
        cases+=count
    assert cases==21120
    print("PASS: 768 paths, 72 window identities, 21120 joint states")

if __name__=='__main__':
    check()
