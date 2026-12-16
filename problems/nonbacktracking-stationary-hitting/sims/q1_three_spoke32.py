#!/usr/bin/env python3
"""Exact scalar checks for the three-spoke articulation obstruction."""
from fractions import Fraction as Q
from itertools import combinations


def green(degrees, d, eps):
    n = len(degrees)
    assert n == 3
    R = [1-Q(1,d)-Q(1,b) for b in degrees]
    G = [[Q(0) for _ in range(n)] for _ in range(n)]
    for i in range(n):
        G[i][i] = R[i]*(1-R[i]-eps)
    for i,j in combinations(range(n),2):
        k = 3-i-j
        G[i][j] = G[j][i] = (R[i]*R[j]+eps*(R[i]+R[j]-R[i]*R[j]/R[k]))/2
    return G,R


def inverse(G):
    n=len(G)
    a=[list(row)+[Q(i==j) for j in range(n)] for i,row in enumerate(G)]
    for j in range(n):
        k=next(i for i in range(j,n) if a[i][j])
        a[j],a[k]=a[k],a[j]
        f=a[j][j]
        a[j]=[x/f for x in a[j]]
        for i in range(n):
            if i!=j:
                f=a[i][j]
                a[i]=[x-f*y for x,y in zip(a[i],a[j])]
    return [row[n:] for row in a]


def gap(bs, d, i, j, ell, eps):
    G,_=green(bs,d,eps)
    Rij=1-Q(1,bs[i])-Q(1,bs[j])
    return G[i][i]+G[j][j]-2*G[i][j]-Rij*(1-Rij-ell*eps)


def check():
    rows=[((3,3,4),0,1,1,Q(7,252),Q(-312,252)),
          ((3,3,4),0,1,2,Q(7,252),Q(-228,252)),
          ((3,3,4),0,2,1,Q(-1,24),Q(-28,24)),
          ((3,4,4),0,1,1,Q(-1,24),Q(-30,24)),
          ((3,4,4),1,2,1,Q(-15,144),Q(-166,144)),
          ((3,4,4),1,2,2,Q(-15,144),Q(-94,144))]
    for bs,i,j,ell,a,b in rows:
        assert gap(bs,6,i,j,ell,Q(0)) == a
        assert gap(bs,6,i,j,ell,Q(1))-a == b
        assert (a<=0 and b<0) or (a>0 and b<0 and (-b/a).denominator!=1)
    for bs,cap in [((3,3,4),Q(9,2)),((3,4,4),Q(24,5))]:
        G,R=green(bs,6,Q(0))
        inv=inverse(G)
        assert inv[0][0]-1/R[0]==cap>4
        for i,j in combinations(range(3),2):
            assert 1/R[i]+1/R[j]>1/R[3-i-j]
    for d in range(6,9):
        possible=[b for b in range(3,d) if 2*d*(b-2)<9*(b-1)]
        assert possible==([3,4] if d==6 else [3])
        assert 2*d*d>=3*(5*d-6)
    print('PASS: six affine gaps, two inverse caps, positive Laplacian weights, boundary degree reductions')


if __name__=='__main__':
    check()
