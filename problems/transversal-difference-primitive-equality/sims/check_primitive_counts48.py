#!/usr/bin/env python3
"""Independent exhaustive tests of primitive equality and double-cover counts."""
from itertools import product
from collections import defaultdict
from math import prod

def gauss(n,d,p):
    if not 0 <= d <= n: return 0
    return prod(p**(n-i)-1 for i in range(d))//prod(p**(d-i)-1 for i in range(d))

def prime_factors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0: n//=p
        p+=1
    if n>1: yield n

def predicted(mods):
    q=prod(mods)//2
    primes=list(prime_factors(prod(mods)))
    ranks=[sum(n%p==0 for n in mods) for p in primes]
    total=0
    for ds in product(*(range(r+(p!=2)) for p,r in zip(primes,ranks))):
        size=prod(p**d for p,d in zip(primes,ds))
        coeff=1
        for p,r,d in zip(primes,ranks,ds):
            c=gauss(r-(p==2),d,p)*(2**d if p==2 else 1)
            coeff*=c*(-1)**d*p**(d*(d-1)//2)
        assert q%size==0
        total+=coeff*(2**(q//size))
    return total

def setup(mods):
    elems=list(product(*(range(n) for n in mods)))
    idx={x:i for i,x in enumerate(elems)}
    add=[[idx[tuple((a+b)%n for a,b,n in zip(x,y,mods))] for y in elems] for x in elems]
    return elems,add

def exact(mods, verbose=False):
    E,A=setup(mods); m=len(E); q=m//2
    expected=predicted(mods)
    results=[]
    for h in range(1,m):
        if A[h][h]!=0: continue
        pairs=[(i,A[h][i]) for i in range(m) if i<A[h][i]]
        assert len(pairs)==q
        # Any period contains a prime-order element, so it suffices to test them.
        ps=list(prime_factors(m))
        test=[]
        for g in range(1,m):
            if g==h: continue
            for p in ps:
                x=0
                for _ in range(p): x=A[g][x]
                if x==0:
                    test.append(g); break
        perms=[[1<<A[g][i] for i in range(m)] for g in test]
        cnt=0
        for bits in range(1<<q):
            T=[pair[(bits>>i)&1] for i,pair in enumerate(pairs)]
            mask=sum(1<<x for x in T)
            primitive=True
            for perm in perms:
                if all(mask&perm[x] for x in T):
                    primitive=False; break
            if primitive:
                cnt+=1
                if verbose:
                    D={A[x][next(i for i in range(m) if A[y][i]==0)] for x in T for y in T}
                    assert len(D)==2*q-1
        assert cnt==expected, (mods,h,cnt,expected)
        results.append(cnt)
    return len(results),expected

def partitions(n,low=1):
    if n==0: yield ()
    for i in range(low,n+1):
        for tail in partitions(n-i,i): yield (i,)+tail

def abelian(n):
    ps=list(prime_factors(n)); exps=[]
    for p in ps:
        k=0
        while n%p==0: n//=p;k+=1
        exps.append(k)
    for shapes in product(*(list(partitions(k)) for k in exps)):
        yield tuple(p**a for p,shape in zip(ps,shapes) for a in shape)

if __name__=='__main__':
    cases=groups=0
    for n in range(2,31,2):
        for mods in abelian(n):
            c,p=exact(mods)
            cases+=c;groups+=1
            print(f'K={mods}, {c} order-two kernels, primitive={p}',flush=True)
    print(f'PASS {groups} groups, {cases} pairs')
