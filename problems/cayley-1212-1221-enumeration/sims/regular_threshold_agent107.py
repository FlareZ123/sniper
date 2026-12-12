#!/usr/bin/env python3
"""Literal checks of A51 binary shuffle, A107 slot identities and reserve schedule."""
from collections import Counter
from itertools import combinations, permutations
from math import log, log2
from random import Random


def stats(w):
    n = len(w)
    pos = {}
    for i, a in enumerate(w):
        pos.setdefault(a, []).append(i)
    k = len(pos)
    assert len(set(map(len, pos.values()))) == 1
    assert all(sum(p[0] < j < p[-1] for j in q) <= 1
               for a,p in pos.items() for b,q in pos.items() if a < b)
    v = [a for i,a in enumerate(w) if not i or a != w[i-1]]
    f, l = {}, {}
    for i,a in enumerate(v):
        f.setdefault(a,i); l[a] = i
    constrained = [any(b<a and f[b]<i<l[b] for b in f) for i,a in enumerate(v)]
    F = len(v)-sum(constrained)
    e = sum(constrained[i] for i,a in enumerate(v) if i==f[a] or i==l[a])
    M = sum(constrained)-e
    Q = n-len(v)
    assert F == 3*k-2 and M == k-1
    assert all(any(a==b and not constrained[i] for i,b in enumerate(v)) for a in f)
    assert Q == (len(w)//k-4)*k+3-e
    return k,e,Q


def slots(w):
    return [i for i in range(1,len(w)) if w[i-1]==w[i]]


def insert(w, gaps, letters):
    by = dict(zip(gaps,letters))
    return tuple(a for i,x in enumerate(w) for a in ((by[i],x) if i in by else (x,)))


def unary(w,m,g,p):
    b = max(w)+1
    return (b,)*p + insert(w,[g],[b]) + (b,)*(m-1-p)


def merge(X,Y,m,r,gx,gy,perm,p,q):
    # X, Y disjoint lower label sets; top group consists of the r next ranks.
    a = max(max(X),max(Y))+r
    top = tuple(range(a-r+1,a+1)); c=top[0]
    assert sorted(perm)==list(top)
    pref = tuple(x for b in reversed(top) for x in (b,)*(p if b==a else q if b==c else m-2))
    return pref + insert(X,gx,perm) + (c,)*(m-2-q) + insert(Y,gy,top) + (a,)*(m-2-p)


def check_merge(X,Y,m,r,gx,gy,perm,p,q):
    l,e1,Q1=stats(X); s,e2,Q2=stats(Y)
    w=merge(X,Y,m,r,gx,gy,perm,p,q)
    k,e,Q=stats(w)
    assert (k,e,Q)==(l+s+r,e1+e2+r-1,Q1+Q2+(m-5)*r-2)
    return w


def random_word(k,m,rng):
    if k==1:return (1,)*m
    if k<=6 or rng.randrange(3)==0:
        w=random_word(k-1,m,rng)
        z=unary(w,m,rng.choice(slots(w)),rng.randrange(1,m-1))
        _,e,Q=stats(w)
        assert stats(z)==(k,e,Q+m-4)
        return z
    r=min(max(2,k//8),k-2)
    l=(k-r)//2;s=k-r-l
    X=random_word(l,m,rng); Y=tuple(x+l for x in random_word(s,m,rng))
    if min(len(slots(X)),len(slots(Y)))<r:
        w=random_word(k-1,m,rng)
        return unary(w,m,rng.choice(slots(w)),rng.randrange(1,m-1))
    perm=list(range(k-r+1,k+1));rng.shuffle(perm)
    return check_merge(X,Y,m,r,sorted(rng.sample(slots(X),r)),sorted(rng.sample(slots(Y),r)),perm,rng.randrange(1,m-2),rng.randrange(1,m-2))


def reserve_schedule(k):
    D=int(log2(k)/2)
    alpha=1/log(D)
    def walk(w,d):
        ideal=k*(alpha+(1-alpha)*(D-d)/D)/2**d
        assert abs(w-ideal)<3
        if d==D:return w,1,w+3,0
        r=int(w/(D-d+D*alpha/(1-alpha)))
        assert r>=2
        l=(w-r)//2;s=w-r-l
        B1,L1,Q1,R1=walk(l,d+1);B2,L2,Q2,R2=walk(s,d+1)
        assert min(Q1,Q2)>=2*r
        B=B1+B2;L=L1+L2;Q=Q1+Q2-2;R=R1+R2+r
        assert Q==B+L+2 and B+R==w
        return B,L,Q,R
    return walk(k,0)


def main():
    cases=0
    for m in range(5,9):
        X=(1,)*m;Y=(2,)*m
        seen=set()
        for gx in combinations(slots(X),2):
          for gy in combinations(slots(Y),2):
           for perm in permutations([3,4]):
            for p in range(1,m-2):
             for q in range(1,m-2):
                w=check_merge(X,Y,m,2,gx,gy,perm,p,q)
                assert w not in seen;seen.add(w);cases+=1
    rng=Random(107)
    for m in range(5,13):
        for _ in range(50):
            w=random_word(rng.randrange(2,90),m,rng);stats(w)
    # Finite schedule diagnostics, not used as premises of the asymptotic proof.
    sizes=[2**20,2**24,2**28,2**32]
    for k in sizes:print('reserve',k,reserve_schedule(k))
    print('PASS',cases,'distinct literal binary shuffles; 400 recursive words')

if __name__=='__main__':main()
