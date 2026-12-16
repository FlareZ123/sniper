#!/usr/bin/env python3
"""Independent exact checks of the marked-component coefficient identity.
No approximation or reliance on the asymptotic result; all arithmetic Fraction.
"""
from fractions import Fraction as F
from itertools import combinations
from math import comb, factorial
from functools import lru_cache

@lru_cache(None)
def partitions(n):
    if n == 0:
        return ((),)
    out = []
    for p in partitions(n-1):
        out.append(p + ((n-1,),))
        for i, block in enumerate(p):
            out.append(p[:i] + (block + (n-1,),) + p[i+1:])
    return tuple(out)

def mul(a,b,M):
    c = [F(0)]*(M+1)
    for i,x in enumerate(a[:M+1]):
        for j,y in enumerate(b[:M+1-i]):
            c[i+j] += x*y
    return c

def inv(a,M):
    assert a[0]==1
    b=[F(1)]+[F(0)]*M
    for k in range(1,M+1):
        b[k] = -sum(a[j]*b[k-j] for j in range(1,min(k,len(a)-1)+1))
    return b

def direct(n, D, mu, L):
    ans=F(0)
    for pi in partitions(n):
        if any(len(B)>L for B in pi):
            continue
        inside={e for B in pi for e in combinations(B,2)}
        if not D<=inside:
            continue
        k=len(pi)
        ans += (-1)**(n-k)*F(factorial(k-1),factorial(n-1))*mu**(len(inside)-len(D))
    return ans

def components(D):
    sets=[]
    for i,j in D:
        new={i,j}; rest=[]
        for B in sets:
            if B & new:
                new |= B
            else:
                rest.append(B)
        sets=rest+[new]
    return [(len(B),sum(i in B and j in B for i,j in D)) for B in sets]

def marked(n,D,mu,L):
    comp=components(D); r=len(comp)
    M=n-sum(s for s,e in comp)
    f0=[mu**comb(j,2)/factorial(j) for j in range(min(L,M)+1)]
    iv=inv(f0,M)
    # D empty: log(f0)'=f0'/f0, coefficient M-1.
    if r==0:
        deriv=[j*f0[j] for j in range(1,len(f0))]
        return (-1)**(n-1)*mul(deriv,iv,M-1)[M-1]
    ans=F(0)
    for sig in partitions(r):
        k=len(sig)
        prod=[F(1)]
        for B in sig:
            s=sum(comp[i][0] for i in B)
            e=sum(comp[i][1] for i in B)
            f=[mu**(comb(s+j,2)-e)/factorial(j) for j in range(min(L-s,M)+1)]
            prod=mul(prod,mul(f,iv,M),M)
        ans+=(-1)**(k-1)*factorial(k-1)*prod[M]
    return (-1)**(n-1)*F(factorial(M),factorial(n-1))*ans

def main():
    checks=0
    for n in range(2,7):
        edges=list(combinations(range(n),2)); N=len(edges)
        if n<6:
            masks=range(1<<N)
        else:
            # Exhaust all supports with <=3 edges and a deterministic sample of denser ones.
            masks=[sum(1<<i for i in K) for r in range(4) for K in combinations(range(N),r)]
            masks+=list(range(0,1<<N,97))
        for mask in masks:
            D={e for k,e in enumerate(edges) if (mask>>k)&1}
            for mu in (F(0),F(2,5),F(-2,3)):
                L=n//2
                a,b=direct(n,D,mu,L),marked(n,D,mu,L)
                assert a==b,(n,D,mu,L,a,b)
                checks+=1
    print('Exact marked-component checks:',checks)
    for n in range(1,10):
        assert sum((-1)**(len(p)-1)*factorial(len(p)-1) for p in partitions(n))==(n==1)
    print('Partition Mobius identity finite diagnostic: n=1..9')
if __name__=='__main__':
    main()
