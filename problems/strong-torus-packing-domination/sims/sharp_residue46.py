#!/usr/bin/env python3
"""Sharp-residue construction for any j at tight m=aP, s=R+jD."""
from tight_torus46 import ceildiv, split, literal
from itertools import accumulate
import random


def construct(L,P,a,b,j):
    D=L-P
    R=P-(a-1)*D
    assert 1<=j<a
    C,Q=ceildiv(R,D),ceildiv(j*P,D)
    assert L%2==1 and 2<=a and D>0 and R>0 and b>=C+Q
    T=b-C-2
    assert T>=0
    blocks=[[D]*j+[D+R]+[D]*(a-j-1) for _ in range(T)]
    t=0
    for step in split(R,D):
        blocks.append([D+t]+[D]*(j-1)+[D+R-t-step]+[D]*(a-j-1));t+=step
    assert t==R
    blocks.append([D+R]+[D]*(a-1))
    blocks.append([D+R]+[D]*(a-j-1))
    assert len(blocks)==b
    g=[x for row in blocks for x in row]
    K=a*b-j;m=a*P;n=b*L-R-j*D
    assert len(g)==K and sum(g)==n and min(g)>=D
    # Every full peak is flexible, including both ends of the ramp.
    peaks=[i for i,x in enumerate(g) if x==D+R]
    assert len(peaks)==b-C
    u=[0]*K
    for i,step in zip(peaks,split(j*P,D),strict=False):u[i]=step
    assert sum(u)==j*P
    gg=list(accumulate(g+g,initial=0));uu=list(accumulate(u+u,initial=0))
    for i in range(K):
        assert P<=gg[i+a]-gg[i]<=L
        if gg[i+a-1]-gg[i]<P:assert uu[i+a-1]==uu[i]
    S=[];x=y=0
    for i in range(K):
        S.append((x%m,y%n));x+=P+u[i];y+=g[i]
    assert x==b*m and y==n and len(set(S))==K
    return S


def main():
    rng=random.Random(461224)
    count=literal_count=0
    for d in range(1,13):
        L=2*d+1
        for P in range(d+1,L):
            D=L-P
            for a in range(2,2+(P-1)//D):
                R=P-(a-1)*D
                if R<=0:continue
                for j in range(1,a):
                    b0=ceildiv(R,D)+ceildiv(j*P,D)
                    for b in (b0,b0+1,b0+rng.randrange(2,7)):
                        S=construct(L,P,a,b,j);count+=1
                        if d<=5 and rng.random()<0.1:
                            literal(S,a*P,b*L-R-j*D,L,P);literal_count+=1
    print('sharp-threshold constructions:',count,'literal checks:',literal_count,'PASS')

if __name__=='__main__':main()
