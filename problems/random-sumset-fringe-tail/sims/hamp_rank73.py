#!/usr/bin/env python3
"""Independent exact finite diagnostics for the all-rank proof.
No sampling is used for model classification. Integer rank is exact.
"""
from collections import defaultdict, Counter
from itertools import combinations, combinations_with_replacement
from math import gcd, comb
from functools import reduce


def rank(rows):
    pivots = {}
    for row in rows:
        row = list(row)
        for p, v in sorted(pivots.items()):
            c = row[p]
            if c:
                row = [v[p]*x-c*y for x,y in zip(row,v)]
                g = reduce(gcd, row, 0)
                if g: row = [x//g for x in row]
        if any(row):
            p = next(i for i,x in enumerate(row) if x)
            g = reduce(gcd, row, 0)
            pivots[p] = [x//g for x in row]
    return len(pivots)


def loss_rank(A):
    s = len(A)
    groups = defaultdict(list)
    for i,j in combinations(range(s),2):
        groups[A[j]-A[i]].append((i,j))
    rows = []
    for pairs in groups.values():
        i,j = pairs[0]
        for k,l in pairs[1:]:
            v = [0]*s
            v[j]+=1; v[i]-=1; v[l]-=1; v[k]+=1
            rows.append(v)
    return comb(s,2)-len(groups),rank(rows)


def unit(d,i,sign=1):
    return tuple(sign*int(j==i) for j in range(d))


def symmetric(q,free=0):
    d=q+free
    return [unit(d,i,s) for i in range(q) for s in (-1,1)] + [unit(d,i) for i in range(q,d)]


def ap_model(free=0):
    d=1+free
    return [unit(d,0,-1), (0,)*d, unit(d,0)] + [unit(d,i) for i in range(1,d)]


def gap_model(q,free=0):
    # group centers g_0=0, g_i=e_i; common gap e_(q+free-1)
    d=q+free
    out=[]
    for i in range(q+free):
        g=(0,)*d if i==0 else unit(d,i-1)
        out.append(g)
        if i<q: out.append(tuple(x+y for x,y in zip(g,unit(d,d-1))))
    return out


def representations(A):
    """For every new vector v=a+b-c, collect all distinct summand points."""
    old=set(A)
    summands=defaultdict(set)
    for a,b in combinations_with_replacement(A,2):
        for c in A:
            v=tuple(x+y-z for x,y,z in zip(a,b,c))
            if v not in old:
                summands[v].update((a,b))
    return summands


def loss_vectors(A):
    d=set()
    for a,b in combinations(A,2):
        v=tuple(x-y for x,y in zip(a,b)); w=tuple(-x for x in v)
        assert any(v)
        d.add(min(v,w))
    return comb(len(A),2)-len(d)


def affine_join(blocks):
    # Pad blocks to disjoint coordinate directions and give each block a unique group coordinate.
    lengths=[len(b[0]) for b in blocks]
    offset=0
    out=[]
    d=sum(lengths)+len(blocks)
    for i,B in enumerate(blocks):
        for p in B:
            q=[0]*d
            q[offset:offset+lengths[i]]=p
            q[sum(lengths)+i]=1
            out.append(tuple(q))
        offset+=lengths[i]
    assert loss_vectors(out)==sum(map(loss_vectors,blocks))
    return out


def project(A,base=11):
    """All coordinates in [-1,3] here. Base 11 preserves pair-difference equalities."""
    vals=[sum(x*base**i for i,x in enumerate(a)) for a in A]
    m=min(vals)
    assert len(set(vals))==len(A)
    return sorted(x-m for x in vals)


def run():
    # Exhaustive triple representations in all displayed model instances.
    total=0
    for q in range(2,9):
        for free in range(5):
            A=symmetric(q,free)
            rep=representations(A)
            exceptional={unit(q+free,i,-1) for i in range(q,q+free)}
            assert all(len(s)==2*q if v in exceptional else len(s)<=3 for v,s in rep.items())
            assert exceptional<=rep.keys()
            assert loss_vectors(A)==q*(q-1)
            # Exact integer model rank, not numerical approximation.
            assert loss_rank(project(A))==(q*(q-1),q-1)
            total+=len(rep)
    for free in range(5):
        rep=representations(ap_model(free))
        assert max(map(len,rep.values()))<=3
        total+=len(rep)
        rep=representations(gap_model(3,free))
        assert max(map(len,rep.values()))<=4
        total+=len(rep)
    # Literal counterexample-bin and positive-bin model realizations.
    P4=[(0,),(1,),(2,),(3,)]
    P3=[(0,),(1,),(2,)]
    for r in range(3,9):
        t=r*(r+1)+1; s=t+1
        center=symmetric(r+1,s-2*r-2)
        assert loss_vectors(center)==r*(r+1)
        assert comb(s,2)-loss_vectors(center)==comb(t,2)+1
        blocks=[symmetric(r)]+[symmetric(2)]*(r-2)+[P4]
        blocks += [[(0,)]]*(s-sum(map(len,blocks)))
        right=affine_join(blocks)
        assert len(right)==s and loss_vectors(right)==r*(r+1)-1
        assert comb(s,2)-loss_vectors(right)==comb(t,2)+2
        t+=1; s+=1
        blocks=[symmetric(r+1),P3]
        blocks += [[(0,)]]*(s-sum(map(len,blocks)))
        middle=affine_join(blocks)
        assert len(middle)==s and loss_vectors(middle)==r*(r+1)+1
        assert comb(s,2)-loss_vectors(middle)==comb(t,2)+1
    # Exhaust normalized subsets of [0,13], all sizes. Verify exact rank/loss,
    # the sharp bound, and the forbidden near-maximal loss for rank >= 3.
    hist=Counter()
    for mask in range(1<<13):
        A=[0]+[i+1 for i in range(13) if mask>>i&1]
        L,r=loss_rank(A)
        assert L<=r*(r+1),(A,L,r)
        assert r<3 or L!=r*(r+1)-1,(A,L,r)
        hist[r,L]+=1
    print('Exact model representations:',total)
    print('Normalized subsets:',sum(hist.values()),'rank-loss classes:',len(hist))
    print('All-rank bound / gap / bin constructions: PASS (finite diagnostics only)')

if __name__=='__main__': run()
