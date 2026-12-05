#!/usr/bin/env python3
"""Independent exact enumeration for isolate-marked universal clique padding.

Uses only stdlib. Enumerates literal induced connectivity, not transfer formulas,
then verifies every size and both the one-query and singleton-replacement rules.
"""
from collections import Counter
from itertools import combinations, product
from math import comb
from random import Random


def connected(mask, adj):
    if not mask:
        return False
    seen = mask & -mask
    todo = seen
    while todo:
        bit = todo & -todo
        todo ^= bit
        new = adj[bit.bit_length()-1] & mask & ~seen
        seen |= new
        todo |= new
    return seen == mask


def connected_masks(adj):
    ans = [[] for _ in range(len(adj)+1)]
    for mask in range(1, 1 << len(adj)):
        if connected(mask, adj):
            ans[mask.bit_count()].append(mask)
    return ans


def core_graphs(h):
    edges = list(combinations(range(h), 2))
    for code in range(1 << len(edges)):
        adj = [0]*h
        for i, (u, v) in enumerate(edges):
            if code >> i & 1:
                adj[u] |= 1 << v
                adj[v] |= 1 << u
        if connected((1 << h)-1, adj):
            yield adj


def pad(adj, L):
    h = len(adj)
    n = h+1+L
    clique = ((1 << n)-1)^((1 << (h+1))-1)
    return [a | clique for a in adj]+[clique]+[((1 << n)-1) ^ (1 << v) for v in range(h+1,n)]


def histograms(masks, labels, k):
    lm = [0]*k
    for v,a in enumerate(labels):
        lm[a] |= 1 << v
    return [Counter(tuple((mask & b).bit_count() for b in lm) for mask in group) for group in masks]


def counts(labels,k):
    return tuple(labels.count(a) for a in range(k))


def full_deck(c,s):
    out = Counter()
    for z in product(*(range(min(t,s)+1) for t in c)):
        if sum(z)==s:
            val=1
            for t,a in zip(c,z):
                val *= comb(t,a)
            if val:
                out[z]=val
    return out


def sums(deck,k):
    return tuple(sum(z[a]*w for z,w in deck.items()) for a in range(k))


def check(Hm,Gm,labels,h,L,k):
    n=h+1+L
    hd=histograms(Hm,labels[:h],k)
    gd=histograms(Gm,labels,k)
    T=counts(labels,k)
    t=counts(labels[:h+1],k)
    U=counts(labels[:h],k)
    C=comb(n-1,h)
    S=sums(gd[h+1],k)
    if C==h+1 and all(s%C==0 for s in S):
        u=tuple(s//C for s in S)
        a=max(range(k),key=u.__getitem__)
        assert u[a]>=h and all(u[j]<=1 for j in range(k) if j!=a)
        T1=tuple(z+(j==a) for j,z in enumerate(u))
    else:
        T1=tuple((s+C-1)//C for s in S)
    t1=tuple(C*q-s for q,s in zip(T1,S))
    assert C>=h+1 and (T1,t1)==(T,t)
    for s in range(2,n+1):
        rhs=full_deck(T,s)
        rhs.subtract(full_deck(t,s))
        if s<=h:
            rhs.update(hd[s])
        assert +rhs==gd[s] and all(x>=0 for x in rhs.values())
        expected=tuple((comb(n-1,s-1) if s<=n else 0)*a-(comb(h,s-1) if s<=h+1 else 0)*b+c for a,b,c in zip(T,t,sums(hd[s],k) if s<=h else (0,)*k))
        assert sums(gd[s],k)==expected
    simulated=gd[h].copy()
    simulated.subtract(full_deck(T,h));simulated.update(full_deck(t,h))
    assert +simulated==Counter({U:1})
    assert tuple(a-b for a,b in zip(t,U))==counts(labels[h:h+1],k)
    assert tuple(a-b for a,b in zip(T,t))==counts(labels[h+1:],k)


def main():
    rng=Random(601748)
    graphs=cases=queries=0
    for h in range(2,5):
        for H in core_graphs(h):
            graphs+=1
            Hm=connected_masks(H)
            for L in (1,2,3):
                Gm=connected_masks(pad(H,L))
                n=h+1+L
                for labels in product(range(2),repeat=n):
                    check(Hm,Gm,labels,h,L,2)
                    cases+=1;queries+=n-1
                for _ in range(32):
                    k=3 if _<16 else 5
                    labels=tuple(rng.randrange(k) for _ in range(n))
                    check(Hm,Gm,labels,h,L,k)
                    cases+=1;queries+=n-1
    # A varied set of dense/sparse 5--7 vertex cores and larger padding sizes.
    for h in (5,6,7):
        for _ in range(12):
            H=[0]*h
            for i in range(1,h):
                j=rng.randrange(i);H[i]|=1<<j;H[j]|=1<<i
            for i,j in combinations(range(h),2):
                if rng.randrange(3)==0:
                    H[i]|=1<<j;H[j]|=1<<i
            graphs+=1;Hm=connected_masks(H)
            L=1+rng.randrange(4);Gm=connected_masks(pad(H,L));n=h+1+L
            for _ in range(16):
                k=rng.choice((2,3,5));labels=tuple(rng.randrange(k) for _ in range(n))
                check(Hm,Gm,labels,h,L,k)
                cases+=1;queries+=n-1
    print(f'PASS {graphs} core graphs, {cases} labeled instances, {queries} all-size sum/multiset checks; one-query quotient and exact singleton replacement in every instance.')

if __name__=='__main__':
    main()
