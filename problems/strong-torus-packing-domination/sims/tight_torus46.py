#!/usr/bin/env python3
"""Construct an ab-j packing-dominating set for high-p tight widths.
All geometry is exact integers. Standalone replay, no third-party packages.
"""
from itertools import product, accumulate
import random


def ceildiv(x, y):
    return (x + y - 1) // y


def split(x, cap):
    return [min(cap, x - i*cap) for i in range(ceildiv(x, cap))]


def construct(L, P, a, b, s, j=1):
    D = L - P
    R = P - (a-1)*D
    G = j*D + R
    assert L % 2 == 1 and 2 <= P < L and 2*P > L
    assert a >= 2 and 1 <= j < a and R > 0 and G <= s < L
    C, Q, H = map(lambda x: ceildiv(x,D), (R,j*P,s-G))
    assert b >= C+Q+H+2
    m, n = a*P, b*L-s
    K = a*b-j
    # b-1 full blocks + one short block. At first high slot j, then
    # move high mass to slot 0 by spending total R across C full blocks.
    start = b-C-2
    blocks = [[D]*j+[D+R]+[D]*(a-j-1) for _ in range(start)]
    t = 0
    for step in split(R,D):
        blocks.append([D+t]+[D]*(j-1)+[D+R-t-step]+[D]*(a-j-1))
        t += step
    assert t == R
    blocks.append([D+R]+[D]*(a-1))
    blocks.append([D+R]+[D]*(a-j-1))
    assert len(blocks) == b
    # Reduce H separate initial plateau peaks; reserve Q other peaks for
    # x phase shifts. A-window sums involving a plateau peak were all L.
    for i, step in enumerate(split(s-G,D)):
        blocks[i][j] -= step
    g = [z for row in blocks for z in row]
    u = [0]*K
    for i, step in enumerate(split(j*P,D), start=H):
        u[i*a+j] = step
    assert len(g)==K and sum(g)==n and min(g)>0
    assert sum(u)==j*P and max(u)<=D
    gg=list(accumulate(g+g,initial=0)); uu=list(accumulate(u+u,initial=0))
    for i in range(K):
        assert P<=gg[i+a]-gg[i]<=L
        if gg[i+a-1]-gg[i]<P:
            assert uu[i+a-1]==uu[i]
    # Explicit coordinates: clockwise x increments P+u, y increments g.
    S=[]; x=y=0
    for j in range(K):
        S.append((x%m,y%n))
        x+=P+u[j]; y+=g[j]
    assert (x,y)==(b*m,n)
    assert len(set(S))==K
    return S


def cd(x,y,m):
    z=(x-y)%m
    return min(z,m-z)


def literal(S, m,n,L,P):
    d=(L-1)//2
    cover=set()
    for j,(x,y) in enumerate(S):
        for xx,yy in S[:j]:
            assert max(cd(x,xx,m),cd(y,yy,n))>=P
        for i,k in product(range(-d,d+1),repeat=2):
            cover.add(((x+i)%m,(y+k)%n))
    assert len(cover)==m*n


def main():
    rng=random.Random(461210)
    count=literal_count=0
    for d in range(1,13):
        L=2*d+1
        for P in range(d+1,L):
            D=L-P
            for a in range(2,1+(P-1)//D+1):
                R=P-(a-1)*D
                for s in range(R+D,L):
                    for j in range(1,min(a-1,(s-R)//D)+1):
                        G=R+j*D
                        C,Q,H=(ceildiv(z,D) for z in (R,j*P,s-G))
                        b0=C+Q+H+2
                        for b in (b0,b0+1,b0+rng.randrange(2,7)):
                            S=construct(L,P,a,b,s,j); count+=1
                            m,n=a*P,b*L-s
                            if (d<=4 and rng.random()<0.12) or (m*n<=12000 and rng.random()<0.0005):
                                literal(S,m,n,L,P); literal_count+=1
    print('gap/phase constructions:', count, 'literal graph checks:', literal_count, 'PASS')

if __name__=='__main__':
    main()
