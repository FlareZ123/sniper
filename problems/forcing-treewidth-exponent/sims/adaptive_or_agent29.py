#!/usr/bin/env python3
"""Literal peeling and modular rank diagnostics; theorem is over Q."""
from itertools import combinations
from random import Random
from math import prod
P=1009
RNG=Random(291205)
def rank(rows,n):
    piv={}
    for row in rows:
        a=list(row)
        for i in range(n):
            if not a[i]: continue
            if i in piv:
                c=a[i]; a=[(x-c*y)%P for x,y in zip(a,piv[i])]
            else:
                c=pow(a[i],-1,P); piv[i]=[(x*c)%P for x in a]; break
    return len(piv)
def support(mask,n): return [i for i in range(n) if mask>>i&1]
def closure(rows,seed):
    while True:
        old=seed
        for row in rows:
            white=row&~seed
            if white and white&(white-1)==0: seed|=white
        if seed==old: return seed
def relation(mask,groups,n):
    out=[0]*n
    for group,h in groups:
        e=[i for i in group if mask>>i&1]
        if not e: continue
        assert len(e)>=h+1
        for i in e: out[i]=pow(prod(i-j for j in e if i!=j)%P,-1,P)
        for k in range(h): assert sum(out[i]*pow(i,k,P) for i in e)%P==0
    assert all(bool(x)==bool(mask>>i&1) for i,x in enumerate(out))
    return out
def basis_seeds(groups,n):
    h=sum(k for _,k in groups)
    for S in combinations(range(n),h):
        s=set(S)
        if all(len(s.intersection(g))==k for g,k in groups):
            yield sum(1<<i for i in S)
def random_support(groups):
    a=0
    for g,h in groups:
        if RNG.random()<.3: continue
        for i in RNG.sample(g,RNG.randint(h+1,len(g))): a|=1<<i
    return a
def random_tests(count=1400):
    witnessed=cleanup=extra=0
    for _ in range(count):
        sizes=[RNG.randint(2,5) for _ in range(RNG.randint(1,2))]
        groups=[]; n=0
        for size in sizes:
            groups.append((list(range(n,n+size)),RNG.randrange(size))); n+=size
        h=sum(k for _,k in groups)
        U=[random_support(groups) for _ in range(RNG.randint(0,n+2))]
        O=[random_support(groups) for _ in range(RNG.randint(1,n+2))]
        u=[relation(e,groups,n) for e in U]; o=[relation(e,groups,n) for e in O]
        base=rank(u,n); E=set()
        for S in basis_seeds(groups,n):
            C=closure(U,S)
            for i,e in enumerate(O):
                if e&~C==0:
                    assert rank(u+[o[i]],n)==base; E.add(i); witnessed+=1
            if closure(U+O,S)==(1<<n)-1:
                cleanup+=1; assert rank(u+o,n)>=n-h
        assert rank(u+[o[i] for i in E],n)==base
        assert rank(u+o,n)==rank(u+[o[i] for i in range(len(O)) if i not in E],n)
        if rank(u+o,n)==n-h: assert len(E)<=len(U)+len(O)-n+h
        pool=RNG.randrange(1<<n); poolset=support(pool,n); E2=set()
        for _ in range(8):
            s=sum(1<<i for i in poolset if RNG.random()<.6)
            C=closure(U,s); E2.update(i for i,e in enumerate(O) if e&~C==0)
        hp=sum(min(k,len(set(g).intersection(poolset))) for g,k in groups)
        assert rank(u+[o[i] for i in E2],n)-base<=len(poolset)-hp
        extra+=1
    return witnessed,cleanup,extra
def sharp():
    cases=0
    for h in range(1,5):
        for m in range(2,9):
            n=h-1+2*m; A=(1<<(h-1))-1
            pairs=[(1<<(h-1+2*i))|(1<<(h+2*i)) for i in range(m)]
            U=[A|p for p in pairs]; O=U[:]
            bridge=[A|(1<<(h+2*i))|(1<<(h+1+2*i)) for i in range(m-1)]
            assert len(U)+len(O)+len(bridge)==n-h+m
            for i,p in enumerate(pairs):
                s=A|(p&-p); C=closure(U,s)
                assert [j for j,e in enumerate(O) if not e&~C]==[i]
                assert all(e&~C for e in bridge)
                assert closure(U+O+bridge,s)==(1<<n)-1
            for S in combinations(range(n),h):
                C=closure(U,sum(1<<i for i in S))
                assert sum(not e&~C for e in O)<=1
            cases+=1
    return cases
if __name__=='__main__':
    w,c,e=random_tests(); s=sharp()
    print(f'PASS {w} literal early-trigger witnesses, {c} full basis-seed cleanups, {e} extra-seed pools, {s} sharp adaptive families')
