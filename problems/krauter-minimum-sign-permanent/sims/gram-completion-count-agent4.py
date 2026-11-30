# Exact counts of minimum-valuation row completions in maximal duplicate-pair regime.
from math import prod
from itertools import product
import random

def rank(rows):
    piv={}
    for x in rows:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    return len(piv)

def gramrank(rows):
    return rank([sum(((x&y).bit_count()%2)<<j for j,y in enumerate(rows)) for x in rows])

def sp(n):
    assert n>=0 and n%2==0
    a=n//2
    return 2**(a*a)*prod(2**(2*i)-1 for i in range(1,a+1))

def orth(n):
    assert n>=1
    return sp(n-1) if n%2 else 2**(n-1)*sp(n-2)

def gl(n):return prod(2**n-2**i for i in range(n))

def nonsingular_subspace(D,m):
    if D<m:return 0
    assert m%2
    k=D-m
    if k==0:return 1
    q=orth(D)//(orth(m)*orth(k))
    if k%2==0:q+=orth(D)//(orth(m)*sp(k))
    return q

def predicted(n,m,U,t):
    d=len(U);r=d-gramrank(U)
    assert n==m+d+t and m%2
    if rank(U)!=d or rank(U+[(1<<n)-1])==d or r>t:return 0
    D=n-d-r
    return 2**(m*r+d*t)*gl(t)*nonsingular_subspace(D,m)

def brute(n,m,U,t):
    return sum(gramrank(U+list(xs))==len(U)+t for xs in product(range(1<<n),repeat=t))

if __name__=='__main__':
    rng=random.Random(8181);tests=0
    for n in range(1,8):
        for m in range(1,n+1,2):
            for t in range(min(n-m,2)+1):
                d=n-m-t
                for _ in range(10):
                    U=[rng.randrange(1<<n) for i in range(d)]
                    a=predicted(n,m,U,t);b=brute(n,m,U,t)
                    assert a==b,(n,m,U,t,a,b)
                    tests+=1
    print('exact Gram completion count validated',tests,'cases')
