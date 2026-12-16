#!/usr/bin/env python3
"""Exact coefficient identities of Gold subspace reciprocal norms over GF2.

Monomials are tuples of nonnegative exponents in c0,...,c_(r-1),Y.
Polynomials are sets of monomials (symmetric difference is addition).
Determinant by subset DP, since signs coincide in characteristic two.
"""
from collections import defaultdict

def mul(a,b):
    z=set()
    for u in a:
        for v in b:
            w=tuple(x+y for x,y in zip(u,v))
            if w in z:z.remove(w)
            else:z.add(w)
    return z

def coeffs(r,k):
    m=1<<r; d=(1<<k)+1; zero=(0,)*(r+1)
    # Multiplication by R(X)=1+sum c_i X^(m-2^i) modulo X^d=Y.
    M=[[set() for _ in range(d)] for _ in range(d)]
    for j in range(d):
        M[j][j].add(zero)
        for i in range(r):
            e=m-(1<<i)+j
            w=[0]*(r+1);w[i]=1;w[-1]=e//d
            M[e%d][j].add(tuple(w))
    dp={0:{zero}}
    for j in range(d):
        nxt={}
        for mask,a in dp.items():
            for i in range(d):
                if mask>>i&1 or not M[i][j]:continue
                new=mask|(1<<i)
                nxt.setdefault(new,set())
                nxt[new]^=mul(a,M[i][j])
        dp={mask:a for mask,a in nxt.items() if a}
    result=defaultdict(set)
    for t in dp[(1<<d)-1]:result[t[-1]].add(t[:-1])
    return result

def term(r,s):
    # e.g. '0:2,2:3' means c0^2 c2^3, '1' is the constant monomial.
    ans=[0]*r
    if s!='1':
        for pair in s.split(','):
            i,e=map(int,pair.split(':'));ans[i]=e
    return tuple(ans)

def check(r,k,expected):
    c=coeffs(r,k)
    for e,terms in expected.items():
        target={term(r,s) for s in terms.split(' ')}
        assert c[e]==target,(r,k,e,c[e],target)
        print('r=%d k=%d Y^%d:'%(r,k,e),terms)
    return len(expected)

def main():
    n=0
    n+=check(3,2,{2:'1:1,2:1',4:'2:5 1:2,2:2 0:2,1:1'})
    n+=check(3,3,{2:'0:2,2:1 1:3 1:1,2:3',4:'0:2,1:3,2:1 1:6 1:2,2:6 2:9'})
    n+=check(4,3,{3:'0:1,2:1',4:'1:2,3:1 2:3 2:1,3:3',5:'0:3 0:1,1:1,3:2'})
    n+=check(5,3,{6:'1:1,3:1',10:'0:2,2:1 1:3 1:1,2:1,4:2',13:'0:3,3:1 0:1,1:1,2:2 0:1,1:1,3:1,4:2',16:'0:2,1:1,2:1,3:1 1:2,2:1,3:1,4:2 2:2,3:3,4:1 3:6 3:2,4:6 4:9'})
    print('PASS',n,'exact norm coefficients')
if __name__=='__main__':main()
