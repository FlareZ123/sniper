"""Exact small support enumeration, min-cost flow and literal edge checks.
Requires networkx.  No claim of an exhaustive graph census.
"""
from itertools import product
from math import gcd, isqrt
from random import Random
import networkx as nx


def prime(n):
    return n >= 2 and all(n % i for i in range(2, isqrt(n) + 1))


def edges_between(H, p, a, b):
    return [(u, v) if p[u] == a else (v, u)
            for u, v in H.edges if {p[u], p[v]} == {a, b}]


def counts(H, R, F):
    r = dict.fromkeys(H, 0)
    g = dict.fromkeys(H, 0)
    for u, v in R:
        r[u] += 1
        r[v] += 1
    for u, v in F:
        g[u] += 1
        g[v] += 1
    return r, g


def failures(H, p, L, R, F):
    assert set(R) <= set(edges_between(H, p, 0, 1))
    assert set(F) <= set(edges_between(H, p, 1, 2))
    r, g = counts(H, R, F)
    assert all(g[v] == 1 for v in H if p[v] == 2)
    assert all(g[v] <= 1 for v in H if p[v] == 1)
    return [v for v in H if L[v] == 1 and p[v] != 2
            and g[v] == 0 and gcd(r[v], H.degree(v)) != 1]


def construct(H, p, L, R, F):
    assert not failures(H, p, L, R, F)
    r, g = counts(H, R, F)
    red = {frozenset(e) for e in R}
    green = {frozenset(e) for e in F}
    edges = [((u, 0), (v, 0), 1 if frozenset((u, v)) in red else
              2 if frozenset((u, v)) in green else 0) for u, v in H.edges]
    for v in H:
        assert L[v] >= 1
        first = (int(r[v] % 2 == 0) if p[v] == 0 else
                 (2 if g[v] == 0 else 0) if p[v] == 1 else 2)
        cs = [first, 2 if g[v] == 0 else 0]
        for j in range(2, L[v]):
            cs.append((cs[j-2] + 1) % 3)
        edges.extend(((v, j), (v, j+1), cs[j]) for j in range(L[v]))
    profiles = {}
    for u, v, k in edges:
        profiles.setdefault(u, [0, 0, 0])[k] += 1
        profiles.setdefault(v, [0, 0, 0])[k] += 1
    for u, v, _ in edges:
        assert gcd(*(a-b for a, b in zip(profiles[u], profiles[v]))) == 1, (u, v)
    return len(edges)


def mincost(H, p, L, w):
    """For prime-degree or degree-one direct A/B hubs only.
    Return (optimum extension cost, R, F), or None if C cannot be covered.
    """
    AB = edges_between(H, p, 0, 1)
    BC = edges_between(H, p, 1, 2)
    A, B, C = ([v for v in H if p[v] == k] for k in range(3))
    s, t = ('s',), ('t',)
    D = nx.MultiDiGraph()
    D.add_node(s, demand=len(C))
    D.add_node(t, demand=0)
    D.add_edge(t, s, capacity=len(AB)+len(C), weight=0)
    for v in H:
        D.add_node(('v', v), demand=-1 if p[v] == 2 else 0)
    for b in B:
        D.add_node(('red', b), demand=0)
        D.add_node(('green', b), demand=0)
        D.add_edge(('red', b), ('v', b), capacity=sum(v == b for _, v in AB), weight=0)
        D.add_edge(('green', b), ('v', b), capacity=1, weight=0)
    for a, b in AB:
        D.add_edge(('v', a), ('red', b), key='red', capacity=1, weight=0)
    for b, c in BC:
        D.add_edge(('v', c), ('green', b), key='green', capacity=1, weight=0)
    const = 0
    for v in A+B:
        d = H.degree(v)
        k = p[v]
        cap = sum(v in e for e in AB) + (k == 1 and any(v == b for b, c in BC))
        costly = L[v] == 1 and d != 1
        assert not costly or prime(d), (v, d)
        # For B with any C-neighbor, cap <= d; a positive support is
        # always safe (if no green then red <= d-1). Otherwise z=r.
        has_c = k == 1 and any(v == b for b, c in BC)
        def penalty(z):
            return w[v] if costly and (z == 0 or (not has_c and z == d)) else 0
        const += penalty(0)
        u, z = (s, ('v', v)) if k == 0 else (('v', v), t)
        margins = [penalty(i)-penalty(i-1) for i in range(1, cap+1)]
        assert margins == sorted(margins)
        for i, cost in enumerate(margins):
            D.add_edge(u, z, key=i, capacity=1, weight=cost)
    try:
        value, x = nx.network_simplex(D)
    except nx.NetworkXUnfeasible:
        return None
    R = [(a, b) for a, b in AB if x[('v', a)][('red', b)]['red']]
    F = [(b, c) for b, c in BC if x[('v', c)][('green', b)]['green']]
    bad = failures(H, p, L, R, F)
    assert value + const == sum(w[v] for v in bad)
    return value+const, R, F


def brute(H, p, L, w):
    AB = edges_between(H, p, 0, 1)
    BC = edges_between(H, p, 1, 2)
    C = [v for v in H if p[v] == 2]
    opts = [[b for b, u in BC if u == c] for c in C]
    best = None
    for bs in product(*opts):
        if len(set(bs)) != len(bs):
            continue
        F = list(zip(bs, C))
        for mask in range(1 << len(AB)):
            R = [e for i, e in enumerate(AB) if mask >> i & 1]
            cost = sum(w[v] for v in failures(H, p, L, R, F))
            if best is None or cost < best:
                best = cost
    return best


def strict_family(s, t):
    a = max(2*s+1, t+3)
    b = max(2*a+1, max(t,s)+3)
    b += (1-b) % s
    A, B, C = ([(k,i) for i in range(n)] for k,n in enumerate((a,b,s)))
    H = nx.Graph()
    H.add_nodes_from(A+B+C)
    H.add_edges_from((A[0], v) for v in B)
    H.add_edges_from((u, B[0]) for u in A)
    H.add_edges_from(product(A[:t], B[:t]))
    H.add_edges_from((u,C[0]) for u in A+B)
    for i in range(1,s):
        H.add_edge(A[0], C[i])
        H.add_edge(B[i], C[i])
    p = {v:v[0] for v in H}
    L = dict.fromkeys(H,1)
    R = edges_between(H,p,0,1)
    F = [(B[i],C[i]) for i in range(s)]
    assert all({p[u] for u in H[v]} == {0,1,2}-{p[v]} for v in H)
    assert len(B)>2*len(A)>4*len(C)
    for X, Y in ((A[t:], {B[0],C[0]}), (B[max(t,s):], {A[0],C[0]})):
        assert len(X)>=3 and set().union(*(set(H[v]) for v in X))==Y
    return construct(H,p,L,R,F)


def main():
    rng = Random(62120710)
    tested = infeasible = zero = positive = literal = 0
    for _ in range(3000):
        ns = [rng.randint(0,3) for _ in range(3)]
        if not sum(ns):
            continue
        P = [[(k,i) for i in range(n)] for k,n in enumerate(ns)]
        H=nx.Graph()
        H.add_nodes_from(sum(P,[]))
        prob=rng.random()
        H.add_edges_from((u,v) for i in range(3) for j in range(i+1,3)
                         for u,v in product(P[i],P[j]) if rng.random()<prob)
        p={v:v[0] for v in H}
        L={v: (rng.randint(1,5) if p[v]==2 or H.degree(v)==1 or prime(H.degree(v))
               else rng.randint(2,5)) for v in H}
        w={v:rng.randint(1,12) for v in H}
        ans=mincost(H,p,L,w)
        exact=brute(H,p,L,w)
        assert (None if ans is None else ans[0])==exact
        tested+=1
        if ans is None:
            infeasible+=1
            continue
        val,R,F=ans
        zero+=val==0
        positive+=val>0
        LL=dict(L)
        for v in failures(H,p,L,R,F):
            LL[v]=2
        literal+=construct(H,p,LL,R,F)
    families=0
    for s in range(2,9):
        for t in range(3,14):
            literal+=strict_family(s,t)
            families+=1
    print(dict(exact_flow_tests=tested, green_infeasible=infeasible, zero_cost=zero,
               positive_cost=positive, strict_families=families, literal_edges=literal))

if __name__=='__main__':
    main()
