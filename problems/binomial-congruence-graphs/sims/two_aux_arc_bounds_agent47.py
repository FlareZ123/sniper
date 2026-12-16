#!/usr/bin/env python3
"""Exact diagnostics for the improved two-auxiliary circular-arc construction."""
from fractions import Fraction
from math import gcd


def params(t, M, h):
    m = h*M
    n = m+1
    a, b = h*(m-t+1), h*(m+t)
    D = m*n-t*(m+n)
    return a,b,m,n,D


def contains(t,M,r,x):
    return (x-(t-1)*r)%M <= r


def disjoint(t,M,r,s):
    # Two nonempty circular arcs are disjoint iff neither start belongs to the other.
    return not (contains(t,M,r,(t-1)*s) or contains(t,M,s,(t-1)*r))


def membership(z,m,n):
    return z>=0 and z>=n*(z%m)


def greedy(k,t):
    labels=[0]
    for _ in range(k-1):
        r=labels[-1]
        labels.append(r+r//(t-1)+1)
    return labels,t*labels[-1]+1


def best(k):
    vals=[]
    for t in range(2,k+1):
        rs,M=greedy(k,t)
        a,b,m,n,D=params(t,M,2*t-2)
        vals.append((D+1,t,M,rs))
    return min(vals)


def check(t,M,h):
    a,b,m,n,D=params(t,M,h)
    assert D>0 and 0<a<b and gcd(m,n)==1 and D<a*M
    for r in range(M):
        for s in range(M):
            v=membership(D-a*r-b*s,m,n)
            assert v==disjoint(t,M,r,s),(t,M,h,r,s)
            assert v==membership(D-a*s-b*r,m,n)
            assert r!=s or not v
    return M*M


def main():
    pairs=cases=0
    for t in range(2,13):
        for M in range(2,36):
            for h in (2*t-2,2*t):
                pairs+=check(t,M,h);cases+=1
    for k in range(3,21):
        e,t,M,rs=best(k)
        assert len(set(rs))==k
        assert all(t*r<(t-1)*s for r,s in zip(rs,rs[1:]))
        assert t*rs[-1]<M
        pairs+=check(t,M,2*t-2);cases+=1
        print(k,e,t,M)
    H=sum((Fraction(1,i) for i in range(1,10)),Fraction())
    assert 324/H**6<Fraction(633,1000)
    for k in range(3,10001):
        L=max(9,(-(-(k+9)*H.denominator//H.numerator)))
        rs,M=greedy(k,L+1)
        assert rs[-1]<9*L
    print('PASS',cases,'parameter cases;',pairs,'ordered pairs; 9998 harmonic bounds')


if __name__=='__main__':main()
