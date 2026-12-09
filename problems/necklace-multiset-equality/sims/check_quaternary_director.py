#!/usr/bin/env python3
"""Finite diagnostics for the analytic q=4 necklace/multiset theorem."""
from math import comb, gcd
from functools import lru_cache


def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0


def O(m, l):
    return sum(C(m, j)*C(m, l-2*j) for j in range(1, l//2+1, 2))


def E(m, l):
    return sum(C(m, j)*C(m, l-2*j) for j in range(0, l//2+1, 2))


def W(m, l):
    return O(m,l)+E(m,l)


def delta(d, m, l):
    if d % 2: return 0
    return 2*O(m,l) if d % 4 else W(m,l)-(-1)**l*C(3*m,l)


def divisors(n):
    return [d for d in range(1,n+1) if n%d==0]


@lru_cache(None)
def mu(n):
    if n==1: return 1
    return -sum(mu(d) for d in divisors(n) if d<n)


def ram(d,r):
    return sum(a*mu(d//a) for a in divisors(gcd(d,r)))


def diff(n,k,r):
    return sum(ram(d,r)*delta(d,n//d,k//d) for d in divisors(gcd(n,k)))


def literal(n,k):
    # DP for digit vectors: no character sums or parity decomposition.
    a=[[0]*n for _ in range(k+1)]; a[0][0]=1
    for i in range(n):
        b=[[0]*n for _ in range(k+1)]
        for h in range(k+1):
            for r in range(n):
                for x in range(min(3,k-h)+1):
                    b[h+x][(r+i*x)%n]+=a[h][r]
        a=b
    # Direct primitive-word recurrence and orbit lengths, independent of Ramanujan sums.
    @lru_cache(None)
    def words(m,l):
        v=[1]+[0]*l
        for _ in range(m):
            v=[sum(v[max(0,h-3):h+1]) for h in range(l+1)]
        return v[l]
    @lru_cache(None)
    def primitive(m,l):
        return words(m,l)-sum(primitive(m//e,l//e) for e in divisors(gcd(m,l)) if e>1)
    out=[]
    for r in range(n):
        N=sum(primitive(n//e,k//e)//(n//e) for e in divisors(gcd(gcd(n,k),r)))
        out.append(N-a[k][r])
    return out


def main():
    diag=0
    for M in range(4,101):
        for L in range(4,M+1):
            h=sum(C(2*M,j)*C(M,L-j) for j in range(1,L,2))
            b=C(3*M,L)
            if L%2==0: assert 23*h>=7*b
            else: assert 37*h>=8*b
            assert O(2*M,2*L)>0 and 9*O(2*M,2*L)>20*b
            diag+=1
    odd=0
    for m in range(1,51):
        for l in range(1,m+1):
            for e in (3,5,7,9):
                assert 4*O(e*m,e*l)>=e**3*O(m,l)
                odd+=1
    profiles=0
    for n in range(1,121):
        for k in range(n+1):
            for r in divisors(gcd(n,k)):
                x=diff(n,k,r)
                assert x%n==0
                assert (x==0)==(k<4 or n%2==1 or k%2==1),(n,k,r,x)
                if k>4 and n%2==k%2==0: assert (x>0)==(r%2==0),(n,k,r,x)
                profiles+=1
    actual=0
    for n in range(1,25):
        for k in range(n+1):
            for r,x in enumerate(literal(n,k)):
                assert n*x==diff(n,k,r),(n,k,r,x)
                assert (x==0)==(k<4 or n%2==1 or k%2==1)
                actual+=1
    assert O(8,8)==1792 and C(12,4)==495
    assert O(10,10)==25902 and C(15,5)==3003
    assert [delta(d,12//d,12//d) for d in (2,4,6,12)]==[220,94,4,4]
    print(f'PASS half-scale bounds {diag}; odd block amplification {odd}; gcd profiles {profiles}; independent literal residues {actual}')


if __name__=='__main__': main()
