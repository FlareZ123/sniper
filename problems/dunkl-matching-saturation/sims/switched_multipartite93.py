#!/usr/bin/env python3
"""Exact integral matching straightening for Seidel-switched complete multipartite graphs.

Enumerates paired capacities up to --max-n, checks every matching of the
co-bipartite completion for every positive grade at most the sparse minimum
degree, expands the recursive integral identities and compares coefficients.
Also compares an explicit vertex-cut formula to exhaustive graph connectivity.
Uses only the Python standard library. No finite test is a proof premise.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
import argparse
from multipartite_prism93 import canonical, coefficients


def capacity_vectors(n, lower=(0, 0)):
    """All multisets of nonzero ordered pairs of nonnegative capacities."""
    if n == 0:
        yield ()
        return
    for a in range(n + 1):
        for b in range(n-a+1):
            if a+b and (a,b) >= lower:
                for rest in capacity_vectors(n-a-b, (a,b)):
                    yield ((a,b),)+rest


def matching_generator(V, r, allowed):
    if r == 0:
        yield ()
        return
    if len(V) < 2*r:
        return
    a, *rest = V
    yield from matching_generator(rest, r, allowed)
    for i,b in enumerate(rest):
        if allowed(a,b):
            for M in matching_generator(rest[:i]+rest[i+1:], r-1, allowed):
                yield ((a,b),)+M


def cut_formula(capacities):
    n = sum(a+b for a,b in capacities)
    if n <= 1:
        return 0
    nu = sum(min(a,b) for a,b in capacities)
    cuts = [n-1]
    for i,(a,b) in enumerate(capacities):
        if a >= 2:
            cuts.append(n-a)
        if b >= 2:
            cuts.append(n-b)
        for j,(c,d) in enumerate(capacities):
            if i != j and a > 0 and d > 0:
                cuts.append(nu+max(0,b-a)+max(0,c-d))
    return min(cuts)


def check_instance(capacities):
    kind = [(s,i) for s in (0,1) for i,ab in enumerate(capacities) for _ in range(ab[s])]
    n = len(kind)
    V = tuple(range(n))
    side = lambda v: kind[v][0]
    color = lambda v: kind[v][1]
    vertical = lambda e: side(e[0]) != side(e[1]) and color(e[0]) == color(e[1])
    bad = lambda e: side(e[0]) == side(e[1]) and color(e[0]) == color(e[1])
    sparse = lambda e: vertical(e) or (side(e[0]) == side(e[1]) and color(e[0]) != color(e[1]))
    complete = lambda a,b: side(a) == side(b) or color(a) == color(b)
    min_deg = min(sum(sparse((a,b)) for b in V if a!=b) for a in V)
    adj = [sum(1<<b for b in V if a != b and sparse((a,b))) for a in V]
    # Vertex connectivity: enumerate all retained sets of size at least 2,
    # testing bitset graph reachability. Complete graph convention n-1.
    max_disconnected = 1
    for mask in range(1,1<<n):
        size = mask.bit_count()
        if size <= max_disconnected:
            continue
        reached = frontier = mask & -mask
        while frontier:
            bit = frontier & -frontier
            frontier ^= bit
            fresh = adj[bit.bit_length()-1] & mask & ~reached
            frontier |= fresh
            reached |= fresh
        if reached != mask:
            max_disconnected = size
    assert n-max_disconnected == cut_formula(capacities), (capacities, n-max_disconnected, cut_formula(capacities))

    cases = Counter()
    @lru_cache(maxsize=None)
    def straighten(active, M):
        r = len(M)
        if all(map(sparse, M)):
            cases['base'] += 1
            return ((M,1),)
        # Every vertical pair has exactly one neighbor at every remaining
        # vertex, preserving the degree hypothesis after deletion.
        for e in M:
            if vertical(e):
                cases['vertical'] += 1
                small = tuple(f for f in M if f != e)
                active2 = tuple(v for v in active if v not in e)
                assert all(sum(sparse((v,w)) for w in e) == 1 for v in active2)
                return tuple((canonical(N+(e,))[0],c) for N,c in straighten(active2,small))
        # Internal pairs and unmatched singletons are the blocks.
        assert all(side(a)==side(b) for a,b in M)
        e = next(e for e in M if bad(e))
        a,b = e
        s,i = kind[a]
        free = tuple(v for v in active if all(v not in f for f in M))
        clean = next((v for v in free if side(v)==s and color(v)!=i),None)
        pair = next((f for f in M if side(f[0])==s and all(color(v)!=i for v in f)),None)
        same_size = sum(side(v)==s for v in active)
        same_color = sum(kind[v]==(s,i) for v in active)
        same_pairs = sum(side(f[0])==s for f in M)
        opp_color = sum(kind[v]==(1-s,i) for v in active)
        assert same_size-same_color+opp_color >= r
        if clean is not None:
            cases['same_singleton'] += 1
            c = clean
            rest = tuple(f for f in M if f!=e)
            alternatives = [(((a,c),),1),(((b,c),),-1)]
        elif pair is not None:
            cases['same_pair'] += 1
            c,d = pair
            rest = tuple(f for f in M if f!=e and f!=pair)
            alternatives = [(((a,c),(b,d)),1),(((a,d),(b,c)),-1)]
        else:
            assert same_color > same_size-same_pairs
            assert opp_color > r-same_pairs
            clean = next((v for v in free if kind[v]==(1-s,i)),None)
            if clean is not None:
                cases['opposite_singleton'] += 1
                c = clean
                rest = tuple(f for f in M if f!=e)
                alternatives = [(((a,c),),1),(((b,c),),-1)]
            else:
                cases['opposite_pair'] += 1
                f = next(f for f in M if all(kind[v]==(1-s,i) for v in f))
                c,d = f
                rest = tuple(g for g in M if g!=e and g!=f)
                alternatives = [(((a,c),(b,d)),1),(((a,d),(b,c)),-1)]
        result = Counter()
        for edges,sgn in alternatives:
            N,eps = canonical(rest+edges)
            assert any(vertical(f) for f in N) or sum(map(bad,N)) < sum(map(bad,M))
            for Q,v in straighten(active,N):
                result[Q] += sgn*eps*v
        return tuple(sorted((Q,v) for Q,v in result.items() if v))

    nmatch = max_terms = max_abs = 0
    for r in range(1,min(min_deg,n//2)+1):
        for M in matching_generator(V,r,complete):
            nmatch+=1
            expr=straighten(V,M)
            max_terms=max(max_terms,len(expr))
            max_abs=max(max_abs,max((abs(c) for _,c in expr),default=0))
            got=Counter()
            for Q,c in expr:
                assert len(Q)==r and all(map(sparse,Q))
                assert len(set(v for e in Q for v in e))==2*r
                for mon,v in coefficients(Q).items():
                    got[mon]+=c*v
            assert {mon:v for mon,v in got.items() if v}==coefficients(M),(capacities,r,M,expr)
    coefficients.cache_clear()
    return nmatch,max_terms,max_abs,cases


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-n',type=int,default=8)
    args=ap.parse_args()
    nv=nm=mt=mc=0
    total_cases=Counter()
    for n in range(1,args.max_n+1):
        count=identities=0
        for capacities in capacity_vectors(n):
            # swapping A/B simultaneously is an isomorphism; keep one.
            if capacities > tuple(sorted((b,a) for a,b in capacities)):
                continue
            m,t,c,cases=check_instance(capacities)
            count+=1; identities+=m
            mt=max(mt,t); mc=max(mc,c); total_cases.update(cases)
        nv+=count; nm+=identities
        print('n',n,'capacity vectors',count,'identities',identities,flush=True)
    print('PASS',nv,'capacity vectors / exhaustive cut tests;',nm,'exact identities; max terms',mt,'max coefficient',mc,'branch counts',dict(total_cases),flush=True)

if __name__=='__main__':main()
