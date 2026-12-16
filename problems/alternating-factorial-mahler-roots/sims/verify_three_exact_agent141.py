#!/usr/bin/env python3
"""Finite normalized-path evaluation of the oscillatory interpolation at p=3."""
from math import comb
from functools import lru_cache


def ibinom(x, j):
    if j < 0: return 0
    if x >= 0: return comb(x,j) if j<=x else 0
    return (-1)**j*comb(j-x-1,j)


def sequence(p, n, mod):
    u=1
    ts=[1]
    for k in range(1,n+1):
        for a in range(1,p): u=u*(p*(k-1)+a)%mod
        ts.append((-u if (k//p)%2 else u)%mod)
    return ts


def ordinary_diffs(row, j):
    for _ in range(j): row=[b-a for a,b in zip(row,row[1:])]
    return row


def weight(i):return (5*i+2)//3


@lru_cache(None)
def prepare3(L,r=1):
    N=2;p=3
    I=3*(N*L-r)
    indices=[]
    for i in range(I+1):
        for j in range(p):
            for ell in range(weight(i)-L+1,(p*i+j-r)//N+1):
                d=p*i-ell*N+j-r
                assert d>=0
                indices.append((i,j,ell,d))
    ellmax=max(ell for _,_,ell,_ in indices)
    mod=p**(L+max(0,ellmax))
    row=sequence(p,1+p*I+N,mod)[1:]
    vals={}
    for j in range(p):
        a=ordinary_diffs(row,j)
        for i in range(I+1):
            vals[i,j]=a[0]%mod
            a=[(a[k+p]-a[k])%mod for k in range(len(a)-p)]
    result=[]
    for i,j,ell,d in indices:
        v=vals[i,j]
        if ell>=0:
            assert v%p**ell==0
            v=v//(-p)**ell
        else:v=v*(-p)**(-ell)
        v%=p**L
        if v:result.append((i,j,ell,d,v))
    return tuple(result),ellmax


def G3(h,L,r=1):
    terms,_=prepare3(L,r)
    v=0
    for i,j,ell,d,c in terms:
        k=h-ell
        if j==2:
            W=ibinom(i+k,i)*ibinom(k,d)
        else:
            W=(ibinom(i+k-1,i-1)*ibinom(k,d)) if i else 0
            if j==1:W+=ibinom(i+k-1,i)*ibinom(k-1,d)
        v+=W*c
    return v%3**L


def beta3(h,L,r=1):
    n=2*h+r;mod=3**(h+L)
    row=sequence(3,n+1,mod)[1:]
    for _ in range(n):row=[(b-a)%mod for a,b in zip(row,row[1:])]
    assert row[0]%3**h==0
    return (row[0]//(-3)**h)%3**L


def vp(x,p):
    if not x: raise ValueError('zero residue has no finite valuation')
    v=0
    while x%p==0: v+=1;x//=p
    return v


def excess(h):
    if h in (0,1,4,13): return {0:0,1:1,4:1,13:7}[h]
    if h%9==0: return 1
    if h%9==5: return 2
    if h%9==4: return 1+vp(2*h+1,3)
    return 0


def exact_regression(H=500):
    nmax=2*H+2
    mod=3**(H+16)
    row=sequence(3,nmax+1,mod)[1:]
    for n in range(nmax+1):
        if n==0: predicted=0
        elif n%2==0: predicted=n//2-1
        else:
            h=n//2
            predicted=h+excess(h)
        assert row[0]%3**(predicted+1)!=0 and row[0]%3**predicted==0,(n,predicted)
        row=[(b-a)%mod for a,b in zip(row,row[1:])]
    print('full exact p=3 valuation regression:',nmax+1,'coefficients PASS')


def main():
    exact_regression()
    for L in range(1,10):
        terms,ellmax=prepare3(L)
        for h in range(max(1,ellmax+1),max(1,ellmax+1)+20):
            assert G3(h,L)==beta3(h,L),(L,h,G3(h,L),beta3(h,L))
        print('precision',L,'terms',len(terms),'max ell',ellmax,'PASS')
    for c,expected in [(18,[60,78]),(22,[54,189,0,216]),(23,[9,198])]:
        assert [G3(c+9*m,5) for m in range(len(expected))]==expected
    for L in range(4,17):
        h=(-pow(2,-1,3**L))%3**L
        assert G3(h,L)==0,(L,h,G3(h,L))
    print('oscillatory root -1/2 at precisions 4..16 PASS')

if __name__=='__main__':main()
