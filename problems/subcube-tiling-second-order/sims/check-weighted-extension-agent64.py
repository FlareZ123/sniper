#!/usr/bin/env python3
"""Exact rational diagnostics for weighted padding, initial cap and trim/add.
The tested identities are finite; the entropy/rate theorem is analytic.
"""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb, factorial, prod


def data():
    n = 6
    # Distinct labelled copies, including one parallel edge within type 0.
    types = [
        [(e, F(1 + (a + 2*b) % 4, 3))
         for e in combinations(range(n), 2) for a,b in [e]] + [((0,1), F(2,7))],
        [(tuple(sorted(((v+i)%n for i in range(3)))), F(v+2,5)) for v in range(n)],
    ]
    return n, types


def base_matchings(n, types):
    ks = [len(e[0][0]) for e in types]
    labels = [(i,j,vertices,w) for i,edges in enumerate(types) for j,(vertices,w) in enumerate(edges)]
    inc = [[(i,j,mask,w) for i,j,vertices,w in labels
            for mask in [sum(1<<v for v in vertices)] if v in vertices]
           for v in range(n)]
    weights = {(i,j):w for i,j,_,w in labels}
    masks = {(i,j):sum(1<<v for v in vertices) for i,j,vertices,w in labels}
    @lru_cache(None)
    def go(mask):
        if not mask:
            return (frozenset(),)
        v = (mask & -mask).bit_length()-1
        out = list(go(mask ^ (1<<v)))
        for i,j,e,w in inc[v]:
            if e & mask == e:
                out += [M | {(i,j)} for M in go(mask ^ e)]
        return tuple(out)
    by = defaultdict(list)
    for M in go((1<<n)-1):
        m = tuple(sum(e[0]==i for e in M) for i in range(len(types)))
        by[m].append(M)
    assert sum(map(len,by.values())) == len(set().union(*map(set,by.values())))
    return ks, weights, masks, by


def weighted_padding(n,types,profile,base,ks):
    R = max(ks)+1
    s = n - sum(k*m for k,m in zip(ks,profile))
    U = [sum(w for _,w in es) for es in types]
    D = [k*u/n for k,u in zip(ks,U)]  # average, not max; irregular real degrees
    rows = [(es,k,d,m) for es,k,d,m in zip(types,ks,D,profile) if m]
    if s:
        rows.append(( [((v,),F(1)) for v in range(n)], 1, F(1), s))
    offset=n; factor=F(1); edges=[]; pools=[]
    for es,k,d,m in rows:
        r=R-k; q=r*m; pool=tuple(range(offset,offset+q)); offset+=q; pools.append(pool)
        a=F(k*m,n)/(d*comb(q,r))
        factor*=a**m*F(factorial(q),factorial(r)**m)
        for real,w in es:
            for pad in combinations(pool,r):
                edges.append((real+pad,w*a))
    assert offset==R*(sum(profile)+s)
    degree=[F(0)]*offset; pair=defaultdict(F); inc=[[] for _ in degree]
    for e,w in edges:
        mask=sum(1<<v for v in e)
        for v in e:
            degree[v]+=w;inc[v].append((mask,w))
        for u,v in combinations(sorted(e),2): pair[u,v]+=w
    assert sum(degree)==offset  # average degree exactly one, though real outliers exist
    for (es,k,d,m),pool in zip(rows,pools):
        r=R-k
        for a,b in combinations(pool,2):
            assert pair[a,b]==F(r-1,r*m-1)
        for v in range(n):
            dv=sum(w for e,w in es if v in e)
            for a in pool: assert pair[v,a]==F(k,n)*dv/d
    @lru_cache(None)
    def pm(mask):
        if not mask:return F(1)
        v=(mask & -mask).bit_length()-1
        return sum((w*pm(mask^e) for e,w in inc[v] if e&mask==e),F(0))
    assert pm((1<<offset)-1)==base*factor
    return offset,len(edges),pm.cache_info().currsize,max(degree)


def cap_check(n,types):
    for es in types:
        k=len(es[0][0]); cap=sum(w for _,w in es)*k/n
        deg=[sum(w for e,w in es if v in e) for v in range(n)]
        excess=sum(max(F(0),d-cap) for d in deg);mx=max(w for _,w in es)
        remain=list(es); charge=[F(0)]*n; removed=F(0)
        while any(d>cap for d in deg):
            v=next(v for v,d in enumerate(deg) if d>cap)
            j=next(j for j,(e,w) in enumerate(remain) if v in e)
            e,w=remain.pop(j);charge[v]+=w;removed+=w
            for u in e:deg[u]-=w
        assert sum(charge)==removed<=excess+n*mx
        assert max(deg)<=cap


def trim_add(n,types,ks,weights,masks,by,j,m):
    a=tuple(max(0,j[i]-m[i]) for i in range(len(j)))
    b=tuple(max(0,m[i]-j[i]) for i in range(len(j)))
    # Good originals in this exact diagnostic: those possessing at least one
    # disjoint residual extension of the needed profile, before trimming.
    good=[]; encoded=set();lhs=F(0);per_final=defaultdict(F)
    for M in by[j]:
        vmask=0
        for e in M:vmask|=masks[e]
        ext=[A for A in by[b] if all(masks[e]&vmask==0 for e in A)]
        if not ext:continue
        good.append(M)
        removed=frozenset(e for i in range(len(j)) for e in sorted(e for e in M if e[0]==i)[:a[i]])
        for A in ext:
            final=(M-removed)|A
            assert final in by[m]
            key=final,A,removed
            assert key not in encoded and (final-A)|removed==M
            encoded.add(key)
            w=prod(weights[e] for e in M)*prod(weights[e] for e in A)
            assert w==prod(weights[e] for e in final)*prod(weights[e] for e in removed)
            lhs+=w;per_final[final]+=w
    U=[sum(w for _,w in es) for es in types]
    bound=prod(comb(m[i],b[i])*U[i]**a[i]/factorial(a[i]) for i in range(len(j)))
    Pm=sum((prod(weights[e] for e in M) for M in by[m]),F(0))
    assert lhs<=Pm*bound
    for final,w in per_final.items():assert w<=prod(weights[e] for e in final)*bound
    return len(good),len(encoded)


def main():
    n,types=data();ks,weights,masks,by=base_matchings(n,types)
    cap_check(n,types)
    for profile in [(3,0),(1,1),(0,2),(2,0),(0,1),(0,0)]:
        base=sum((prod(weights[e] for e in M) for M in by[profile]),F(0))
        np,edges,states,maxdegree=weighted_padding(n,types,profile,base,ks)
        print('padding',profile,'P',base,'padded',np,'labels',edges,'states',states,'max degree',maxdegree)
    for j,m in [((1,0),(0,1)),((0,1),(1,0)),((1,0),(2,0)),((2,0),(1,0)),((0,0),(1,1)),((0,1),(1,1)),((2,0),(0,1))]:
        good,pairs=trim_add(n,types,ks,weights,masks,by,j,m)
        print('trim/add',j,'->',m,'good',good,'pairs',pairs)
    print('PASS 6 rational padding profiles, 7 trim/add maps, 2 weighted cap checks')

if __name__=='__main__':main()
