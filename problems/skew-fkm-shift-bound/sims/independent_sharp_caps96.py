#!/usr/bin/env python3
"""Independent exact audit of the sharp (1,1,0,1,1) cap classification."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial, prod

A=(1,1,0,1,1); q=4; p=sum(A)
SMALL=[(937,6,1,1),(269,5,1,2),(8,5,0,3),(3501,3,4,1),(1,3,3,2),(238,2,2,4),(8,2,0,6),(4,1,6,1),(2,1,5,2),(121,1,3,4),(2,0,3,5),(4,0,1,7)]
BIV=""" 
366 000 0001
1 001 0001
1551 001 0002
1 001 0011
47 001 0012
24 001 0122
1 002 0011
1 002 0012
484 003 0000
59 004 0002
397 004 0012
9 004 0222
3 011 0000
1243 011 0012
2 014 0111
1 024 0001
1 033 0001
585 033 0011
1 033 0111
39 033 0222
32 044 0001
7 111 0000
4 111 0001
1 111 0002
17 111 0012
1 113 0022
77 113 0122
15 114 0111
24 123 0022
42 133 0000
7 134 0001
2 144 0002
2 222 0001
1 222 0012
1 224 0011
1 233 0001
1 233 0011
2 234 0001
1 234 1222
1 234 2222
1 333 0222
6 334 0000
13 344 0012
10 344 0112
10 444 0002
"""
BIV=[(int(m),x,y) for m,x,y in map(str.split,BIV.strip().splitlines())]

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def groups(cuts):
    return [A[i:j] for i,j in zip((0,)+cuts,cuts+(5,))]

def q_matrix():
    out=[[0]*5 for _ in range(5)]
    for nc in range(5):
        for cuts in combinations(range(1,5),nc):
            gs=groups(cuts)
            weight=factorial(9)//prod(factorial(len(g)+sum(g)) for g in gs)
            ux,vy=[1],[1]
            for g in gs:
                for z in range(1,sum(g)+1): ux=mul(ux,[z,1])
                for z in range(1,len(g)): vy=mul(vy,[z,-1])
            vy=[0]*nc+vy
            for i,x in enumerate(ux):
                for j,y in enumerate(vy): out[i][j]+=weight*x*y
    return out

def evalmat(M,x,y):
    return sum(M[i][j]*x**i*y**j for i in range(5) for j in range(5))

def evalword(t,w):
    return prod(t+int(s) for s in w)

def taylor(poly,a):
    return [sum(poly[l]*comb(l,m)*a**(l-m) for l in range(m,len(poly)))
            for m in range(len(poly))]

def main():
    M=q_matrix()
    expected=[[576,3408,7680,7896,3120],[1200,10892,30118,34312,14198],
      [840,12146,43075,55882,24137],[240,5548,26306,40472,18154],
      [24,886,5669,11006,5095]]
    assert M==expected,M

    # Unique triangular expansion in y^r (y+1)^(4-r).
    G=[[0]*5 for _ in range(5)]
    for k in range(5):
        for i in range(5):
            v=M[i][k]
            for r in range(k): v-=comb(4-r,k-r)*G[i][r]
            G[i][k]=v
    assert G==[[576,1104,912,456,72],[1200,6092,4642,1952,312],
      [840,8786,11677,2810,24],[240,4588,11102,3544,-1320],
      [24,790,3155,2230,-1104]]

    # Twelve-row diagonal certificate; nine evaluations determine degree <=8.
    assert len(SMALL)==12 and sum(m for m,*_ in SMALL)==5095
    assert all(m>0 and z+o+d==8 for m,z,o,d in SMALL)
    diag=[0]*9
    for i in range(5):
        for j in range(5): diag[i+j]+=M[i][j]
    assert diag==[576,4608,19412,50400,86079,97272,70278,29160,5095]
    for t in range(9):
        rhs=sum(m*t**z*(t+1)**o*(t+2)**d for m,z,o,d in SMALL)
        assert evalmat(M,t,t)==rhs
    assert sum(m*(-2)**z*(-1)**o*0**d for m,z,o,d in SMALL)==0

    # Forty-five-row separated certificate; all 25 grid points are checked.
    assert len(BIV)==45 and sum(m for m,_,_ in BIV)==5095
    assert all(m>0 and len(x)==3 and len(y)==4 and max(x)<='4' and max(y)<='2'
               for m,x,y in BIV)
    for x in range(5):
        for y in range(5):
            rhs=sum(m*(x+1)*evalword(x,a)*evalword(y,b)
                    for m,a,b in BIV)
            assert evalmat(M,x,y)==rhs,(x,y)

    # Real cap threshold: endpoint transform coefficient polynomials H_ij(c).
    H=[[[0]*(j+1) for j in range(5)] for i in range(5)]
    for i in range(5):
        for j in range(5):
            for k in range(i+1):
                for ell in range(j+1):
                    H[i][j][ell]+=M[k][ell]*4**k*(-1)**(i-k+j-ell)*comb(4-k,i-k)*comb(4-ell,j-ell)
    for i in range(5):
        for j in range(5):
            shifted=taylor(H[i][j],F(3,2))
            if (i,j)!=(4,4): assert min(shifted)>=0,((i,j),shifted)
            else: assert H[i][j]==[0,-25920,344088,-992088,474984]
    assert taylor(H[4][4],F(3,2))==[-F(416745,2),722034,2291976,1857816,474984]

    def cubic(x): return 733*x**3-1531*x**2+531*x-40
    lo,hi=F(16758329,10**7),F(16758330,10**7)
    assert cubic(F(3,2))<0<cubic(F(2,1))
    assert cubic(lo)<0<cubic(hi)

    print("PASS 16-cut matrix and unique y-basis expansion")
    print("G0..G4 coefficient columns:",G)
    print("PASS 12-row diagonal cap-2 certificate at 9 points")
    print("PASS 45-row separated (4,2) certificate at all 25 grid points")
    print("PASS all 25 endpoint coefficient sign polynomials")
    print("PASS unique cubic root bracket:",lo,hi,"signs",cubic(lo),cubic(hi))

if __name__=="__main__": main()

# Regression is intentionally exact and solver-free.
