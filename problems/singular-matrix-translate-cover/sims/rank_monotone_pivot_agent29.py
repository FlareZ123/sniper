"""Diagnostics for the rank-monotone Schur contraction theorem; proof is analytic."""
from itertools import product
import random


def rank(a, q):
    a = [list(row) for row in a]
    k = 0
    for j in range(len(a[0]) if a else 0):
        piv = next((i for i in range(k, len(a)) if a[i][j] % q), None)
        if piv is None:
            continue
        a[k], a[piv] = a[piv], a[k]
        v = pow(a[k][j] % q, -1, q)
        a[k] = [(x*v) % q for x in a[k]]
        for i in range(k+1,len(a)):
            t = a[i][j] % q
            a[i] = [(x-t*y)%q for x,y in zip(a[i],a[k])]
        k += 1
        if k == len(a): break
    return k


def sub(a,b,q):
    return [[(x-y)%q for x,y in zip(r,s)] for r,s in zip(a,b)]


def schur(a,u,v,q):
    n=len(a)
    assert a[0][0] == 0
    return [[(a[i+1][j+1]-(v[i]+a[i+1][0])*(u[j]+a[0][j+1]))%q
             for j in range(n-1)] for i in range(n-1)]


def check(a,q,rng):
    n=len(a[0]); m=len(a)
    # All top-left entries zero; select a pair with nonzero first column.
    d=sub(a[1],a[0],q)
    c=[d[i][0] for i in range(1,n)]
    k=next((k for k,t in enumerate(c) if t),None)
    if k is None: return False
    u=[(pow(c[k],-1,q)*d[k+1][j+1]-a[1][0][j+1])%q for j in range(n-1)]
    v=[-a[0][i+1][0]%q for i in range(n-1)]
    b=[schur(x,u,v,q) for x in a]
    assert rank(sub(b[1],b[0],q),q)<rank(d,q)
    for i in range(m):
        for j in range(i):
            assert rank(sub(b[i],b[j],q),q)<=rank(sub(a[i],a[j],q),q)
    z=[[rng.randrange(q) for _ in range(n-1)] for _ in range(n-1)]
    x=[[1]+u]+[[v[i]]+z[i] for i in range(n-1)]
    for aa,bb in zip(a,b):
        full=[[(t+s)%q for t,s in zip(row,arow)] for row,arow in zip(x,aa)]
        small=[[(t+s)%q for t,s in zip(row,brow)] for row,brow in zip(z,bb)]
        assert rank(full,q)==1+rank(small,q)
    return True


def threshold(s,q):
    # Set d>=1 so U=s/(q^d(q-1))<1. Compute least r with
    # q^(-r)*((1+q^d)^s-1-s*q^d) < 1-U using integers.
    d=1
    while q**d*(q-1)<=s: d+=1
    b=q**d; numerator=((1+b)**s-1-s*b)*b*(q-1)
    denominator=b*(q-1)-s
    r=0
    while q**r*denominator<=numerator: r+=1
    return max(1,r)


def bound(m,q,base=1):
    n=base
    for s in range(base+1,m+1):
        n=max(s,n+threshold(s,q)-1)
    return n


if __name__ == '__main__':
    rng=random.Random(291504)
    tests=0
    for q in (2,3,5,7):
        for n in range(2,11):
            for _ in range(250):
                m=rng.randint(2,n)
                a=[[[0 if i==j==0 else rng.randrange(q) for j in range(n)] for i in range(n)] for _ in range(m)]
                tests+=check(a,q,rng)
    print('Random exact rank-monotonicity, strict-pair descent, and Schur lifting tests:',tests,'PASS')
    print('m, binary threshold from exact base c(5)=6, coarse universal threshold')
    for m in (6,7,8,10,20,50,100): print(m,bound(m,2,5),bound(m,2))
