#!/usr/bin/env python3
"""Finite diagnostics of the new binary residue proof, not a proof by sampling."""
from itertools import product
from functools import reduce
from random import Random
from check_repeated_simple_tags27 import null_basis, span
from check_binary_pairing27 import bitrank

rng=Random(2703)


def insert(basis, x):
    while x:
        i=x.bit_length()-1
        if i in basis: x ^= basis[i]
        else: basis[i]=x; return True
    return False


def random_space(dim, rank):
    b={}
    while len(b)<rank: insert(b,rng.getrandbits(dim))
    return list(b.values())


def radical(d,w,S):
    """Largest graded quotient with prescribed first layer and omega=0."""
    n=2**d
    rels=null_basis(S,d*w)
    ideal={}
    for i in range(w): insert(ideal,1<<(i*n+n-1))
    for rel in rels:
        terms=[(i,x) for i in range(w) for x in range(d) if rel>>(i*d+x)&1]
        for mon in range(n):
            v=0
            for i,x in terms:
                if not mon>>x&1: v ^= 1<<(i*n+(mon|1<<x))
            insert(ideal,v)
    return n*w-len(ideal)-w


def embed(s,q,d,w):
    mask=(1<<q)-1
    return sum(((s>>(i*q))&mask)<<(i*d) for i in range(w))


def eval_rank(S,q,w,Y):
    rows=[]
    for y in Y:
        for x in range(q):
            rows.append(sum((sum((s>>(i*q+x))&1 for i in range(w) if y>>i&1)%2)<<k for k,s in enumerate(S)))
    return bitrank(rows)


def count_inj(S,q,w,alpha):
    mask=(1<<q)-1
    return sum(bitrank(((alpha^s)>>(i*q))&mask for i in range(w))==w for s in span(S))


def has_pair(S,q,w,l):
    if l==1: return any(eval_rank(S,q,w,[y])==len(S) for y in range(1,1<<w))
    return any(eval_rank(S,q,w,[y,z])==len(S) for y in range(1,1<<w) for z in range(y+1,1<<w))


def test_random_modules(trials=4500):
    count=[0,0]; max_gap=[-9999,-9999]; configs=set()
    for _ in range(trials):
        d=rng.randrange(3,8); j=rng.randrange(3,d+1)
        a=rng.randrange(1,j); w=j-a; q=d-a
        if w<1: continue
        m=rng.randrange(1,min(w,a)+1); h=rng.randrange(1,m+1)
        B=random_space(m,h)
        if reduce(int.__or__,B,0)!=(1<<m)-1: continue
        L=[sum(1<<(i*d+q+i) for i in range(m) if b>>i&1) for b in B]
        e0=rng.randrange(0,min(2*q,q*w,13)+1)
        SR=random_space(q*w,e0)
        alpha=sum(1<<(i*q+i) for i in range(w))
        N0=count_inj(SR,q,w,alpha)
        if not N0: continue
        l=1 if N0%2 else 2 if N0%4==2 else 0
        if not l or not has_pair(SR,q,w,l): continue
        outside=sum(((1<<d)-(1<<q))<<(i*d) for i in range(w))
        S=L+[embed(s,q,d,w)^(rng.getrandbits(d*w)&outside) for s in SR]
        D=radical(d,w,S)
        Q=2**(d-j+2)+j-4
        bound=(l-1)*2**d+Q+h
        assert D<=bound,(d,j,w,h,m,l,e0,D,bound)
        count[l-1]+=1; max_gap[l-1]=max(max_gap[l-1],D-bound)
        configs.add((d,j,w,h,m,l))
    assert all(count)
    print('random graded-module checks l=1,l=2:',count,'max excess:',max_gap,'configs:',len(configs))


def test_diagonal_plus_one(trials=2500):
    count=0
    for _ in range(trials):
        d=rng.randrange(2,8); w=rng.randrange(1,7); m=rng.randrange(1,min(d,w)+1)
        h=rng.randrange(0,m+1)
        B=random_space(m,h)
        S=[sum(1<<(i*d+i) for i in range(m) if b>>i&1) for b in B]
        x=rng.getrandbits(d*w)
        if bitrank(S+[x])>h:S.append(x)
        D=radical(d,w,S)
        assert D<=len(S)+1,(d,w,m,S,D)
        count+=1
    print('diagonal-plus-one radical checks:',count)


def partitions(n,lo=1):
    if n==0: yield ()
    else:
        for x in range(lo,n+1):
            for tail in partitions(n-x,x): yield (x,)+tail


def test_primary_optimization():
    count=0
    for u in range(0,12):
        for sizes in partitions(u):
            options=[]
            for s in sizes:
                options.append([(delta,s//delta,e) for delta in range(1,s+1) if s%delta==0
                                for e in range(1+int(delta==1)+1) if e<=1 and (not e or delta==1)])
            for factors in product(*options):
                R0=sum(delta for delta,_,_ in factors)
                t=sum(e for _,_,e in factors)
                ex=u-R0
                D=sum(delta*(2**(m+e)-1)-e for delta,m,e in factors)
                assert D<=R0+t+4*(2**ex-1),(factors,D)
                count+=1
    print('primary-factor optimization checks:',count)

if __name__=='__main__':
    test_random_modules()
    test_diagonal_plus_one()
    test_primary_optimization()
