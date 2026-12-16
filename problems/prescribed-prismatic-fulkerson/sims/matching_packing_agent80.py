#!/usr/bin/env python3
"""Finite diagnostics: near-perfect matching overlap and packing certificates."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations
from math import prod
from marked_overlap_agent80 import edge, components, matchings, gap


def perfect_matchings(vs):
    if not vs:
        yield ()
        return
    a, *tail = vs
    for b in tail:
        for p in perfect_matchings([v for v in tail if v != b]):
            yield ((a, b),) + p


def matching_count(m, k):
    return prod(range(m-1, m-2*k, -2))


def candidates(m, k, q):
    red = [(i, i+1) for i in range(m-1)]
    rs = {frozenset(sum(p, ())): p for p in matchings(red, k)}
    out = []
    for sub in combinations(q, k):
        v = frozenset(sum(sub, ()))
        p = rs.get(v)
        if p and len(components(v, set(p) | set(sub))[0]) == 1:
            out.append((p, tuple(sorted(sub)), v))
    return out


def pack_size(vs):
    def go(i, used):
        if i == len(vs):
            return 0
        s = go(i+1, used)
        if not (used & vs[i]):
            s = max(s, 1 + go(i+1, used | vs[i]))
        return s
    return go(0, frozenset())


def literal(m, k):
    rs = m-1
    occ, pair = Counter(), Counter()
    count, y, pack, certs = 0, 0, Counter(), 0
    for q in perfect_matchings(list(range(m))):
        cs = candidates(m, k, q)
        supports = [v for _, _, v in cs]
        count += len(cs)
        overlaps = sum(bool(a & b) for a,b in combinations(supports, 2)) * 2
        y += overlaps
        z = len(cs)
        p = pack_size(supports)
        pack[p] += 1
        assert p*(z+overlaps) >= z*z
        for a,b,v in cs:
            occ[(a,b)] += 1
        for (a,b,u),(c,d,v) in combinations(cs, 2):
            if not u & v:
                pair[tuple(sorted(((a,b),(c,d))))] += 1
        # All one-pair switches affect at most two packed supports.
        for i,j in combinations(range(len(q)), 2):
            a,b = q[i]
            c,d = q[j]
            for e,f in [((a,c),(b,d)),((a,d),(b,c))]:
                qq = tuple(sorted([q[t] for t in range(len(q)) if t not in (i,j)]
                                  + [edge(*e),edge(*f)]))
                pp = pack_size([v for _,_,v in candidates(m,k,qq)])
                assert abs(pp-p) <= 2
                certs += 1
    total = matching_count(m,m//2)
    assert sum(pack.values()) == total
    assert all(v*matching_count(m,k) == total for v in occ.values())
    assert all(v*matching_count(m,2*k) == total for v in pair.values())
    print('matching model',m,k,'mean',F(count,total),'EY',F(y,total),'packing',dict(sorted(pack.items())))
    return len(occ), len(pair), certs, F(y,total)


def patterns(k,m):
    L=2*k
    red = {edge(i,(i+1)%L) for i in range(0,L,2)}
    blue = {edge(i,(i+1)%L) for i in range(1,L,2)}
    codes=set()
    bound=F(0)
    count=0
    a=F(m-1,m)
    # The second cycle's common vertices must be a union of whole blue pairs.
    for s in range(1,k+1):
        for b1 in combinations(sorted(blue),s):
            for b2 in combinations(sorted(blue),s):
                for perm in permutations(b2):
                    for mask in range(1<<s):
                        ident={}
                        for t,((u,v),(x,y)) in enumerate(zip(b1,perm)):
                            if (mask>>t)&1:
                                x,y=y,x
                            ident[u]=x
                            ident[v]=y
                        inv={j:i for i,j in ident.items()}
                        sec=[inv.get(j,L+j) for j in range(L)]
                        r2={edge(sec[i],sec[j]) for i,j in red}
                        b2q={edge(sec[i],sec[j]) for i,j in blue}
                        rr,bb=red&r2,blue&b2q
                        if rr==red and bb==blue:
                            continue
                        q=2*s
                        er=len(rr)
                        assert len(bb)==s
                        gs,adj=components(set(ident),rr|bb)
                        d=len(gs)
                        assert d==s-er>=1
                        fac=F(1)
                        code=[]
                        for g in gs:
                            ell=len(g)
                            assert ell%2==0
                            assert sum(i in g for i,j in bb)==ell//2
                            assert sum(i in g for i,j in rr)==ell//2-1
                            starts=[i for i in g if (i-1)%L not in adj[i]]
                            assert len(starts)==1
                            i=starts[0];j=ident[i]
                            step=1 if ident[(i+1)%L]==(j+1)%L else -1
                            assert all(ident[(i+h)%L]==(j+step*h)%L for h in range(ell))
                            code.append((i,j,step,ell))
                            fac *= (2*a)**(-ell//2-1)
                        code=tuple(sorted(code))
                        assert code not in codes
                        codes.add(code)
                        assert F(2*(m-1))**(-q+er)*m**s == fac/m**d
                        count+=1
                        vertices=set(range(L))|set(sec)
                        cr,_=components(vertices,red|r2)
                        v=2*L-q
                        if len(cr)!=v-(L-er) or v>m:
                            continue
                        bound+=F((2*(m-1))**len(cr), matching_count(m,2*k-s))
    return count,bound/L**2


if __name__=='__main__':
    nc=np=ns=nt=0
    for m,k in [(8,2),(10,2),(10,3)]:
        c,p,s,y=literal(m,k)
        t,b=patterns(k,m)
        assert y<=b
        nc+=c;np+=p;ns+=s;nt+=t
    t,_=patterns(4,16)
    nt+=t
    print('PASS',nc,'occurrences,',np,'disjoint pairs,',ns,'two-pair switches,',nt,'overlap patterns')
