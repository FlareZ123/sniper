#!/usr/bin/env python3
"""Finite direct atom/bullet checks for congruence monoids.

The bounded-excess oracle uses the separately proved large-excess bound
(length <= sum(x)-min(x)) and explicit sink witnesses for the lower bound.
The small full oracle enumerates every atom multiset of length <= sum(x),
using the proved general tight-coordinate length bound only. No target
formula is used in either oracle's bullet test.
"""
from itertools import product, combinations_with_replacement
from functools import lru_cache
from math import gcd


def compositions(n,d):
    if d==1:
        yield (n,)
    else:
        for k in range(n+1):
            for tail in compositions(n-k,d-1):
                yield (k,)+tail


def member(x,c,m):
    return all(v>=0 for v in x) and sum(a*b for a,b in zip(x,c))%m==0


def atoms(c,m):
    d=len(c)
    # Axis m e_i implies every non-axis atom is in [0,m-1]^d.
    candidates=sorted((x for x in product(range(m+1),repeat=d)
                       if any(x) and member(x,c,m)), key=sum)
    ans=[]
    for x in candidates:
        if not any(all(a<=b for a,b in zip(u,x)) for u in ans):
            ans.append(x)
    return tuple(ans)


def bullet(x,ls,c,m):
    y=tuple(sum(a[i] for a in ls)-x[i] for i in range(len(x)))
    return member(y,c,m) and all(any(a[i]>y[i] for i in range(len(x))) for a in ls)


def formula_uniform(x,m):
    d=len(x)
    f=sum(x)-min(x)
    if d>=3:
        return f+int(all(v==1 for v in x))
    if m==2:
        return f+int(x[0]==x[1] and x[0]%2==1)
    return f


def bounded_oracle(c,m,X,A):
    d=len(c)
    cases=[]
    for y in product(range(m),repeat=d):
        if not member(y,c,m):
            continue
        allowed=tuple(a for a in A if any(a[i]>y[i] for i in range(d)))
        def make_opt(allowed):
            @lru_cache(None)
            def opt(z):
                if not any(z): return 0
                b=-10**9
                for a in allowed:
                    if all(a[i]<=z[i] for i in range(d)):
                        r=opt(tuple(z[i]-a[i] for i in range(d)))
                        if r>=0: b=max(b,r+1)
                return b
            return opt
        cases.append((y,make_opt(allowed)))
    out={}
    for x in X:
        j=min(range(d),key=x.__getitem__)
        ls=[]
        for i in range(d):
            if i==j: continue
            k=next(k for k in range(1,m) if (c[i]+k*c[j])%m==0)
            a=tuple(int(t==i)+k*int(t==j) for t in range(d))
            assert a in A
            ls.extend([a]*x[i])
        assert bullet(x,ls,c,m)
        f=len(ls)
        val=max([f]+[opt(tuple(a+b for a,b in zip(x,y))) for y,opt in cases])
        out[x]=val
    return out


def full_oracle(c,m,X,A):
    # Enumerate all atom multisets up to the maximum target weight.
    maxT=max(map(sum,X))
    values={x:-1 for x in X}
    for n in range(maxT+1):
        for ls in combinations_with_replacement(A,n):
            w=tuple(sum(a[i] for a in ls) for i in range(len(c)))
            for x in X:
                if n<=values[x] or n>sum(x) or any(a>b for a,b in zip(x,w)):
                    continue
                if bullet(x,ls,c,m):
                    values[x]=n
    return values


def main():
    count=0; exc=0; full=0
    for d,m,cap in [(2,2,12),(2,3,7),(2,4,7),(2,5,7),
                     (3,2,7),(3,3,4),(3,4,3),(4,2,4),(4,3,3),
                     (5,2,3),(5,3,2)]:
        c=(1,)*d
        A=atoms(c,m)
        assert set(A)==set(compositions(m,d))
        X=[x for x in product(range(cap+1),repeat=d) if member(x,c,m)]
        obs=bounded_oracle(c,m,X,A)
        for x,v in obs.items():
            assert v==formula_uniform(x,m),(d,m,x,v,formula_uniform(x,m))
            exc+=v>sum(x)-min(x)
        count+=len(X)
        if (d,m) in [(2,2),(2,3),(3,2),(3,3),(4,2)]:
            Xs=[x for x in X if sum(x)<=4]
            exact=full_oracle(c,m,Xs,A)
            assert all(exact[x]==obs[x] for x in Xs),(d,m)
            full+=len(Xs)
    # Nonuniform unit coefficients: exact formula, including rank two
    # and opposite residues (which were not covered by the prior theorem).
    gen=0; exceptions=0; full_general=0
    for c,m,cap in [((1,2),3,9),((1,3),4,9),((1,2),5,9),((2,3),5,9),
                    ((1,4),5,9),((1,2,3),5,5),((1,2,4),5,5),((1,3,5),8,4),
                    ((1,2,1,2),3,3),((1,1,4,4),5,3),((1,2,4),7,4),
                    ((1,2,2,2),3,3),((1,1,2,2,2),3,2)]:
        assert all(gcd(ci,m)==1 for ci in c)
        A=atoms(c,m); d=len(c)
        X=[x for x in product(range(cap+1),repeat=d) if member(x,c,m)]
        obs=bounded_oracle(c,m,X,A)
        for x,v in obs.items():
            f=sum(x)-min(x)
            assert v==f+int(all(t==1 for t in x)),(c,m,x,v)
            exceptions+=v>f
        gen+=len(X)
        if m<=5 and d<=3:
            Xs=[x for x in X if sum(x)<=4]
            exact=full_oracle(c,m,Xs,A)
            assert all(exact[x]==obs[x] for x in Xs),(c,m)
            full_general+=len(Xs)
    print(f'uniform: {count} targets, {exc} strict exceptions; {full} full multiset checks')
    print(f'nonuniform: {gen} targets, {exceptions} strict exceptions; {full_general} full multiset checks')

if __name__=='__main__': main()
