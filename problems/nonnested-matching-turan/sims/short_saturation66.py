#!/usr/bin/env python3
"""Exact small-order upper/lower certificates for SNN_4; stdlib only.

A forbidden matching is a composition of k crossing blocks on 2k
ordered vertices. A deletion set must hit all these matchings. The
search below uses only integer masks and two valid lower bounds:
(1) top b coverage counts must sum to at least the number of unhit
patterns; (2) pairwise disjoint residual patterns need distinct deletions.
Branches on a smallest residual pattern partition all possibilities by
its first deleted edge in the indicated deterministic order.
"""
from itertools import combinations
from functools import lru_cache


def patterns(k):
    if k==0:
        yield ()
        return
    for a in range(1,k+1):
        for p in patterns(k-a):
            yield tuple((i,a+i) for i in range(a))+tuple((x+2*a,y+2*a) for x,y in p)


def check(n,k,b):
    E=list(combinations(range(1,n+1),2)); idx={e:i for i,e in enumerate(E)}
    P=[sum(1<<idx[S[i],S[j]] for i,j in p) for S in combinations(range(1,n+1),2*k) for p in patterns(k)]
    assert len(set(P))==len(P)
    Q=[sum(1<<j for j,p in enumerate(P) if p>>i&1) for i in range(len(E))]
    def bits(x):
        while x:
            y=x&-x;yield y.bit_length()-1;x-=y
    # Edges never used by a pattern need not be deleted.
    available=sum(1<<i for i,q in enumerate(Q) if q)
    visits=0
    @lru_cache(maxsize=500000)
    def search(unhit,avail,budget):
        nonlocal visits
        visits+=1
        if not unhit:return True
        if budget<=0:return False
        avail &= sum(1<<i for i in bits(avail) if Q[i]&unhit)
        cov={i:(Q[i]&unhit).bit_count() for i in bits(avail)}
        if sum(sorted(cov.values(),reverse=True)[:budget])<unhit.bit_count():return False
        # Any disjoint residual-pattern packing gives a lower bound.
        residual=[P[j]&avail for j in bits(unhit)]
        if 0 in residual:return False
        residual=sorted(set(residual),key=lambda p:(p.bit_count(),sum(cov[i] for i in bits(p)),p))
        used=0;pack=0
        for p in residual:
            if not used&p:
                used|=p;pack+=1
                if pack>budget:return False
        choices=sorted(bits(residual[0]),key=lambda i:(-cov[i],i))
        for i in choices:
            avail &= ~(1<<i)
            if search(unhit&~Q[i],avail,budget-1):return True
        return False
    ans=search((1<<len(P))-1,available,b)
    print(n,k,b,'exists',ans,'patterns',len(P),'nodes',visits,flush=True)
    return ans


def verify_lower(n, missing):
    E=set(combinations(range(1,n+1),2))-set(missing)
    for S in combinations(range(1,n+1),8):
        for p in patterns(4):
            assert not all((S[i],S[j]) in E for i,j in p)
    print('lower',n,len(E),flush=True)


if __name__=='__main__':
    assert not check(8,4,3)
    assert not check(9,4,7)
    assert not check(10,4,13)
    verify_lower(8,[(1,2),(1,3),(1,4),(1,5)])
    verify_lower(9,[(1,2),(1,3),(1,5),(1,6),(2,3),(2,5),(2,6),(3,5)])
    verify_lower(10,[(1,2),(1,3),(1,4),(1,5),(1,6),(1,7),(4,8),(5,10),(6,8),(6,9),(6,10),(8,9),(8,10),(9,10)])
