#!/usr/bin/env python3
"""Exact small diagnostics for the cyclic voltage averaging lemma (NetworkX).
The unbounded proof is independent of these finite tests.
"""
from itertools import combinations, product
from functools import lru_cache
import random
import networkx as nx


def coefficient(n, edges):
    """Literal signed connected spanning subsets; suitable for sparse tiny graphs."""
    m = len(edges)
    ans = 0
    for k in range(m-n+2):
        for deleted in combinations(range(m), k):
            excluded = set(deleted)
            roots = list(range(n))
            def find(x):
                while roots[x] != x:
                    x = roots[x]
                return x
            c = n
            for i, (a, b) in enumerate(edges):
                if i not in excluded:
                    x, y = find(a), find(b)
                    if x != y:
                        roots[x] = y
                        c -= 1
            if c == 1:
                ans += (-1)**(m-k)
    return ans


def gauge_tree(G, cycles):
    """Extend disjoint marked cycles minus their last edge to a spanning tree."""
    n = len(G)
    edges = [tuple(sorted(e)) for e in G.edges()]
    marks = [tuple(sorted((C[-1], C[0]))) for C in cycles]
    T = nx.Graph()
    T.add_nodes_from(G)
    for C in cycles:
        T.add_edges_from(zip(C, C[1:]))
    assert nx.is_forest(T)
    for a,b in edges:
        if (a,b) not in marks and not nx.has_path(T,a,b):
            T.add_edge(a,b)
    assert nx.is_tree(T)
    cotree = [e for e in edges if not T.has_edge(*e)]
    assert all(e in cotree for e in marks)
    return edges, cotree, [cotree.index(e) for e in marks]


def connected_constraints(n, edges, cotree):
    """Enumerate all connected base subsets; compute their cycle voltage equations."""
    m, r = len(edges), len(cotree)
    ids = {e:i for i,e in enumerate(cotree)}
    zero = (0,)*r
    basis = [tuple(int(j==i) for j in range(r)) for i in range(r)]
    for k in range(m-n+2):
        for deleted in combinations(range(m), k):
            excluded = set(deleted)
            adj = [[] for _ in range(n)]
            for i, (a,b) in enumerate(edges):
                if i in excluded:
                    continue
                v = basis[ids[(a,b)]] if (a,b) in ids else zero
                adj[a].append((b,v))
                adj[b].append((a,tuple(-u for u in v)))
            potential = {0:zero}
            todo = [0]
            for a in todo:
                for b,v in adj[a]:
                    if b not in potential:
                        potential[b] = tuple(x+y for x,y in zip(potential[a],v))
                        todo.append(b)
            if len(todo) != n:
                continue
            rows = set()
            for a in range(n):
                for b,v in adj[a]:
                    if a < b:
                        row = tuple(x+y-z for x,y,z in zip(potential[a],v,potential[b]))
                        if any(row):
                            rows.add(row)
            yield (-1)**(m-k), tuple(rows)


def f_mod(constraints, lam, p):
    return sum(sign for sign,rows in constraints
               if any(sum(x*y for x,y in zip(row,lam)) % p for row in rows)) % p


def lift(n, edges, cotree, lam, p):
    voltage = dict(zip(cotree,lam))
    return [(p*a+t,p*b+(t+voltage.get((a,b),0))%p)
            for a,b in edges for t in range(p)]


def test_averages(G, cycles, p, literal_limit=20):
    n = len(G)
    edges, cotree, marks = gauge_tree(G, cycles)
    r = len(cotree)
    constraints = list(connected_constraints(n,edges,cotree))
    values = {lam:f_mod(constraints,lam,p) for lam in product(range(p),repeat=r)}
    literal = 0
    if p*len(edges)<=literal_limit:
        for lam,v in values.items():
            assert coefficient(p*n,lift(n,edges,cotree,lam,p))%p==v
            literal += 1
    subspace = 0
    for mask in range(1,1<<r):
        U = {cotree[i] for i in range(r) if (mask>>i)&1}
        S = sum(v for lam,v in values.items()
                if all(lam[i]==0 for i in range(r) if not ((mask>>i)&1)))
        rhs = (-1)**(len(U)+1)*coefficient(n,[e for e in edges if e not in U])
        assert (S-rhs)%p==0,(p,mask,S,rhs)
        subspace += 1
    if r>len(cycles):
        S = sum(v for lam,v in values.items() if all(lam[i] for i in marks))
        rhs = (-1)**(len(edges)+1)
        for C in cycles:
            rhs *= len(C)
        assert (S-rhs)%p==0,(S,rhs,p,cycles)
        if rhs%p and cycles and nx.node_connectivity(G)>=len(cycles):
            witnesses = 0
            for lam,v in values.items():
                if v and all(lam[i] for i in marks):
                    H = nx.Graph(lift(n,edges,cotree,lam,p))
                    assert nx.node_connectivity(H)>=len(cycles)
                    witnesses += 1
            assert witnesses
        else:
            witnesses = 0
    else:
        witnesses = 0
    return len(values),subspace,literal,witnesses


def sample_large(G, cycles, p, check_nonzero=True):
    n = len(G)
    edges,cotree,marks = gauge_tree(G,cycles)
    rng = random.Random(72)
    constraints = list(connected_constraints(n,edges,cotree)) if check_nonzero else None
    for trial in range(1,101):
        lam = [rng.randrange(p) for _ in cotree]
        for i in marks:
            lam[i] = rng.randrange(1,p)
        if check_nonzero and not f_mod(constraints,lam,p):
            continue
        H = nx.Graph(lift(n,edges,cotree,lam,p))
        assert nx.node_connectivity(H)>=len(cycles)
        return trial, len(H), nx.node_connectivity(H)
    raise AssertionError('no sampled unit found; diagnostic not proof')


def main():
    totals = [0]*4
    tiny = [(nx.cycle_graph(3),[],[2,3,5]),(nx.complete_graph(4),[[0,1,2]],[2,5]),
            (nx.cycle_graph(4),[],[2,3,5])]
    B=nx.disjoint_union(nx.cycle_graph(4),nx.cycle_graph(4))
    B.add_edges_from([(0,5),(1,4)])
    tiny.append((B,[[0,1,2,3],[4,5,6,7]],[2,3,5,7]))
    for G,C,primes in tiny:
        for p in primes:
            vals=test_averages(G,C,p)
            totals=[x+y for x,y in zip(totals,vals)]
            print('small',len(G),len(G.edges),p,vals,flush=True)
    # The 6-prism is cubic, 3-connected, and has three disjoint 4-cycles.
    G=nx.circular_ladder_graph(6)
    cycles=[[i,i+1,i+7,i+6] for i in (0,2,4)]
    print('prism unit search',sample_large(G,cycles,3),flush=True)
    # A 4-regular torus: check the connectivity implication separately at s=4.
    T=nx.convert_node_labels_to_integers(nx.cartesian_product(nx.cycle_graph(4),nx.cycle_graph(4)))
    cycles=[list(range(i,i+4)) for i in range(0,16,4)]
    print('torus connectivity',sample_large(T,cycles,3,False),flush=True)
    print('PASS voltage assignments, subspace identities, literal lifts, constrained connected units',*totals)

if __name__=='__main__':
    main()
