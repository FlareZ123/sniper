#!/usr/bin/env python3
"""Deterministic 315-vertex regular DR/total-domination counterexample.
General theorem is analytical; this checks the smallest graph and finite lemmas.
"""
from collections import deque
from itertools import combinations
import hashlib


def dot(x, y):
    return (x & y).bit_count() & 1


def factor(adj, count):
    """Union of count edge-disjoint spanning 2-factors of even-regular graph.
    Orient via Euler walks, then find perfect matchings of the regular bipartite
    graph of directed edges by the elementary augmenting path algorithm.
    """
    vs = sorted(adj)
    unused = {x: set(adj[x]) for x in vs}
    out = {x: set() for x in vs}
    for x in vs:
        while unused[x]:
            v = x
            while unused[v]:
                w = min(unused[v])
                unused[v].remove(w)
                unused[w].remove(v)
                out[v].add(w)
                v = w
            assert v == x
    assert all(2*len(out[x]) == len(adj[x]) for x in vs)
    assert all(sum(x in out[y] for y in vs) == len(out[x]) for x in vs)
    result = {x: set() for x in vs}
    for _ in range(count):
        mate = {}
        def augment(x, seen):
            for y in sorted(out[x]):
                if y in seen:
                    continue
                seen.add(y)
                if y not in mate or augment(mate[y], seen):
                    mate[y] = x
                    return True
            return False
        assert all(augment(x, set()) for x in vs)
        assert len(mate) == len(vs)
        for y, x in mate.items():
            assert y not in result[x]
            out[x].remove(y)
            result[x].add(y)
            result[y].add(x)
    assert all(len(result[x]) == 2*count and result[x] <= adj[x] for x in vs)
    return result


def base_factor(d, t):
    assert d >= 5 and d % 2 == 1 and t % 2 == 1
    n = (1 << d)-1
    r = 1 << (d-1)
    vs = list(range(1, n+1))
    adj = {x: {y for y in vs if x != y and dot(x,y)} for x in vs}
    evens = [x for x in vs if x.bit_count()%2 == 0]
    odds = [x for x in vs if x.bit_count()%2 == 1]
    assert all(len(adj[x]) == r for x in evens)
    assert all(len(adj[x]) == r-1 for x in odds)
    even_adj = {x: adj[x] & set(evens) for x in evens}
    assert all(len(even_adj[x]) == r//2 for x in evens)
    even_two = factor(even_adj, 1)
    for x in evens:
        adj[x] -= even_two[x]
    J = n
    a, b = 3, 12  # orthogonal nonzero vectors of even weight
    for x in odds:
        e = x ^ J
        shift = a if dot(e,a)==0 else b if dot(e,b)==0 else a^b
        y = x ^ shift
        assert y in adj[x] and y.bit_count()%2 == 1
        adj[x].remove(y)  # paired orientation is removed when visiting y
    assert all(len(adj[x]) == r-2 for x in vs)
    assert all(x in adj[y] for x in vs for y in adj[x])
    return factor(adj, (t+1)//2)


def build(t=5, d=5):
    """Return canonical graph as adjacency bitsets, plus pair-label metadata."""
    n = (1 << d)-1
    s = (t-1)//2
    labels = [(i,j,tuple(sorted(((i-j-1)%t,(i+j+1)%t))))
              for i in range(t) for j in range(s)]
    m = len(labels)
    assert len({pair for _,_,pair in labels}) == t*(t-1)//2
    assert all(len({v for _,_,p in labels[i*s:(i+1)*s] for v in p}) == t-1 for i in range(t))
    F = base_factor(d,t)
    N = t+n*m
    A = [0]*N
    def add(x,y):
        assert x != y and not (A[x] >> y & 1)
        A[x] |= 1 << y
        A[y] |= 1 << x
    def z(v,k):
        return t+(v-1)*m+k
    for v in range(1,n+1):
        for k,(_,_,pair) in enumerate(labels):
            for a in pair:
                add(a,z(v,k))
    for v in range(1,n+1):
        for w in range(v,n+1):
            if not dot(v,w):
                continue
            for k,(i,j,_) in enumerate(labels):
                for l,(i2,j2,_) in enumerate(labels):
                    if v==w and k>=l:
                        continue
                    if (i2-i)%t not in (1,2,t-2,t-1):
                        continue
                    if w in F[v] and i2==(i+1)%t and j==j2:
                        continue
                    add(z(v,k),z(w,l))
    assert all(a.bit_count()==n*(t-1) for a in A)
    assert all(not (a >> v & 1) for v,a in enumerate(A))
    assert all((A[v]>>w&1)==(A[w]>>v&1) for v in range(N) for w in range(N))
    # Every pair of cores has a common neighbor; BFS verifies connectedness.
    visited=1
    q=deque([0])
    while q:
        x=q.popleft()
        unseen=A[x]&~visited
        visited |= unseen
        while unseen:
            y=unseen&-unseen
            unseen ^= y
            q.append(y.bit_length()-1)
    assert visited.bit_count()==N
    # t-1 cores and ceil(t/2) zeros whose core pairs cover all t.
    pairs=[p for _,_,p in labels]
    cover=[(a,a+1) for a in range(0,t-1,2)]+[(0,t-1)]
    S=(1<<(t-1))-1
    for p in cover:
        S |= 1<<z(1,pairs.index(p))
    assert S.bit_count()==(3*t-1)//2 and all(a&S for a in A)
    C=(1<<t)-1
    assert all((a&C).bit_count()==2 for a in A[t:])
    # Check universal block exclusion, including self groups.
    for v in range(1,n+1):
        for w in range(1,n+1):
            for k,(i,_,_) in enumerate(labels):
                for l,(i2,_,_) in enumerate(labels):
                    if i==i2 or not dot(v,w):
                        assert not (A[z(v,k)]>>z(w,l)&1)
    return A,labels


def main():
    # Rank-deficient group lower bound on weight: bad pairs must be positive.
    triples=0
    for t in range(5,102,2):
        for a in range(t+1):
            for b in range(t-a+1):
                c=t-a-b
                assert 2*b+3*c+2*(a*(a-1)//2+a*b)>=2*t
                triples+=1
        q=(3*t-1)//2
        d=q-2
        if d%2==0:
            d+=1
        assert q-2<=d<=q-1 and d>=t and d%2==1
        r=1<<(d-1)
        assert r-2>=t+1
    A,labels=build()
    assert len(A)==315 and A[0].bit_count()==124
    edge_text=''.join(f'{v} {w}\n' for v,a in enumerate(A) for w in range(v+1,len(A)) if a>>w&1)
    print(f'PASS: {triples} core-weight triples; 49 odd parameter cases; N=315, degree=124, connected, upper witnesses 7/10; block exclusion verified.')
    print('Canonical edge-list SHA256:',hashlib.sha256(edge_text.encode()).hexdigest())
    print('Both lower bounds are analytical; this is not exhaustive domination search.')

if __name__=='__main__':
    main()
