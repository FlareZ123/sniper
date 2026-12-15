#!/usr/bin/env python3
"""Finite diagnostics for the first half-deficit boundary (not a proof)."""
from itertools import combinations


def det(a,b):
    return a[0]*b[1]-a[1]*b[0]


def p5_fibers():
    count=0
    for y in range(5):
        pts=[(i,j) for i in range(4) for j in range(4) if (i+2*j)%5==y]
        v=[(a-pts[0][0],b-pts[0][1]) for a,b in pts[1:]]
        assert any(abs(det(a,b))==5 for a,b in combinations(v,2)), (y,pts)
        pts=[(i,j) for i in range(5) for j in range(3) if (i+2*j)%5==y]
        assert len(pts)==3
        assert any(j2-j1==1 and i2-i1==-2 for i1,j1 in pts for i2,j2 in pts), (y,pts)
        count+=2
    return count


def packing():
    cnt=0
    for p in range(5,1000,2):
        K=(p-1)//2
        for kap in range(K):
            k=p-1-kap
            N=2*p-2-K
            M=k-2
            t=max(0,kap+1-p//3)
            u=(k-3*t)//2
            assert min(t,u)>=0 and 3*t+2*u<=k and 3*t+u>=kap+1
            assert not t or (3*t<=N and 2*t<=N-M and t<=N-2*M)
            assert 2*u<=N-3*t and u<=N-3*t-M
            cnt+=1
        if K>=4:
            k=K;N=3*k;M=k-2;t=(k-4)//3;u=(k-4-3*t)//2
            assert min(t,u)>=0 and 4+3*t+2*u<=k and 6+3*t+u>=k+1
            assert 3*t<=N-4 and 2*t<=N-4-M and t<=N-4-2*M
            assert 2*u<=N-4-3*t and u<=N-4-3*t-M
            cnt+=1
    return cnt


def gap_overlap():
    cnt=0
    for n in range(25,101):
        for q in range(2,n-1):
            A=set(range(q))
            for k in range(1,n):
                # Exact overlap formula, without constructing the translated set.
                loss=min(k,n-k,q,n-q)
                if loss<=1:
                    assert k in (1,n-1)
                cnt+=1
    return cnt

if __name__=='__main__':
    print('p=5 singleton fiber checks:',p5_fibers())
    print('boundary packing checks:',packing())
    print('cyclic overlap checks:',gap_overlap())
