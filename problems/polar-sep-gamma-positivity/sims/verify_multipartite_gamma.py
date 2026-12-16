#!/usr/bin/env python3
"""Exact independent checks of the multipartite polar SEP gamma formula."""
from functools import lru_cache
from itertools import product
from math import comb
import argparse


def gamma_from_counts(counts):
    n = len(counts)
    d = n - 1
    h = [sum((-1)**j*comb(n,j)*counts[i-j]
             for j in range(i+1)) for i in range(n)]
    assert h == h[::-1]
    g = []
    for i in range(d//2+1):
        g.append(h[i]-sum(g[j]*comb(d-2*j,i-j) for j in range(i)))
    assert h == [sum(g[j]*comb(d-2*j,i-j)
                     for j in range(min(i,d-i)+1) if j<len(g))
                 for i in range(n)]
    return g


def F(a,r):
    assert r>=1
    return (r+1)**a-2*r**a+(r-1)**a


@lru_cache(None)
def D(a,b,t):
    return sum(F(a,r)*(2*t-r+1)**b for r in range(t+1,2*t+1))


def multipartite_count(parts,t):
    n=sum(parts)
    return (t+1)**n-t**n+sum(D(a,n-a,t) for a in parts)


def literal_count(parts,t):
    """Independent fixed-root graph-Lipschitz count (diameter <=2)."""
    color = [i for i,a in enumerate(parts) for _ in range(a)]
    n=len(color)
    edges=[(i,j) for i in range(n) for j in range(i) if color[i]!=color[j]]
    return sum(all(abs(x[i]-x[j])<=t for i,j in edges)
               for xs in product(range(-2*t,2*t+1),repeat=n-1)
               for x in [(0,)+xs])


def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a): c[i]+=x
    for i,x in enumerate(b): c[i]+=x
    return c


def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c


def scale(a,c): return [c*x for x in a]


def trim(a):
    while len(a)>1 and a[-1]==0: a.pop()
    return a


def arrays(maxn):
    A={1:[1]}; B={1:[1]}; W={1:[0]}
    for n in range(1,maxn):
        A[n+1]=trim(add([(k+1)*x for k,x in enumerate(A[n])],
                        [0]+[2*(n-1-2*k)*x for k,x in enumerate(A[n])]))
        B[n+1]=trim(add([(2*k+1)*x for k,x in enumerate(B[n])],
                        [0]+[4*(n-2*k)*x for k,x in enumerate(B[n])]))
        W[n+1]=trim(add(add([(2*k+1)*x for k,x in enumerate(W[n])],
                            [0]+[4*(n-2-2*k)*x for k,x in enumerate(W[n])]),
                        scale(A[n],2**(n-1))))
        assert min(A[n+1])>=0 and min(B[n+1])>=0 and min(W[n+1])>=0
        assert trim(add(B[n+1],mul([1,-4],W[n+1])))==scale(A[n+1],2**n)
    return A,B,W


def parts(n,k=1):
    if n==0: yield ()
    else:
        for a in range(k,n+1):
            for p in parts(n-a,a): yield (a,)+p


def main(maxn=60):
    A,B,W=arrays(maxn)
    dc={}; checks=0
    for n in range(2,maxn+1):
        for a in range(1,n):
            b=n-a
            expected=[0]
            for i in range(2,a+1):
                expected=add(expected,[0]+scale(mul(W[i],A[n-i]),2*comb(a,i)))
            exact=gamma_from_counts([D(a,b,t) for t in range(n)])
            assert trim(exact)==trim(expected), (a,b,exact,expected)
            dc[a,b]=trim(expected)
            checks+=1
    print(f'{checks} all-integer D gamma formula checks through n={maxn}: PASS')
    checks=0
    for n in range(2,min(maxn,20)+1):
        for p in parts(n):
            if len(p)<2:continue
            predicted=A[n][:]
            for a in p:predicted=add(predicted,dc[a,n-a])
            actual=gamma_from_counts([multipartite_count(p,t) for t in range(n)])
            assert trim(actual)==trim(predicted)
            checks+=1
    print(f'{checks} multipartite gamma checks (all partitions, n<=20): PASS')
    checks=0
    for n in range(2,7):
        for p in parts(n):
            if len(p)<2:continue
            for t in (0,1,2):
                assert literal_count(p,t)==multipartite_count(p,t), (p,t)
                checks+=1
    print(f'{checks} literal fixed-root counts (n<=6, t<=2): PASS')

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--maxn',type=int,default=60)
    main(parser.parse_args().maxn)
