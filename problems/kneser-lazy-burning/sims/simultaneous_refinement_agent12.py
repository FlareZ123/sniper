#!/usr/bin/env python3
"""Literal Kneser partitions, simultaneous marked-atom refinement (Agent12)."""
from itertools import combinations
from random import Random
from functools import lru_cache


def clog(p, n):
    t, z = 0, 1
    while z < n:
        t, z = t + 1, p*z
    return t


def setup(r, k, sizes):
    n = r*k
    at = 0
    groups = []
    for group in sizes:
        children = []
        for a in group:
            children.append(((1 << a)-1) << at)
            at += a
        groups.append(tuple(children))
    assert at <= k
    marked = (1 << at)-1
    x = 1 << at
    full = (1 << n)-1
    coords = [(g, i) for g, children in enumerate(groups) for i in range(1, len(children))]
    vertices, signs, old, through = [], [], 0, [[] for _ in range(n)]
    candidates = [[] for _ in coords]
    for ids in combinations(range(n), k):
        v = sum(1 << i for i in ids)
        if any(v & c not in (0, c) for children in groups for c in children):
            continue
        s = tuple(int(bool(v & groups[g][i]))-int(bool(v & groups[g][0])) for g,i in coords)
        idx = len(vertices)
        vertices.append(v)
        signs.append(s)
        for i in ids:
            through[i].append(idx)
        if not any(s):
            old |= 1 << idx
        if sum(abs(z) for z in s) == 1 and 1 in s:
            candidates[s.index(1)].append(idx)
    @lru_cache(None)
    def parts(rem):
        if rem == 0:
            return (0,)
        j = (rem & -rem).bit_length()-1
        ans = []
        for i in through[j]:
            v = vertices[i]
            if v & rem == v:
                ans.extend((1 << i) | e for e in parts(rem ^ v))
        return tuple(ans)
    edges = parts(full)
    parts.cache_clear()
    return vertices, signs, old, candidates, edges, x, marked


def replay(r,k,sizes,draws=8):
    V,S,old,C,E,x,marked=setup(r,k,sizes)
    p=r-1
    d=len(C)
    assert d and all(C)
    shared=tuple(next(i for i in c if V[i]&x and (V[i]&marked).bit_count()==next(z for z in sizes[g][j:j+1])) for c,(g,j) in zip(C,[(g,j) for g,ss in enumerate(sizes) for j in range(1,len(ss))]))
    # The pure shared-point seeds above have only their designated child marked.
    rng=Random(1205+r*100+k*10+d)
    seeds=[shared]+[tuple(rng.choice(c) for c in C) for _ in range(draws)]
    allv=(1 << len(V))-1
    one_group=sum(len(g)>1 for g in sizes)==1
    binary=all(len(g)<=2 for g in sizes)
    worst=0
    rounds=[]
    for j,seed in enumerate(seeds):
        burned=old | sum(1<<i for i in seed)
        t=0
        cap=(1,0,0,0) # positive with x, positive without x, negative with x, negative without x
        while burned!=allv:
            if j==0 and binary:
                for i,s in enumerate(S):
                    if (burned>>i)&1:
                        has=bool(V[i]&x)
                        a=sum(z==1 for z in s);b=sum(z==-1 for z in s)
                        assert a<=cap[0 if has else 1] and b<=cap[2 if has else 3]
            add=0
            for e in E:
                miss=e & ~burned
                if miss and miss & (miss-1)==0:
                    add |= miss
            assert add, (r,k,sizes,j,t)
            burned |= add
            t+=1
            A,B,Cx,D=cap
            cap=(max(A,p*D),max(B,Cx+(p-1)*D),max(Cx,p*B),max(D,A+(p-1)*B))
        if j==0 and binary:
            assert min(cap)>=d
        bound=3 if d==1 else 2+2*clog(p,d)
        if binary:
            h=max(1,p-2)
            bound=min(bound,3+clog(p,(d+h-1)//h))
        assert t<=bound,(r,k,sizes,j,t,bound)
        if j==0 and one_group:
            assert t==(3 if d==1 else 2+2*clog(p,d)),(r,k,sizes,t)
        worst=max(worst,t);rounds.append(t)
    print(f'r={r} k={k} sizes={sizes} d={d} V={len(V)} E={len(E)} shared={rounds[0]} range={min(rounds)}..{worst} bound={bound}')
    return len(V),len(E),len(seeds)


if __name__=='__main__':
    cases=[(3,2,((1,1),)),(3,3,((1,1,1),)),(3,3,((2,1),)),
           (3,4,((1,1,1,1),)),(3,4,((1,1),(1,1))),
           (3,4,((1,2,1),)),(3,4,((1,1,1),(1,))),
           (3,5,((1,1,1,1,1),)),(3,5,((1,1,1),(1,1))),
           (3,5,((2,1),(1,1))), (3,5,((1,1,2),(1,))),
           (4,2,((1,1),)),(4,3,((1,1,1),)),(4,3,((1,2),)),
           (5,2,((1,1),))]
    totals=[0,0,0]
    for r,k,sizes in cases:
        z=replay(r,k,sizes)
        totals=[a+b for a,b in zip(totals,z)]
    print('PASS',len(cases),'cases',*totals,'vertices, literal edges, seed families')
