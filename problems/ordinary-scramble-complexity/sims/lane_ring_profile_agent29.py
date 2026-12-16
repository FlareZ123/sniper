#!/usr/bin/env python3
"""Exact independent finite diagnostics for hub/leaf matching rings.
No external libraries. Run: python3 lane_ring_profile_agent29.py [--physical]
"""
from itertools import combinations
import sys


def necklaces(n):
    for mask in range(1 << n):
        if mask == min(((mask << j) | (mask >> (n-j))) & ((1 << n)-1)
                       for j in range(n)):
            yield frozenset(i for i in range(n) if mask >> i & 1)


def projections(n, stars, centers, blocked):
    # Three symbolic nodes per bag: hub, left port group, right port group.
    parent = list(range(3*n))
    def root(x):
        while x != parent[x]:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x
    def join(x, y):
        parent[root(x)] = root(y)
    for i in range(n):
        j = (i+1) % n
        if i not in centers:
            join(3*i, 3*i+1)
            join(3*i, 3*i+2)
            if j not in centers:
                join(3*i, 3*j)
        elif i not in stars:
            join(3*i+1, 3*i+2)
        if i not in blocked:
            join(3*i+2, 3*j+1)
    groups = {}
    for v in range(3*n):
        if v % 3 == 0 and v//3 in centers:
            continue
        x = root(v)
        groups[x] = groups.get(x, 0) | (1 << (v//3))
    return frozenset(x for x in groups.values() if x.bit_count() >= 2)


def solve(n, stars, t, h):
    # For each blocked-bundle set, maximal admissible hub deletions suffice.
    d, budget = t-1, h-1
    domains = set()
    v = range(n)
    for f in range(min(n, budget//d)+1):
        for blocked in combinations(v, f):
            for centers in combinations(v, min(n, budget-d*f)):
                domains.add(projections(n, stars, centers, blocked))
    # Each domain needs a component projection, pairwise intersecting all
    # chosen projections. No use of the proposed classification in search.
    def search(ds):
        if not ds:
            return True
        D = min(ds, key=len)
        for a in D:
            rest = []
            for E in ds:
                if a in E:
                    continue
                F = frozenset(b for b in E if a & b)
                if not F:
                    break
                rest.append(F)
            else:
                if search(rest):
                    return True
        return False
    return search(list(domains)), len(domains)


def physical(n, stars, t, h):
    # Compare symbolic and literal component projections for every deletion
    # of exactly h-1 vertices, on full-star/full-clique realizations.
    b, d = 2*t-1, t-1
    N = n*b
    adj = [0]*N
    def edge(u, v):
        adj[u] |= 1 << v
        adj[v] |= 1 << u
    links = []
    for i in range(n):
        j = (i+1)%n
        for x in range(1, b):
            edge(i*b, i*b+x)
        if i not in stars:
            for x, y in combinations(range(1, b), 2):
                edge(i*b+x, i*b+y)
        edge(i*b, j*b)
        link = []
        for x in range(d):
            u, v = i*b+1+d+x, j*b+1+x
            edge(u,v)
            link.append((u,v))
        links.append(link)
    count=0
    for H in combinations(range(N),h-1):
        deleted=sum(1 << x for x in H)
        centers=frozenset(i for i in range(n) if deleted >> (i*b) & 1)
        blocked=frozenset(i for i,link in enumerate(links)
                          if all(deleted >> u & 1 or deleted >> v & 1 for u,v in link))
        remain=((1 << N)-1)^deleted
        out=set()
        while remain:
            frontier=remain&-remain
            remain^=frontier
            proj=0
            while frontier:
                bit=frontier&-frontier
                frontier^=bit
                u=bit.bit_length()-1
                proj|=1 << (u//b)
                reach=adj[u]&remain
                remain^=reach
                frontier|=reach
            if proj.bit_count()>=2:
                out.add(proj)
        assert out==projections(n,stars,centers,blocked),(n,stars,t,h,H,out)
        count+=1
    return count


def main():
    checks=domains=0
    for t in (3,4,5,6):
        for n in range(3,10):
            for stars in necklaces(n):
                # Test both sides of the claimed exact dichotomy.
                expected=(n==3 or len(stars)<=3)
                for h in sorted({2*t+1,3*t-1}):
                    got,count=solve(n,stars,t,h)
                    assert got==expected,(n,stars,t,h,got,expected)
                    checks+=1;domains+=count
        print('t',t,'cumulative decisions',checks,'domains',domains,flush=True)
    if '--physical' in sys.argv:
        count=0
        for n in (3,4):
            for stars in necklaces(n):
                for h in (7,8):
                    count+=physical(n,stars,3,h)
        print('literal physical deletion checks',count,flush=True)
    print('PASS',checks,'decisions',domains,'distinct symbolic domains (summed)',flush=True)

if __name__=='__main__':
    main()
