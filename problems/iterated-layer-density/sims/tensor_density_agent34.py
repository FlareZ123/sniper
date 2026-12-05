"""Finite diagnostics for the analytic iterated two-layer density theorem.
No finite computation is a proof premise. Python 3, standard library only.
"""
from collections import defaultdict
from itertools import product
from fractions import Fraction


def components(vertices, adj):
    todo = set(vertices)
    while todo:
        root = todo.pop()
        found = {root}
        stack = [root]
        while stack:
            for v in adj[stack.pop()] & todo:
                todo.remove(v)
                found.add(v)
                stack.append(v)
        yield found


def make_graph(d, m, t):
    V = set(product(range(t + 1), *[range(m)] * d))
    adj = {v: set() for v in V}
    for leaf in range(1, t + 1):
        for lefts in product(range(m - 1), repeat=d):
            for bits in product(range(2), repeat=d):
                x = (0,) + tuple(a+b for a,b in zip(lefts,bits))
                y = (leaf,) + tuple(a+1-b for a,b in zip(lefts,bits))
                assert x != y and y not in adj[x]
                adj[x].add(y); adj[y].add(x)
    assert len(V) == (t+1)*m**d
    assert sum(map(len,adj.values())) == 2**(d+1)*t*(m-1)**d
    assert all(v in adj[w] and ((v[0]==0) != (w[0]==0)) for v in V for w in adj[v])
    return V, adj


def certificate(V, adj, d):
    """Follow all coordinate-window choices, checking the star leaves."""
    nodes = leaves = 0
    def recurse(C, i):
        nonlocal nodes, leaves
        nodes += 1
        if len(C) <= 2:
            leaves += 1
            return
        if i > d:
            centers = [v for v in C if v[0] == 0]
            assert len(centers) == 1
            c = centers[0]
            assert adj[c] & C == C-{c}
            assert all(adj[v] & C == {c} for v in C-{c})
            leaves += 1
            return
        levels = defaultdict(set)
        for v in C: levels[v[i]].add(v)
        assert all(abs(v[i]-w[i]) == 1 for v in C for w in adj[v] & C)
        lo, hi = min(levels), max(levels)
        if hi-lo < 2:
            recurse(C, i+1)
            return
        for j in range(lo,hi):
            W = levels[j] | levels[j+1]
            assert W < C
            for D in components(W, adj):
                recurse(D, i+1)
    for C in components(V,adj):recurse(C,1)
    return nodes,leaves


def main():
    tests=nodes=leaves=0
    for d in range(5):
        for m in (3,4,5):
            for t in (2,3,5):
                V,adj=make_graph(d,m,t)
                rho=Fraction(sum(map(len,adj.values())),2*len(V))
                assert rho == Fraction(2**d*t*(m-1)**d,(t+1)*m**d)
                a,b=certificate(V,adj,d)
                nodes+=a;leaves+=b;tests+=1
    for d in range(1001):
        m=t=4*d+4
        assert 2*t*(m-1)**d > (t+1)*m**d
    print(f'PASS {tests} product graphs; {nodes} recursive component nodes; {leaves} terminal checks; 1001 exact quantitative ratios')

if __name__=='__main__':main()
