#!/usr/bin/env python3
"""Exact finite certificate for the all-slice integral rank theorem.

Enumerates the d=6,k=2 equality-deficit configurations without using the
analytic split-count/matching contradiction. All cell sets are integer masks.
The infinite extension is the restriction lemma in the accompanying proof.
"""
from functools import lru_cache
from itertools import combinations
from math import comb


def rows(d, k):
    return [sum(1 << i for i in s) for s in combinations(range(d), k)]


def rectangle(d, k, pos, neg):
    assert not pos & neg and pos | neg
    mask = 0
    for j, s in enumerate(rows(d, k)):
        if s & pos == pos and not s & neg:
            mask |= (pos | neg) << (j*d)
    return mask


def full(d, k):
    return (1 << (d*comb(d,k))) - 1


def explicit_five():
    # Two pairs {0,2}, {1,4}, singleton {3}; all but -3 are full.
    patterns = [(5,1),(5,4),(8,0),(13,8),(18,2),
                (18,16),(26,8),(31,5),(31,18)]
    used = 0
    for unsigned, pos in patterns:
        r = rectangle(5,2,pos,unsigned ^ pos)
        if (unsigned,pos)==(8,0):
            # -3 is used only on the four A/B cross rows, not AA or BB.
            r = sum(8 << (j*5) for j,s in enumerate(rows(5,2))
                    if (s & 5).bit_count()==1 and (s & 18).bit_count()==1)
        assert r and not used & r
        used |= r
    assert used == full(5,2)


def matchings(vertices):
    """All disjoint unordered pair sets, including the empty matching."""
    if not vertices:
        yield ()
        return
    i, *rest = vertices
    yield from matchings(rest)
    for j in rest:
        for tail in matchings([v for v in rest if v != j]):
            yield ((i,j),) + tail


def prove_six():
    d,k=6,2
    universe = (1 << d)-1
    target = full(d,k)
    def rect(p,n):
        return rectangle(d,k,p,n)
    # Independent exhaustive scalar checks for the deficit bounds.
    assert [12-h*(7-h) for h in range(1,6)] == [6,2,0,0,2]
    assert [b*comb(6-b,2) for b in range(1,5)] == [10,12,9,4]
    assert min((12-h*(7-h))+(12-(5-h)*(7-(5-h)))
               for h in range(1,5)) == 2
    assert 12-(4+4) == 4
    negpairs = [rect(0,(1<<i)|(1<<j)) for i,j in combinations(range(d),2)]
    # For every unmatched vertex, enumerate its one-star state and
    # every two-class split (the size-two class determines the other).
    states={}
    for i in range(d):
        bi=1<<i
        options=[(rect(bi,0),)]
        for a,b in combinations([j for j in range(d) if j!=i],2):
            small=(1<<a)|(1<<b)
            large=universe ^ (bi|small)
            options.append((rect(bi,large),rect(bi,small)))
        states[i]=options

    def add(used, rects):
        for r in rects:
            assert r
            if used & r:
                return None
            used |= r
        return used

    @lru_cache(None)
    def finish(used,n):
        if not n:
            return used == target
        if used == target:
            return False
        missing=target ^ used
        bit=missing & -missing
        for r in negpairs:
            if r & bit and not r & used and finish(used|r,n-1):
                return True
        return False

    nodes=leaves=0
    def visit(unmatched,used,n):
        nonlocal nodes,leaves
        nodes+=1
        if n>11:
            return False
        if not unmatched:
            leaves+=1
            return finish(used,11-n)
        i,*rest=unmatched
        for option in states[i]:
            u=add(used,option)
            if u is not None and visit(rest,u,n+len(option)):
                return True
        return False

    count=0
    for matching in matchings(list(range(d))):
        count+=1
        matched={i for pair in matching for i in pair}
        fixed=[]
        for i,j in matching:
            bi,bj=1<<i,1<<j
            fixed.extend((rect(bi|bj,universe^(bi|bj)),rect(bi,bj),rect(bj,bi)))
        used=add(0,fixed)
        if used is not None:
            assert not visit([i for i in range(d) if i not in matched],
                             used,len(fixed)), matching
    print(f"PASS: {count} double matchings, {nodes} positive search nodes,"
          f" {leaves} disjoint positive leaves, {finish.cache_info().currsize} negative completion states")


if __name__ == "__main__":
    explicit_five()
    prove_six()
