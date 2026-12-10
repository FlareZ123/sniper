#!/usr/bin/env python3
"""Exact straightening for sparse multipartite prisms.

Every perfect matching in the two-clique completion is rewritten as an
integer combination of perfect matchings of the sparse prism. The checker
verifies polynomial coefficient identities, not just ranks over a field.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb
import argparse


def partitions(n, lo=1):
    if n == 0:
        yield ()
    else:
        for a in range(lo, n + 1):
            for tail in partitions(n-a, a):
                yield (a,) + tail


def canonical(edges):
    sign = 1
    out = []
    for a, b in edges:
        if a > b:
            sign = -sign
            a, b = b, a
        out.append((a, b))
    return tuple(sorted(out)), sign


def perfect_matchings(vertices, allowed):
    if not vertices:
        yield ()
        return
    a, *rest = vertices
    for i, b in enumerate(rest):
        if allowed(a, b):
            for M in perfect_matchings(rest[:i]+rest[i+1:], allowed):
                yield ((a,b),)+M


@lru_cache(maxsize=None)
def coefficients(M):
    out = {0: 1}
    for a,b in M:
        nxt = {}
        for mask,c in out.items():
            nxt[mask | (1 << a)] = c
            nxt[mask | (1 << b)] = -c
        out = nxt
    return out


def prove(sizes):
    k = sum(sizes)
    color = [i for i,s in enumerate(sizes) for _ in range(s)] * 2
    side = lambda v: v // k
    vertical = lambda e: side(e[0]) != side(e[1]) and color[e[0]] == color[e[1]]
    bad = lambda e: side(e[0]) == side(e[1]) and color[e[0]] == color[e[1]]
    sparse = lambda e: vertical(e) or (side(e[0]) == side(e[1]) and color[e[0]] != color[e[1]])
    complete = lambda a,b: side(a) == side(b) or color[a] == color[b]

    @lru_cache(maxsize=None)
    def straighten(M):
        if all(map(sparse, M)):
            return ((M,1),)
        # Every vertical edge gives a smaller balanced color system.
        for e in M:
            if vertical(e):
                small = tuple(f for f in M if f != e)
                return tuple((canonical(N+(e,))[0],c) for N,c in straighten(small))
        # With no crossing edges, all vertices lie in internal pairs.
        assert all(side(a)==side(b) for a,b in M)
        cnt = Counter(color[v] for e in M for v in e if side(v)==0)
        cntB = Counter(color[v] for e in M for v in e if side(v)==1)
        assert cnt == cntB
        n = sum(cnt.values())
        assert n % 2 == 0
        dom = next((i for i,p in cnt.items() if 2*p > n), None)
        if dom is not None:
            e = next(e for e in M if side(e[0])==0 and color[e[0]]==color[e[1]]==dom)
            f = next(f for f in M if side(f[0])==1 and color[f[0]]==color[f[1]]==dom)
        else:
            e = next(e for e in M if bad(e))
            f = next(f for f in M if side(f[0])==side(e[0]) and all(color[v]!=color[e[0]] for v in f))
        a,b = e; c,d = f
        rest = tuple(g for g in M if g!=e and g!=f)
        result = Counter()
        for edges,sgn in [(((a,c),(b,d)),1),(((a,d),(b,c)),-1)]:
            N,eps = canonical(rest+edges)
            for Q,v in straighten(N):
                result[Q] += sgn*eps*v
        return tuple(sorted((Q,v) for Q,v in result.items() if v))

    matches=0; max_terms=0; max_abs=0; piv={}
    idx={sum(1<<j for j in I):i for i,I in enumerate(combinations(range(2*k),k))}
    for M in perfect_matchings(list(range(2*k)), complete):
        matches+=1
        expr=straighten(M)
        max_terms=max(max_terms,len(expr))
        max_abs=max(max_abs,max((abs(c) for _,c in expr),default=0))
        got=Counter()
        for Q,c in expr:
            assert all(map(sparse,Q))
            assert sorted(v for e in Q for v in e)==list(range(2*k))
            for mon,v in coefficients(Q).items():
                got[mon]+=c*v
        assert {mon:v for mon,v in got.items() if v}==coefficients(M),(sizes,M,expr)
        # Independent GF(2) diagnostic for the completion rank.
        row=sum(1<<idx[t] for t in coefficients(M))
        while row:
            lead=row.bit_length()-1
            if lead not in piv:
                piv[lead]=row; break
            row^=piv[lead]
    result=(matches,len(piv),comb(2*k,k)-comb(2*k,k-1),max_terms,max_abs)
    coefficients.cache_clear()
    return result


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-k',type=int,default=6)
    ap.add_argument('--sizes',type=int,nargs='+')
    args=ap.parse_args()
    cases=[tuple(args.sizes)] if args.sizes else [s for k in range(1,args.max_k+1) for s in partitions(k)]
    total=0
    for s in cases:
        matches,rank,full,terms,c=prove(s)
        total+=matches
        print(s,'matchings',matches,'rank2',rank,'full',full,'max_expr_terms',terms,'max_abs_coeff',c,flush=True)
    print('PASS',len(cases),'size partitions,',total,'exact polynomial identities')

if __name__=='__main__':main()
