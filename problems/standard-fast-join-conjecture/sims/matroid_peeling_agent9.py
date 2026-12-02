#!/usr/bin/env python3
"""Finite diagnostics for the one-round matrix/matroid characterization."""
from itertools import product
import random


def transpose(rows, n):
    return [sum(1 << i for i,r in enumerate(rows) if r >> j & 1) for j in range(n)]


def peeling(rows, n):
    """Independent masks by literal parallel peeling, and whether every success is instant."""
    independent=[True]+[False]*((1<<n)-1)
    fast=True
    for w in range(1,1<<n):
        x=w
        rounds=0
        while x:
            targets=0
            for row in rows:
                z=x&row
                if z and not z&(z-1):targets|=z
            if not targets:break
            x^=targets
            rounds+=1
        if not x:
            independent[w]=True
            if rounds>1:fast=False
    return independent,fast


def rank_table(ind):
    """Rank of a hereditary family, whether or not it is a matroid."""
    rank=[0]*len(ind)
    for w in range(1,len(ind)):
        if ind[w]:rank[w]=w.bit_count();continue
        x=w
        while x:
            z=x&-x;x^=z
            rank[w]=max(rank[w],rank[w^z])
    return rank


def is_matroid(ind,rank):
    # Rank submodularity is equivalent to the local diminishing returns inequalities.
    full=len(ind)-1
    for w in range(len(ind)):
        u=full^w
        x=u
        while x:
            p=x&-x;x^=p
            y=x
            while y:
                q=y&-y;y^=q
                if rank[w|p]+rank[w|q]<rank[w]+rank[w|p|q]:return False
    return True


def flats_of(rank):
    full=len(rank)-1
    flats=[]
    for w in range(len(rank)):
        x=full^w
        flat=True
        while x:
            z=x&-x;x^=z
            if rank[w|z]==rank[w]:flat=False;break
        if flat:flats.append(w)
    return flats


def matrix_certificate(rows,n,ind):
    # One-sided characterization using independent ranks, flats, and hyperplanes.
    rank=rank_table(ind)
    if not is_matroid(ind,rank):return False,False
    flats=flats_of(rank)
    full=(1<<n)-1
    zero_sets={full^r for r in rows}
    hyp={w for w in flats if rank[w]==rank[full]-1}
    one=zero_sets.issubset(flats) and hyp.issubset(zero_sets)
    if not one or 0 in rows or not all(transpose(rows,n)):return one,False
    modular=all(rank[x]+rank[y]==rank[x&y]+rank[x|y] for x in flats for y in flats)
    return one,zero_sets==hyp and modular


def check(rows,n):
    ind,fast=peeling(rows,n)
    other,fast2=peeling(transpose(rows,n),len(rows))
    one,two=matrix_certificate(rows,n,ind)
    assert one==fast,(rows,n,ind,fast,one)
    if 0 not in rows and all(transpose(rows,n)):
        assert two==(fast and fast2),(rows,n,fast,fast2,two)
    return fast,fast2


def pg(q,d):
    """Projective representatives over prime q, nonorthogonality rows."""
    points=[v for v in product(range(q),repeat=d) if any(v) and next(x for x in v if x)==1]
    return [sum((1<<j) for j,v in enumerate(points) if sum(a*b for a,b in zip(u,v))%q) for u in points]


def rank2(m):
    return [((1<<m)-1)^(1<<i) for i in range(m)]


def main():
    total=fast1=both=0
    for m in range(1,5):
        for n in range(1,5):
            for rows in product(range(1<<n),repeat=m):
                f,g=check(rows,n);total+=1;fast1+=f;both+=f and g
    print('all matrices up to 4x4',total,'one-sided',fast1,'two-sided',both,flush=True)
    rng=random.Random(921950)
    for i in range(2500):
        m=rng.randrange(1,9);n=rng.randrange(1,9)
        check([rng.randrange(1<<n) for _ in range(m)],n)
    print('random 2500 matrices up to 8x8 PASS',flush=True)
    for q,d in [(2,2),(2,3),(3,2),(5,2),(7,2),(3,3)]:
        rows=pg(q,d);n=len(rows)
        f,g=check(rows,n);assert f and g
        print('PG',q,d,'points',n,'PASS',flush=True)
    for m in range(2,12):assert check(rank2(m),m)==(True,True)
    print('rank-two U(2,m), m=2..11 PASS',flush=True)


if __name__=='__main__':main()
