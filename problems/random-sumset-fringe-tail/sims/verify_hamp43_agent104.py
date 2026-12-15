#!/usr/bin/env python3
"""Exact certificate for HAMP (arXiv:2001.08931v1), Conjecture 4.3.
Run: g++ -O3 -std=c++20 -fopenmp hamp43_agent104.cpp -o counter
     OMP_NUM_THREADS=4 python3 verify_hamp43_agent104.py ./counter
All comparisons use integers/Fraction; decimals are only for reporting.
"""
from fractions import Fraction as F
from itertools import product
import subprocess, sys


def count(counter, mode, n, k):
    out = subprocess.check_output([counter, mode, str(n), str(k)], text=True)
    a = tuple(map(int, out.split()))
    assert len(a) == k+1 and all(x >= 0 for x in a)
    return a


def brute_diff(n):
    a = [0]*(n-1)
    for x in range(1 << (n-2)):
        s = 1 | (x << 1) | (1 << (n-1))
        k = sum(not (s & (s >> d)) for d in range(1,n))
        a[k] += 1
    return tuple(a)


def brute_cross(m):
    a = [0]*m
    for x,y in product(range(1 << (m-1)), repeat=2):
        A, B = 1 | (x << 1), 1 | (y << 1)
        z = 0
        for i in range(m):
            if A >> i & 1:
                z |= B << i
        a[m-(z & ((1<<m)-1)).bit_count()] += 1
    return tuple(a)


def anchored_absence_count(n,d,A=None,B=None,l=0):
    """Independent sets in the distance-d graph, anchors selected.
    If A,B provided, fix the first l+1 and last l+1 bits to A,B
    (right bits in reversed order). Unspecified vertices remain free.
    """
    if A is None:
        A=B=1; l=0
    assert n >= 2*(l+1)
    result=1
    for r in range(d):
        x,y=1,0
        for i in range(r,n,d):
            bit = ((A>>i)&1) if i<=l else ((B>>(n-1-i))&1) if i>=n-1-l else None
            x,y = (0 if bit==1 else x+y), (0 if bit==0 else x)
        result *= x+y
    return result


def first_fringe_missing(A,B,l):
    return sum(not any((A>>i&1) and (B>>(s-i)&1) for i in range(s+1))
               for s in range(1,l+1))


def errors(n,l=3,m=23):
    """Returns exact p_n and B_{n,0},B_{n,1},B_{n,2} union bounds."""
    t=0; a=[0]*(l+1)
    for d in range(1,n-m):
        v=anchored_absence_count(n,d)
        t+=v
        check=0
        for x,y in product(range(1<<l),repeat=2):
            A,B=1|(x<<1),1|(y<<1)
            z=anchored_absence_count(n,d,A,B,l)
            check+=z
            a[first_fringe_missing(A,B,l)]+=z
        assert check==v  # independently verifies complete fringe partition
    den=1<<(n-2)
    return F(t,den), tuple(F(sum(a[:r+1]),den) for r in range(3))


def hist_unanchored(n,A):
    # Positive missing differences; empty subset excluded, singleton included.
    H=[0]*n
    H[n-1]=n
    for s in range(n-1):
        L=n-s
        assert len(A[L])==L-1
        for j,c in enumerate(A[L]):
            H[s+j]+=(s+1)*c
    assert sum(H)+1==(1<<n)
    return H


def check_finite(A):
    for n in range(2,37):
        assert len(A[n])==n-1 and sum(A[n])==1<<(n-2)
    for n in range(15,37):
        H=hist_unanchored(n,A)
        assert H[2]>max(1,max(H[:2]+H[3:]))
    H=hist_unanchored(14,A)
    assert H[2]==H[1]  # the proposed threshold really is sharp
    for n in range(30,46):
        d=1<<(n-2)
        q0,q1,q2=(F(x,d) for x in A[n][:3])
        assert q0<=F(49,100) and q1<=F(26,100) and q2<=F(145,1000)
        assert 1-q0-q1-q2<=F(135,1000)
    for n in range(37,48):
        h2=A[n][2]+2*A[n-1][1]+3*A[n-2][0]
        h1=A[n][1]+2*A[n-1][0]
        assert h2>h1 and F(h2,1<<n)>F(18,100)
        print('finite',n,'gap',h2-h1,'H2',h2,flush=True)


def check_infinite(g):
    assert g == (8592305829704,4442759682300,2367846591103)
    g0,g1,g2=(F(x,1<<44) for x in g)
    base=g2/4-g0/16
    p2=g2/4+g1/4+3*g0/16
    assert base==F(219770133677,70368744177664)
    E={n:errors(n) for n in range(46,82)}
    assert all(p<F(7,1000) for p,_ in E.values())
    # d<=n/2 bound from disjoint pairs/triplets in paths;
    # d>n/2 bound from independent cross-fringe pairs.
    tail=F(3,4)**22+40*F(3,4)**40
    assert tail<F(11,5000) and tail<F(7,1000)
    assert base>F(11,16)*tail
    margins=[]
    for n in range(48,82):
        err=(E[n][1][2]+E[n-1][1][1])/4+3*E[n-2][1][0]/16
        assert base>err
        margins.append((base-err,n))
    print('min finite conditional margin:',min(margins),float(min(margins)[0]),flush=True)
    # Uniform anchored histogram envelope for n>=46.
    eps=F(7,1000)
    assert g0<=F(49,100)
    assert g1+eps<=F(26,100)
    assert g2+eps<=F(145,1000)
    assert 1-g0-g1-g2+eps<=F(135,1000)
    assert p2-F(11,16)*eps>F(18,100)
    # All competitors except one missing positive distance, n>=37.
    w=lambda s: F(s+1,1<<(s+2))
    assert F(49,100)*w(0)<F(18,100)
    assert F(135,1000)*w(0)+F(145,1000)*w(1)+F(26,100)*w(2)+F(49,100)*w(3)==F(18,100)
    for k in range(4,8):
        b=F(145,1000)*sum(w(s) for s in range(k-1))+F(26,100)*w(k-1)+F(49,100)*w(k)
        assert b<F(18,100)
    b=F(145,1000)*sum(w(s) for s in range(7))+(1-sum(w(s) for s in range(7)))
    assert b<F(18,100)
    print('all n>=48 gap and all n>=37 non-neighbor inequalities certified',flush=True)
    return E


def main():
    counter=sys.argv[1] if len(sys.argv)>1 else './counter'
    A={}
    for n in range(2,48):
        K=n-2 if n<=36 else 2
        A[n]=count(counter,'diff',n,K)
        if n<=16: assert A[n]==brute_diff(n)
        print('A',n,*A[n],flush=True)
    for m in range(1,10):
        assert count(counter,'cross',m,m-1)==brute_cross(m)
    check_finite(A)
    g=count(counter,'cross',23,2)
    print('g23',*g,flush=True)
    check_infinite(g)
    print('PASS: HAMP 4.3 for every n>=15; tie at n=14.',flush=True)

if __name__=='__main__': main()
