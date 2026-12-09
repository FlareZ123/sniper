"""Finite diagnostics for the analytic sink-core pole certificate. Python 3 + networkx."""
from fractions import Fraction as Q
from itertools import product
import random
import networkx as nx


def H_chain(edges, weights, n, x=None):
    """H=(1-x**(-mn))*G; x=None gives its constant at x=0."""
    vs = sorted(weights)
    idx = {v: i for i, v in enumerate(vs)}
    es = [(idx[u], idx[v]) for u, v in edges]
    m = sum(weights.values())
    out = [sum(u == i for u, v in es) for i in range(len(vs))]
    ex = [weights[v] + m*(n-1)*(1-out[i]) for i, v in enumerate(vs)]
    ends = {}
    for mask in range(1, (1 << len(vs))-1):
        if any((mask >> v & 1) and not (mask >> u & 1) for u, v in es):
            continue
        e = sum(ex[i] for i in range(len(vs)) if mask >> i & 1)
        assert e != 0
        R = (-1 if e > 0 else 0) if x is None else 1/(x**e-1)
        ends[mask] = R*(1+sum(a for j, a in ends.items() if j & mask == j))
    return 1+sum(ends.values())


def prune(edges, weights):
    edges, weights = list(edges), dict(weights)
    peeled = []
    while True:
        leaf = next(((u, v) for u, v in edges
                     if sum(u in e for e in edges) == 1), None)
        if leaf is None:
            return edges, weights, peeled
        u, v = leaf
        peeled.append(weights[u])
        weights[v] += weights.pop(u)
        edges.remove(leaf)


def closure_constant(edges, weights):
    G = nx.DiGraph()
    G.add_nodes_from(weights)
    G.add_edges_from(edges)
    T = G.to_undirected()
    sinks = [v for v in G if not G.out_degree(v)]
    ans = 1  # empty subset
    for mask in range(1, 1 << len(sinks)):
        S = [v for i, v in enumerate(sinks) if mask >> i & 1]
        hull = set().union(*(set(nx.shortest_path(T, S[0], v)) for v in S))
        closed = hull.union(*(nx.descendants(G, v) for v in hull))
        if len(closed) < len(weights):
            ans += (-1)**len(S)
    return ans


def H_star(weights, n, x):
    """Direct finite inclusion-exclusion expression, root first."""
    m = sum(weights)
    B = [w + m*(n-1) for w in weights[1:]]
    J = Q(0)
    for mask in range(1 << len(B)):
        E = m*n-sum(b for i, b in enumerate(B) if mask >> i & 1)
        assert E != 0
        # All E>0 terms and E<0 terms expressed by the same denominator.
        J += (-1)**mask.bit_count() / (1-x**E)
    denom = Q(1)
    for b in B:
        denom *= 1-x**b
    return (1-x**(m*n))*J/denom


def main():
    count = two = rooted = 0
    for size in range(2, 9):
        for T in nx.nonisomorphic_trees(size):
            for flips in product((False, True), repeat=size-1):
                E = [(a,b) if f else (b,a) for (a,b),f in zip(T.edges(),flips)]
                C,W,peeled = prune(E,{v:1 for v in T})
                c = closure_constant(C,W)
                for n in (2,3,5):
                    assert H_chain(C,W,n) == c
                sinks = [v for v in W if all(v != a for a,b in C)]
                if len(sinks) <= 2:
                    assert c == (1 if len(sinks)==1 else -1)
                    two += 1
                sources = [v for v in W if all(v != b for a,b in C)]
                if len(sources) == 1:
                    k = sum(a == sources[0] for a,b in C)
                    assert c == 1-k
                    rooted += 1
                if size <= 6:
                    x=Q(5,4); mul=Q(1)
                    for w in peeled:
                        mul *= 1/(1-x**(-w))
                    assert H_chain(E,{v:1 for v in T},2,x) == mul*H_chain(C,W,2,x)
                count += 1
    rng = random.Random(20261206)
    stars = 0
    for k in range(2,8):
        E=[(0,j) for j in range(1,k+1)]
        for _ in range(12):
            W=[rng.randrange(1,7) for _ in range(k+1)]
            for n in (2,3,5):
                x=Q(rng.randrange(5,10),4)
                h=H_chain(E,dict(enumerate(W)),n,x)
                assert h==H_star(W,n,x), (k,W,n,x,h,H_star(W,n,x))
                assert (-1)**(k+1)*h > 0
                stars += 1
    print(f'PASS {count} oriented unlabeled-tree representatives; {two} <=2 sinks; '
          f'{rooted} rooted cores; {stars} exact weighted-star evaluations')

if __name__ == '__main__':
    main()
