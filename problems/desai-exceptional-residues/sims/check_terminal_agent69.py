#!/usr/bin/env python3
"""Exact diagnostics of the literal Desai top coefficient and Krawtchouk transfer."""
from math import comb, prod, factorial
from itertools import product
import random


def C(n, r):
    return comb(n, r) if 0 <= r <= n else 0


def conv(a, b):
    c = [0] * (len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def literal(alpha):
    k, s = sum(alpha), len(alpha)
    N = k-s
    counts = [1]
    for a in alpha:
        counts = conv(counts, [1]*a)
    # Multiply S by prod(alpha): D=N, so the second binomial is 1.
    return sum((-1)**m*C(k+s+m-2,k-2)*sum(c*C(x,m) for x,c in enumerate(counts))
               for m in range(N+1))


def top(alpha):
    k=sum(alpha)
    P=[C(k-2,x) for x in range(k-1)]
    for a in alpha:
        P=conv(P,[1]+[0]*(a-1)+[-(-1)**a])
    return P[k-2]


def K(r,x,m):
    return sum((-1)**j*C(x,j)*C(m-x,r-j) for j in range(r+1))


def F(r,x,m):
    return factorial(r)*K(r,x,m)


def signed(p,v,x):
    return sum((-1)**j*C(v,j)*C(p,x-j) for j in range(v+1))


def terminal(a,v,u):
    n=2*v+u
    p=a+3*v+2*u-2
    return signed(p,v,a+n-2)-(-1)**a*signed(p,v,n-2)


def expected(a,v,u):
    n=2*v+u
    return ((v==1 and a%2==1 and 2*n==a*(a-1)) or
            (v==2 and a%2==0 and 6*n==(a-1)*(a-2)) or
            (v==3 and (a,u) in [(3,1),(91,709),(91,7470)]))


def check(a,v,u):
    n=2*v+u
    m=a+2*n-2
    T=terminal(a,v,u)
    if n>=2:
        q=(-1)**v*(a+n-1)*(a+n)*F(v,n,m)-(-1)**a*n*(n-1)*F(v,n-2,m)
        assert (T==0)==(q==0),(a,v,u,T,q)
    if a%2==v%2:
        assert (T==0)==(F(v+1,n,m+2)==0),(a,v,u,T)
    if v<=3:
        assert (T==0)==expected(a,v,u),(a,v,u,T)


def partitions(n,low=1):
    if n==0:
        yield ()
    for a in range(low,n+1):
        for tail in partitions(n-a,a):
            yield (a,)+tail


def main():
    pcount=0
    for k in range(3,25):
        for alpha in partitions(k):
            if len(alpha)<2 or k-len(alpha)<2:
                continue
            assert literal(alpha)==top(alpha),alpha
            if all(a%2 for a in alpha):
                assert top(alpha)>0
            pcount+=1
    count=0
    for a,v,u in product(range(3,70),range(8),range(40)):
        if v+u>=1:
            check(a,v,u)
            count+=1
    rng=random.Random(69012026)
    for _ in range(250):
        a=rng.randrange(3,500)
        v=rng.randrange(1,10)
        u=rng.randrange(0,2000)
        check(a,v,u)
        count+=1
    # Use small perturbations around exact roots, including the large a=91 cases.
    for a in range(3,45):
        for v,base in [(1,a*(a-1)//2-2),(2,(a-1)*(a-2)//6-4)]:
            for u in range(max(0,base-2),max(0,base+3)):
                check(a,v,u)
                count+=1
    for a,v,u in [(3,3,1),(91,3,709),(91,3,7470)]:
        for j in range(max(0,u-1),u+2):
            check(a,v,j)
            count+=1
    print(f"PASS {pcount} literal source/terminal comparisons; {count} single-high-part cases")


if __name__=='__main__':
    main()
