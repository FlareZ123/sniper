#!/usr/bin/env python3
"""Exact coefficient checks for consecutive 123 and 132 occurrences.
Only standard library. The asymptotic ratio diagnostic is not a proof.
"""
from itertools import permutations
from math import comb, factorial, exp, log, pi, sqrt, erf
from collections import Counter


def mul(p,q,R):
    z=[0]*(R+1)
    for i,x in enumerate(p):
        if x:
            for j,y in enumerate(q[:R+1-i]):
                z[i+j]+=x*y
    return z


def cluster_counts(n,R,pattern):
    zero=lambda:[0]*(R+1)
    W=[zero() for _ in range(n+1)]
    W[0][0]=1
    if n: W[1][0]=-1
    for k in range(2,n+1):
        if pattern=='123':
            W[k]=mul([-1,1],[x+y for x,y in zip(W[k-1],W[k-2])],R)
        elif k%2:
            j=(k-1)//2
            c=factorial(2*j)//(2**j*factorial(j))
            W[k]=[-c*comb(j,i)*(-1)**(j-i) if i<=j else 0 for i in range(R+1)]
    G=[zero() for _ in range(n+1)]
    G[0][0]=1
    for k in range(1,n+1):
        for i in range(1,k+1):
            p=mul(W[i],G[k-i],R)
            b=comb(k,i)
            for j in range(R+1): G[k][j]-=b*p[j]
    return G


def brute(n,pattern):
    counts=Counter()
    for p in permutations(range(n)):
        if pattern=='123':
            r=sum(x<y<z for x,y,z in zip(p,p[1:],p[2:]))
        else:
            r=sum(x<z<y for x,y,z in zip(p,p[1:],p[2:]))
        counts[r]+=1
    return counts


def constants(pattern):
    if pattern=='123':
        R=2*pi/(3*sqrt(3)); b=exp(R/2)/R; a=(2-R)/(3*R)
    else:
        lo,hi=0.,3.
        for _ in range(80):
            R=(lo+hi)/2
            if sqrt(pi/2)*erf(R/sqrt(2))<1:lo=R
            else:hi=R
        b=exp(R*R/2)/R; a=(b-1)/2
    return R,b,a


def main():
    tests=0
    for p in ('123','132'):
        G=cluster_counts(8,8,p)
        for n in range(9):
            B=brute(n,p)
            assert all(G[n][i]==B[i] for i in range(9)),(p,n,G[n],B)
            assert sum(G[n])==factorial(n)
            tests+=9
        G=cluster_counts(200,4,p)
        R,b,a=constants(p)
        print(p,'R,b,a',R,b,a)
        for n in (20,50,100,200):
            ratios=[exp(log(G[n][r])-log(factorial(n))+n*log(R)-log(b)-r*log(a*n)+log(factorial(r))) for r in range(5)]
            print('n',n,'ratios',*[round(x,8) for x in ratios])
    print(tests,'exact coefficient comparisons PASS')

if __name__=='__main__':main()
