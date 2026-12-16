#!/usr/bin/env python3
"""Independent exact regression for the arbitrary-top Gaussian theorem."""
from functools import lru_cache

@lru_cache(None)
def G(n, r):
    if n < 0 or r < 0 or r > n:
        return (0,)
    if r in (0, n):
        return (1,)
    # q-Pascal recurrence; exact integers throughout.
    return add(G(n-1, r), shift(G(n-1, r-1), n-r))

def add(a,b):
    return tuple((a[i] if i<len(a) else 0)+(b[i] if i<len(b) else 0)
                 for i in range(max(len(a),len(b))))

def shift(a,j):
    assert j>=0
    return (0,)*j+a

@lru_cache(None)
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j]+=x*y
    return tuple(c)

def sub(a,b):
    return add(a,tuple(-v for v in b))

def ge(a,b):
    return all(v>=0 for v in sub(a,b))


def main():
    boundary=tests=shifted=equal=0
    for a in range(0,9):
        for b in range(a+1,12):
            for k in range(a+1):
                for ell in range(a+1):
                    for N in range(b-ell, a+b+3):
                        L=mul(G(a,k),G(N,b-ell)); R=mul(G(b,k),G(N,a-ell))
                        expected=(ell>=k and N>=a+b+k-2*ell)
                        D=sub(L,R)
                        assert all(v>=0 for v in D)==expected, (a,b,k,ell,N,D)
                        tests+=1
                        if expected:
                            s=N-a-b-k+2*ell; d=b-a
                            assert len(L)-len(R)==d*s
                            eq=(s==0 and (k==0 or k==ell))
                            assert (not any(D))==eq
                            equal+=eq
                            for t in {0,d*s//2,d*s,d*s+1}:
                                assert ge(L,shift(R,t))==(t<=d*s)
                                shifted+=1
                        if ell>=k and N==a+b+k-2*ell:
                            p=a-ell; Q=b-ell; u=ell-k
                            rhs=(0,)
                            for j in range(min(u,k)+1):
                                coeff=mul(G(u,j),G(N,k-j))
                                diff=sub(G(p+Q+j,Q),G(p+Q+j,p))
                                rhs=add(rhs,shift(mul(coeff,diff),(u-j)*(k-j)))
                            assert sub(D,rhs)==(0,)*max(len(D),len(rhs)), (a,b,k,ell,N)
                            boundary+=1
    print(f'PASS {tests} exact threshold comparisons; {boundary} boundary identities; {shifted} shifted comparisons; {equal} equality cases')

if __name__=='__main__':
    main()
