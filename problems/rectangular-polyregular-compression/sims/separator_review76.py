#!/usr/bin/env python3
"""Independent small exact replay of A43's finite one-separator classifier."""
from itertools import product
from math import lcm
from collections import Counter
from random import Random


def matmul(a,b):
    n=len(a)
    return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(n))
                       for j in range(n)) for i in range(n))


def review(P,bs,es):
    n=len(P);c=len(bs)
    reach=[[i==j or P[i][j]>0 for j in range(n)] for i in range(n)]
    for k,i,j in product(range(n),repeat=3):
        reach[i][j]|=reach[i][k] and reach[k][j]
    ids=[i for i in range(n) if any(b[j] and reach[j][i] for b in bs for j in range(n))
         and any(e[j] and reach[i][j] for e in es for j in range(n))]
    if not ids: return 'zero',0
    groups=[];left=set(ids)
    while left:
        i=min(left);g={j for j in left if reach[i][j] and reach[j][i]}
        groups.append(g);left-=g
    p=1
    for g in groups:
        if len(g)>1 or P[next(iter(g))][next(iter(g))]>0:
            if any(sum(P[i][j] for j in g)!=1 for i in g):return 'exponential',0
            p=lcm(p,len(g))
    N=len(ids)
    P=tuple(tuple(P[i][j] for j in ids) for i in ids)
    bs=[tuple(b[i] for i in ids) for b in bs];es=[tuple(e[i] for i in ids) for e in es]
    powers=[tuple(tuple(int(i==j) for j in range(N)) for i in range(N))]
    for _ in range(8*N+8*p):powers.append(matmul(powers[-1],P))
    H=[tuple(tuple(sum(b[i]*q[i][j]*e[j] for i in range(N) for j in range(N))
                   for e in es) for b in bs) for q in powers]
    # Every residue polynomial has zero Nth difference from N onward.
    checked=0
    from math import comb
    for d in range(N,4*N+4*p):
        for s,t in product(range(c),repeat=2):
            assert sum((-1)**(N-j)*comb(N,j)*H[d+j*p][s][t] for j in range(N+1))==0
            checked+=1
    periodic=all(H[d+p]==H[d] for d in range(N,2*N))
    assert periodic==all(H[d+p]==H[d] for d in range(N,len(H)-p))
    if not periodic:return 'drift',checked
    G={d%p:H[d] for d in range(N,N+p)}
    bi=all(H[0][s][t]==H[0][t][s] for s,t in product(range(c),repeat=2)) and \
       all(G[r][s][t]==G[-r%p][t][s] for r in G for s,t in product(range(c),repeat=2))
    if not bi:return 'nonreciprocal',checked
    rect=all(H[d][s][t]>=G[d%p][s][t] for d in range(N) for s,t in product(range(c),repeat=2))
    cfp=all(H[d]==G[d%p] for d in range(N))
    return 'cfp' if cfp else 'rect-only' if rect else 'bi-only',checked


def main():
    counts=Counter();checks=0
    for entries in product(range(3),repeat=4):
        P=(entries[:2],entries[2:])
        for b,e in product(product(range(2),repeat=2),repeat=2):
            status,n=review(P,[b],[e]);counts[status]+=1;checks+=n
    rng=Random(76)
    for _ in range(600):
        n=rng.randrange(1,5)
        P=tuple(tuple(rng.randrange(2) for _ in range(n)) for _ in range(n))
        bs=[tuple(rng.randrange(2) for _ in range(n)) for _ in range(2)]
        es=[tuple(rng.randrange(2) for _ in range(n)) for _ in range(2)]
        status,n=review(P,bs,es);counts[status]+=1;checks+=n
    print(dict(sorted(counts.items())))
    print(f'PASS: {sum(counts.values())} presentations; {checks} exact finite differences and recurrence-window checks')

if __name__=='__main__':main()
