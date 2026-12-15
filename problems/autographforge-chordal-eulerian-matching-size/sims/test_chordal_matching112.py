#!/usr/bin/env python3
"""Independent exact regression for A112's matching theorem and A87's witness."""
from functools import lru_cache
from itertools import combinations

def graph(n, edges):
    adj = [set() for _ in range(n)]
    for a,b in edges:
        assert 0 <= a < n and 0 <= b < n and a != b
        adj[a].add(b)
        adj[b].add(a)
    return adj

def connected(adj):
    seen = {0}
    todo = [0]
    while todo:
        for v in adj[todo.pop()] - seen:
            seen.add(v)
            todo.append(v)
    return len(seen) == len(adj)

def peo(adj):
    rem = set(range(len(adj)))
    while rem:
        v = next((v for v in sorted(rem)
                  if all(b in adj[a] for a,b in combinations(adj[v] & rem, 2))), None)
        if v is None:
            return False
        rem.remove(v)
    return True

def matching_number(adj):
    @lru_cache(None)
    def rec(mask):
        if not mask:
            return 0
        bit = mask & -mask
        v = bit.bit_length()-1
        tail = mask ^ bit
        return max([rec(tail)] +
                   [1+rec(tail ^ (1 << w)) for w in adj[v] if tail & (1 << w)])
    return rec((1 << len(adj))-1)

def size(adj):
    return sum(map(len,adj))//2

def power_closure(adj,seeds):
    obs = set(seeds)
    for v in seeds:
        obs |= adj[v]
    while True:
        targets = {next(iter(adj[v]-obs)) for v in obs if len(adj[v]-obs)==1}
        if not targets:
            return obs
        obs |= targets

def ball(adj,center,r):
    seen = {center}
    for _ in range(r):
        seen |= set().union(*(adj[v] for v in seen))
    return seen

def sub_total(adj):
    total = 0
    for i,d in enumerate(sorted(map(len,adj),reverse=True),1):
        total += d
        if total >= len(adj):
            return i
    raise AssertionError("isolate-only graph")

def witness():
    ed = list(combinations(range(4),2)) + list(combinations(range(6,10),2))
    ed += [(0,4),(1,4),(2,5),(3,5),(6,10),(7,10),(8,11),(9,11)]
    ed += list(combinations([5,10,12],2))
    a = graph(13,ed)
    assert connected(a) and peo(a) and all(len(N)%2==0 for N in a)
    assert sub_total(a)==4
    assert all(len(power_closure(a,[v])) < 13 for v in range(13))
    assert len(power_closure(a,[0,6])) == 13
    assert all(len(ball(a,v,1) | {w}) < 13 for v in range(13) for w in range(13))
    assert len(ball(a,5,2) | ball(a,8,1) | {4}) == 13
    print("A87 independent literal witness PASS: sub_t=4, gamma_P=2, b=3")

def all_even_graphs(n):
    # Choose edges in the first n-1 vertices freely; the final vertex's
    # incidence is then determined by the required degree parity.
    pairs = list(combinations(range(n-1),2))
    for mask in range(1 << len(pairs)):
        edges = [e for i,e in enumerate(pairs) if mask & (1<<i)]
        deg = [0]*(n-1)
        for a,b in edges:
            deg[a] ^= 1
            deg[b] ^= 1
        edges += [(i,n-1) for i in range(n-1) if deg[i]]
        yield graph(n,edges)

def census():
    counts = []
    for n in range(2,8):
        good = eq = 0
        for a in all_even_graphs(n):
            if not connected(a) or not peo(a):
                continue
            good += 1
            m = size(a)
            nu = matching_number(a)
            assert m >= 3*nu
            assert 2*m >= 3*(n - n%2)
            if m == 3*nu:
                eq += 1
        counts.append((n,good,eq))
    print("Labeled connected Eulerian chordal census (n, count, equality):",counts)

def families():
    # Triangle-only block tree; then the six-vertex 3-sun with triangle attachments.
    for even in (False,True):
        n = 6 if even else 3
        ed = [(0,1),(1,2),(2,0)]
        if even:
            ed += [(0,3),(1,3),(1,4),(2,4),(2,5),(0,5)]
        for k in range(8):
            a=graph(n,ed)
            assert connected(a) and peo(a) and all(len(N)%2==0 for N in a)
            assert size(a)==3*matching_number(a)==3*(n//2)
            root=(3*k+1)%n
            ed += [(root,n),(root,n+1),(n,n+1)]
            n+=2
    print("16 exact equality-family checks PASS")

if __name__ == "__main__":
    witness()
    census()
    families()
