#!/usr/bin/env python3
"""Finite diagnostics for the signed polynomial/odd-clique matching theorems.
No finite computation is used as a premise of the all-order proofs.
"""
from itertools import product, combinations
from bisect import bisect_left
from functools import lru_cache
import random


def keys_quad(d, L):
    pts = list(product(range(L), repeat=3))
    signs = [1, -1, 1, -1] + [1] * (d-4)
    keys = [[(signs[i]*(i*i*x+i*y+z), 2*i*x+y, x)
             for x,y,z in pts] for i in range(d)]
    return pts, keys


def keys_cubic(d, L):
    pts = list(product(range(L), repeat=4))
    signs = [1, -1, 1, -1] + [1] * (d-5)
    keys = [pts] + [[(signs[i]*(i**3*w+i*i*x+i*y+z), -3*i*w-x, -y, -z, -w)
                     for w,x,y,z in pts] for i in range(d-1)]
    return pts, keys


def keys_four(L):
    pts=list(product(range(L), repeat=4))
    signs=[(1,1,1,1),(1,-1,-1,1),(-1,1,-1,1),(-1,-1,1,-1)]
    keys=[ [tuple(s*v for s,v in zip(row,p)) for p in pts] for row in signs ]
    return pts,keys


def ranks(keys):
    n=len(keys[0]); out=[]
    for key in keys:
        assert len(set(key)) == n
        rank=[0]*n
        for i,j in enumerate(sorted(range(n), key=key.__getitem__)):
            rank[j]=i
        out.append(rank)
    return out


def longest_chain(rs, inds):
    n=len(rs[0]); xs=sorted(range(n),key=rs[inds[0]].__getitem__)
    if len(inds)==2:
        tails=[]
        for x in xs:
            y=rs[inds[1]][x]; j=bisect_left(tails,y)
            if j==len(tails): tails.append(y)
            else: tails[j]=y
        return len(tails)
    dp=[]
    for i,x in enumerate(xs):
        best=0
        for j,y in enumerate(xs[:i]):
            if all(rs[k][y]<rs[k][x] for k in inds[1:]): best=max(best,dp[j])
        dp.append(best+1)
    return max(dp)


def spans(keys, inds):
    return 1+sum(max(k[0] for k in keys[i])-min(k[0] for k in keys[i]) for i in inds)


def antichain(rs):
    n=len(rs[0])
    xs=sorted(range(n),key=rs[0].__getitem__)
    for i,x in enumerate(xs):
        for y in xs[i+1:]:
            assert any(r[x]>r[y] for r in rs[1:])
    return n*(n-1)//2


def check_graph(d, mask):
    pairs=list(combinations(range(d),2)); adj=[0]*d
    for k,(i,j) in enumerate(pairs):
        if mask>>k&1: adj[i]|=1<<j; adj[j]|=1<<i
    if any(not((adj[i]>>j&1) or (adj[i]>>k&1) or (adj[j]>>k&1))
           for i,j,k in combinations(range(d),3)): return False
    @lru_cache(None)
    def match(S):
        if not S:return 0
        bit=S&-S;i=bit.bit_length()-1;T=S^bit
        best=match(T)
        cand=T&adj[i]
        while cand:
            b=cand&-cand;cand^=b
            best=max(best,1+match(T^b))
        return best
    m=match((1<<d)-1)
    assert m>=(d-1)//2
    if d%2==0 and m<d//2:
        a=(1<<0)|adj[0];b=((1<<d)-1)^a
        assert a.bit_count()%2==b.bit_count()%2==1
        for i in range(d):
            assert adj[i]==((a if a>>i&1 else b)^(1<<i))
    return True


def main():
    counts={'antichain_pairs':0,'quadratic_pair_chains':0,'cubic_special_pairs':0,
            'cubic_other_triples':0,'four_special_pairs_and_triples':0,'matching_graphs':0}
    for d in range(4,13):
        for L in range(2,7):
            pts,ks=keys_quad(d,L);rs=ranks(ks)
            counts['antichain_pairs']+=antichain(rs)
            for i,j in combinations(range(d),2):
                assert longest_chain(rs,(i,j))<=spans(ks,(i,j))
                counts['quadratic_pair_chains']+=1
    for d in range(5,10):
        for L in range(2,5):
            pts,ks=keys_cubic(d,L);rs=ranks(ks)
            counts['antichain_pairs']+=antichain(rs)
            for i in range(1,d):
                assert longest_chain(rs,(0,i))<=spans(ks,(0,i))
                counts['cubic_special_pairs']+=1
            for I in combinations(range(1,d),3):
                assert longest_chain(rs,I)<=spans(ks,I)
                counts['cubic_other_triples']+=1
    for L in range(2,5):
        pts,ks=keys_four(L);rs=ranks(ks)
        counts['antichain_pairs']+=antichain(rs)
        for I in [(i,3) for i in range(3)]+[(0,1,2)]:
            assert longest_chain(rs,I)<=L
            counts['four_special_pairs_and_triples']+=1
    for d in [3,4,5,6]:
        for mask in range(1<<(d*(d-1)//2)):
            counts['matching_graphs']+=check_graph(d,mask)
    rng=random.Random(37)
    for d in [7,8,10]:
        for _ in range(1000):
            mask=sum((rng.random()<.85)<<i for i in range(d*(d-1)//2))
            counts['matching_graphs']+=check_graph(d,mask)
    print('PASS', counts)

if __name__=='__main__':main()
