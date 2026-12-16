#!/usr/bin/env python3
"""Finite diagnostics for the low-codegree rainbow-block theorem.

Checks extraction bounds, literal even-cycle colors, and translation incidence.
Does not test the asymptotic Kahn theorem or prove a finite cutoff.
"""
from collections import Counter, defaultdict
from itertools import combinations
from math import gcd, isqrt
from random import Random


def cls(a, n):
    a %= n
    return min(a, n-a)


def extract(n, steps):
    r = set(steps)
    assert all(0 < a <= n//2 and gcd(a, n) == 1 for a in r)
    B = isqrt(n-1)+1
    count = Counter()
    blocks = []
    while True:
        bins = defaultdict(list)
        found = None
        for a,b in combinations(sorted(r), 2):
            v = (a+b) % n
            for c,d in bins[v]:
                if len({a,b,c,d}) != 4:
                    continue
                x,y = cls(a-c,n),cls(a-d,n)
                if count[x] < B and count[y] < B:
                    found = (a,b,c,d,x,y)
                    break
            if found:
                break
            bins[v].append((a,b))
        if found is None:
            break
        a,b,c,d,x,y = found
        cycle = (0,a,(a-c)%n,d)
        assert len(set(cycle)) == 4 and x != y and min(x,y)>0
        assert {cls(cycle[(i+1)%4]-cycle[i],n) for i in range(4)} == {a,b,c,d}
        blocks.append(cycle)
        r.difference_update((a,b,c,d))
        count[x] += 1
        count[y] += 1
    f = sum(c == B for c in count.values())
    assert len(r)**2 <= n*(6+4*f)
    assert 4*B*f <= n
    actual = Counter(cls(a-b,n) for cyc in blocks for a,b in combinations(cyc,2))
    assert max(actual.values(), default=0) <= B+1
    assert len(steps) == 4*len(blocks)+len(r)
    return blocks, r, B


def check_colors(n, cyc):
    colors = defaultdict(set)
    expected = set()
    for i, x in enumerate(cyc):
        y = cyc[(i+1)%4]
        step = (y-x)%n
        expected.update(tuple(sorted((v,(v+step)%n))) for v in range(n))
        colors[-1].add(tuple(sorted((x,y))))
        cur = y
        for j in range(n-1):
            nex = (cur+step)%n
            col = x if j%2==0 else y
            colors[col].add(tuple(sorted((cur,nex))))
            cur = nex
        assert cur == x
    assert len(colors) == 5
    assert set.union(*colors.values()) == expected
    assert sum(map(len, colors.values())) == 4*n
    for edges in colors.values():
        adj = defaultdict(list)
        for a,b in edges:
            adj[a].append(b)
            adj[b].append(a)
        assert all(len(v)==2 for v in adj.values())
        seen=set()
        for v in adj:
            if v in seen:
                continue
            todo=[v]; size=0
            while todo:
                w=todo.pop()
                if w not in seen:
                    seen.add(w); size+=1; todo.extend(adj[w])
            assert size >= 4 and size%2==0


def check_incidence(n, groups, rng):
    degrees=Counter(); codegrees=Counter(); budget=0; colors=0
    R={a for a in range(n) if rng.random()<0.35}
    toggle=rng.randrange(n)
    for g, cycles, B in groups:
        N=n//g
        budget += 4*g*len(cycles)
        for cyc in cycles:
            for j in range(g):
                colors+=1; outside=inside=inside2=0; d=0
                for t in range(N):
                    e={j+g*((x+t)%N) for x in cyc}
                    assert len(e)==4
                    d+=g
                    outside+=not bool(e & R)
                    inside+=e <= R
                    inside2+=e <= (R ^ {toggle})
                    for v in e:
                        degrees[v]+=g
                    for a,b in combinations(sorted(e),2):
                        codegrees[a,b]+=g
                assert d==n
                assert abs(inside-inside2)<=4
                assert inside+outside<=N
    assert all(degrees[v]==budget for v in range(n))
    assert max(codegrees.values(),default=0)<=sum(g*(B+1) for g,cyc,B in groups)
    return colors


def main():
    rng=Random(81); ncases=nb=nc=ni=0
    for n in list(range(19,152,2))+[243,315,441,525,729,945,1155,1501]:
        gs=defaultdict(list)
        for a in range(1,(n+1)//2):
            g=gcd(n,a)
            if n//g >=19 and g<=9:
                gs[g].append(a//g)
        groups=[]
        for g,ss in gs.items():
            N=n//g
            for dens in (0.25,0.65,1.0):
                sample=[a for a in ss if rng.random()<=dens]
                blocks,r,B=extract(N,sample)
                ncases+=1; nb+=len(blocks)
                for cyc in rng.sample(blocks,min(3,len(blocks))):
                    check_colors(N,cyc); nc+=1
                if dens==1.0:
                    groups.append((g,blocks,B))
        if n<=151 or n in (243,315,441):
            ni+=check_incidence(n,groups,rng)
    print(f'PASS: {ncases} extraction cases; {nb} rainbow blocks; '
          f'{nc} literal colorings; {ni} component-family incidence tests')

if __name__=='__main__':
    main()
