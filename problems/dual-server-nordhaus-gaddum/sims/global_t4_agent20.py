#!/usr/bin/env python3
"""Standalone exact scalar checks for n=25,26 triple-/four-common closure."""
from fractions import Fraction as Q
from math import comb,ceil
def C(n,k):return comb(n,k) if 0<=k<=n else 0
def H(N,k,h):return Q(C(N-h,k),C(N,k))
def F(N,k,h):return H(N,k//2,h)+H(N,(k+1)//2,h)-H(N,k,h)
def glob(n,d,k):return k+(n-k)*F(n-1,k,d)
def neigh(n,d,l,k):
    z=k+(n-1-d)*F(d,k,l)
    if k<d:z+=(d-k)*F(d-1,k,l)
    return z
def greedy(M,x,c,K):
    path=[x]
    for i in range(K):
        x-=ceil(Q(x*min(M,c),M));M-=1;path.append(x)
    assert x==0,path
    return path
def pairunion(x,D):return 2*Q(C(D,2),C(x,2))-Q(C(D,4),C(x,4))
def check():
    for d,k in {5:4,6:6,7:6,8:6,9:8,10:8}.items():
        z=neigh(26,d,4,k);assert z<11;print('l>=4 T',d,k,z)
    assert glob(26,11,8)==Q(117976,10925)<11
    for d in range(4,9):
        z=neigh(26,d,3,d);assert z<11;print('l=3 T',d,d,z)
    assert greedy(22,16,7,6)==[16,10,6,3,1,0,0]
    assert greedy(23,18,6,7)==[18,13,9,6,4,2,1,0]
    path=[14,10,7,5,3,2,1,0];exceptions=[]
    for i,(cap,target) in enumerate(zip(path,path[1:])):
        M=23-i
        for x in range(target+1,cap+1):
            D=x-target-1
            if D<1 or M*D<4*x:continue
            assert x>=4,(M,x,D)
            z=(M-x)*pairunion(x,D)
            if x>4:z+=(x-4)*pairunion(x-1,D-1)
            assert z<1,(M,x,D,z)
            exceptions.append((M,x,D,z))
    print('complement exceptions',exceptions)
    assert exceptions==[(23,14,3,Q(232,273)),(22,10,2,Q(8,15)),(20,5,1,Q(0))]
    for d in (3,4,5):
        z=neigh(25,d,2,d);assert z<13;print('n25 l>=2 T',d,z)
    assert glob(25,9,10)==Q(718925,59432)<13
    for d,budget,cap,c in ((6,6,7,4),(7,5,7,4),(8,4,6,5)):
        p=Q(C(d//2,2)+C((d+1)//2,2),C(d,2))
        assert (24-d)*p<cap+1
        for x in range(cap+1):
            W=24-d;K=budget
            while x>K:
                assert x*c>W,(d,x,c,W)
                x-=2;W-=1;K-=1
            assert x<=K
    print('PASS exact global triple-/four-common closure at actual order25,26')
if __name__=='__main__':check()
