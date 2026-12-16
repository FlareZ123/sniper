#!/usr/bin/env python3
"""Exact local diagnostic for the saturated-pencil strategy, not an all-game search.
Run: python3 pencil_strategy_agent25.py
The analytic proof applies to arbitrary projective planes; this tests prime orders.
"""
from itertools import combinations
from random import Random


def plane(q):
    pts = [(1,a,b) for a in range(q) for b in range(q)]
    pts += [(0,1,b) for b in range(q)] + [(0,0,1)]
    lines = [frozenset(i for i,p in enumerate(pts)
                       if sum(a*b for a,b in zip(p,l)) % q == 0) for l in pts]
    pencils = [frozenset(j for j,l in enumerate(lines) if i in l) for i in range(len(pts))]
    assert all(len(s) == q+1 for s in lines+pencils)
    return lines,pencils


def check(q):
    lines,pencils = plane(q)
    V = len(lines)
    rng = Random(25+q)
    cases = arcs = 0

    def replies(P,L,i):
        # The indicated vertex is a point.
        assert i in P
        yield i, P-{i}, L-pencils[i]
        for m in pencils[i]:
            yield V+m, P-lines[m], L-{m}

    def one_more(P,L,x):
        nonlocal arcs
        assert x in P
        for _,PP,LL in replies(P,L,x):
            arcs += 1
            assert len(PP)+len(LL) <= len(P)+len(L)-2

    def connector(x,z,l):
        m, = pencils[x] & pencils[z]
        y, = lines[m] & lines[l]
        return y

    def singleton_property(P,L):
        for x in P:
            assert any(len(PP)+len(LL)==len(P)+len(L)-1
                       for _,PP,LL in replies(P,L,x))
        for l in L:
            # Select an incident point or the indicated line itself.
            assert (len(P-lines[l])+len(L-{l})==len(P)+len(L)-1 or
                    any(len(P-{x})+len(L-pencils[x])==len(P)+len(L)-1 for x in lines[l]))

    def verify(P,L,p):
        nonlocal cases,arcs
        L = frozenset(L)
        assert len(L)>=2 and p not in P and all((lines[l]-{p}) <= P for l in L)
        full = frozenset().union(*(lines[l] for l in L))-{p}
        E = P-full
        k = len(L)
        cases += 1
        l = min(L); x = min(lines[l]-{p})
        if k==2 and not E:
            # A line indication admits p, after which only points remain.
            assert L <= pencils[p]
            # For every point indication, selecting that point gives a singleton state.
            for i in P:
                singleton_property(P-{i},L-pencils[i])
            return
        z = min(E) if E else None
        for y,PP,LL in replies(P,L,x):
            arcs += 1
            if y==x:
                if k>=3:
                    verify(PP,LL,p)
                else:
                    other, = LL
                    one_more(PP,LL,connector(x,z,other))
            elif y==V+l:
                # Remaining lines are full and the rank bound is |PP|+1.
                assert len(PP)+int(bool(LL)) <= len(P)-1
            else:
                # Any transversal covers at least k points, and no undominated line.
                assert LL==L and len(P)-len(PP)>=k
                if len(P)-len(PP)>=k+1:
                    assert len(PP)+len(LL)<=len(P)-1
                elif k>=3:
                    one_more(PP,LL,min((lines[l]-{p}) & PP))
                else:
                    other, = L-{l}
                    hit, = lines[y-V] & lines[other]
                    assert z in PP
                    one_more(PP,LL,connector(hit,z,l))

    # All pencil subsets and all extra subsets for q=3. Random extra sets at higher q.
    for p in (range(V) if q==3 else range(min(V,5))):
        for k in range(2,q+2):
            opts=list(combinations(sorted(pencils[p]),k))
            if q>3 and len(opts)>20: opts=rng.sample(opts,20)
            for L in opts:
                full=frozenset().union(*(lines[l] for l in L))-{p}
                extra=sorted(set(range(V))-full-{p})
                if q==3:
                    extras=[frozenset(x for j,x in enumerate(extra) if (mask>>j)&1)
                            for mask in range(1<<len(extra))]
                else:
                    extras=[frozenset(),frozenset(extra)]
                    if extra:
                        extras += [frozenset([x]) for x in rng.sample(extra,min(len(extra),3))]
                        extras += [frozenset(x for x in extra if rng.randrange(2)) for _ in range(5)]
                for E in extras: verify(full|E,L,p)
    return cases,arcs


if __name__=='__main__':
    for q in (3,5,7,11):
        print(q,*check(q),'PASS')
