#!/usr/bin/env python3
"""Literal tests of the odd-prime class-two valuation constructions.
Uses the same cyclotomic-coordinate implementation as low_valuation65.py;
checks group multiplication and central-commutator conditions independently
of the projection-stratum formula. The theorem is proved analytically.
"""
from itertools import product, combinations
from functools import lru_cache
from low_valuation65 import cyclotomic, Group, valuation


def mixed3(a):
    # R_a plus C3, t(x,y)=(zeta*x+pi^(a-2)*y,y).
    pure = cyclotomic(3,a)
    q = pure.size
    v = 3**(a-2)
    size=3*q
    def add(x,y):
        u,b=divmod(x,3); w,c=divmod(y,3)
        return 3*pure.add[u][w]+(b+c)%3
    act=[]
    for x in range(size):
        u,b=divmod(x,3)
        w=0
        for _ in range(b): w=pure.add[w][v]
        act.append(3*pure.add[pure.actions[1][u]][w]+b)
    acts=[list(range(size)),act,[act[x] for x in act]]
    assert [act[x] for x in acts[-1]]==acts[0]
    return Group(3,size,[[add(x,y) for y in range(size)] for x in range(size)],acts)


def inv(G,x):
    # All tested groups are p-groups; x^|G|=1.
    return G.power(x,G.n-1)


def comm(G,x,y):
    return G.mul(G.mul(x,y),inv(G,G.mul(y,x)))


def in_class2(G, xs, relation):
    # relation is a list of coefficient vectors on ordered pairs i<j.
    c=[comm(G,xs[i],xs[j]) for i,j in combinations(range(len(xs)),2)]
    if any(not (G.comm[x] >> z & 1) for x in xs for z in c):
        return False
    for row in relation:
        a=0
        for r,z in zip(row,c):
            a=G.mul(a,G.power(z,r%G.p))
        if a!=0: return False
    return True


def normalize_projection(p,f):
    # We use the formula directly for predicted total; literal normalized
    # fibers below test only free source and simple relation examples.
    i=next(i for i,x in enumerate(f) if x)
    return i


def rank(p,rows,d):
    rows=[list(r) for r in rows]
    j=0
    for k in range(d):
        i=next((i for i in range(j,len(rows)) if rows[i][k]%p),None)
        if i is None:continue
        rows[i],rows[j]=rows[j],rows[i]
        u=pow(rows[j][k]%p,-1,p)
        rows[j]=[(x*u)%p for x in rows[j]]
        for i in range(j+1,len(rows)):
            u=rows[i][k]%p
            if u:rows[i]=[(a-u*b)%p for a,b in zip(rows[i],rows[j])]
        j+=1
    return j


def T_of_R(p,d,rel):
    total=0; rmax=0
    for f in product(range(p),repeat=d):
        if not any(f):continue
        rows=[]
        for r in rel:
            v=[0]*d
            for u,(i,j) in zip(r,combinations(range(d),2)):
                v[j]+=u*f[i]; v[i]-=u*f[j]
            rows.append(v)
        rk=rank(p,rows,d);rmax=max(rmax,rk)
        total+=p**(d-1-rk)
    return total,d-1-rmax


def literal_count(G,d,rel):
    # Enumerate full homomorphism tuples for small groups, with exact
    # pair commutators and triple identities, and extra central relations.
    elems=[x for x in range(G.n) if G.mask(1)>>x & 1]
    C={(x,y):comm(G,x,y) for x in elems for y in elems}
    pairs=list(combinations(range(d),2))
    def valid(xs):
        zs=[C[xs[i],xs[j]] for i,j in pairs]
        if any(not (G.comm[x]>>z&1) for x in xs for z in zs):return False
        for r in rel:
            t=0
            for u,z in zip(r,zs):
                if u:t=G.mul(t,G.power(z,u%G.p))
            if t:return False
        return True
    return sum(map(valid,product(elems,repeat=d)))


def free_count_fibers(G,d):
    # Literal single-fiber check for larger targets, independent of the
    # abstract A[p], norm and Jordan-block formulas. For a normalized
    # nonzero projection only first coordinate lies outside A.
    p=G.p;q=G.size
    elems=[x for x in range(q) if G.mask(1)>>x&1]
    zero=len(elems)**d
    n=0
    for x in range(q,2*q):
        if not G.mask(1)>>x&1:continue
        m=0
        for y in elems:
            z=comm(G,x,y)
            if G.comm[x]>>z&1:m+=1
        n+=m**(d-1)
    return zero+(p**d-1)*n


def check():
    small=0
    for p,a,kind in [(3,2,'mixed'),(3,3,'pure'),(5,2,'pure')]:
        G=mixed3(a) if kind=='mixed' else cyclotomic(p,a)
        for d in [2,3] if G.n<=81 else [2]:
            b=d*(3 if kind=='mixed' else min(a,p-1))
            n=d*(d-1)//2
            rels=[[],[tuple(int(i==0) for i in range(n))],
                  [tuple(int(i==j) for i in range(n)) for j in range(n)]]
            if d==3:rels.append([(1,1,0),(0,1,1)])
            # For pure a=2 (p=5) the active Jordan length is 2 as required;
            # mixed always has J3 and centrality cuts to length 2.
            for R in rels:
                T,l=T_of_R(p,d,R)
                pred=p**b+p**(a+d-1)*T
                actual=literal_count(G,d,R)
                assert actual==pred,(p,a,d,R,actual,pred)
                assert valuation(actual,p)>=d+1+l
                small+=1
    print('Literal all-tuple class-two relation-space cases:',small)
    fibers=0
    for p,a,kind in [(3,2,'mixed'),(3,3,'mixed'),(3,4,'mixed'),(5,2,'pure'),(5,3,'pure')]:
        G=mixed3(a) if kind=='mixed' else cyclotomic(p,a)
        for d in range(1,8):
            B=d*(3 if kind=='mixed' else min(a,p-1))
            pred=p**B+(p**d-1)*p**(a+2*d-2)
            actual=free_count_fibers(G,d)
            assert actual==pred,(p,a,d,actual,pred)
            fibers+=1
    print('Literal normalized free-class-two fibers:',fibers)
    cases=0
    for p in (3,5,7,11,101):
        for d in range(2,35):
            for j in range(1,d):
                a=j+2
                B=d*(3 if p==3 else min(a,p-1))
                v=valuation(p**B+(p**d-1)*p**(a+2*d-2),p)
                assert v==2*d+j
                cases+=1
    print('All-prime free-class-two arithmetic selections:',cases)
    print('PASS')

if __name__=='__main__': check()
