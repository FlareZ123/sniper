#!/usr/bin/env python3
"""Exact small regression for strong-clique cover gates. Standard library only."""
from itertools import combinations, product

class Graph:
    def __init__(self):
        self.names = []
        self.adj = []
    def vertex(self, name):
        i = len(self.names)
        self.names.append(name)
        self.adj.append(0)
        return i
    def edge(self, u, v):
        assert u != v
        self.adj[u] |= 1 << v
        self.adj[v] |= 1 << u
    def clique(self, vs):
        for u, v in combinations(vs, 2):
            self.edge(u, v)
    def complement(self):
        g = Graph()
        g.names = self.names[:]
        allv = (1 << len(self.names)) - 1
        g.adj = [allv ^ a ^ (1 << v) for v, a in enumerate(self.adj)]
        return g
    def cliques(self):
        def go(R, P, X):
            if not (P | X):
                yield R
                return
            u = max(bits(P | X), key=lambda v: (P & self.adj[v]).bit_count())
            for v in bits(P & ~self.adj[u]):
                b = 1 << v
                yield from go(R | b, P & self.adj[v], X & self.adj[v])
                P ^= b
                X |= b
        yield from go(0, (1 << len(self.names)) - 1, 0)

def bits(a):
    while a:
        b = a & -a
        yield b.bit_length() - 1
        a ^= b

def mask(vs):
    return sum(1 << v for v in set(vs))

def incompatible(a, b):
    return any(x in b and b[x] != y for x, y in a.items())

def falsifies(clause):
    return {abs(l): int(l < 0) for l in clause}

def co_gate(n, clauses):
    G = Graph()
    p, q, lp, lq = [G.vertex(x) for x in ('p', 'q', 'lp', 'lq')]
    truth = [{v: G.vertex(('truth', i, v)) for v in (0, 1)} for i in range(1, n+1)]
    for tr in truth:
        G.edge(tr[0], tr[1])
    fs = [falsifies(c) for c in clauses]
    m = len(clauses)
    W = [G.vertex(('w', j)) for j in range(m)]
    C = dict(zip(W, fs))
    K = [[w] for w in W]
    Z, P, Q = {}, [], []
    for j, clause in enumerate(clauses):
        for l in clause:
            a = G.vertex(('a', j, l))
            C[a] = {abs(l): int(l > 0)}
            K[j].append(a)
        for k in range(m):
            if j != k and not incompatible(fs[j], fs[k]):
                z = G.vertex(('z', j, k))
                C[z] = fs[j] | fs[k]
                K[j].append(z)
                Z[z] = k
                for i, w in enumerate(W):
                    if i != k:
                        G.edge(z, w)
        for kind, L in [('p', P), ('q', Q)]:
            z = G.vertex(('special', kind, j))
            C[z] = fs[j]
            K[j].append(z)
            Z[z] = j
            L.append(z)
    for c, a in C.items():
        for i, v in a.items():
            G.edge(c, truth[i-1][1-v])
    for u, v in combinations(C, 2):
        if incompatible(C[u], C[v]):
            G.edge(u, v)
    for u, v in combinations(Z, 2):
        if Z[u] != Z[v]:
            G.edge(u, v)
    G.clique(W + [p, q])
    G.edge(p, lp)
    G.edge(q, lq)
    for z in P:
        for v in W + [q, lp] + Q:
            G.edge(z, v)
    for z in Q:
        for v in W + [p, lq]:
            G.edge(z, v)
    for block in K:
        G.clique(block)
    cover = K + [[p, lp], [q, lq]] + [list(tr.values()) for tr in truth]
    return G, p, q, mask(W+[p,q]), [mask(c) for c in cover]

def sat(n, clauses):
    return any(all(any(a[abs(l)-1] == (l > 0) for l in c) for c in clauses)
               for a in product((False, True), repeat=n))

def verify_co(n, clauses):
    g,p,q,D,cover = co_gate(n,clauses)
    mis = list(g.complement().cliques())
    assert all(all(c & s for s in mis) for c in cover), (n, clauses, 'cover')
    union = 0
    for c in cover:
        union |= c
        assert all(g.adj[u] >> v & 1 for u,v in combinations(bits(c),2))
    assert union == (1 << len(g.names))-1
    assert g.adj[p] & g.adj[q] == D ^ (1<<p) ^ (1<<q)
    assert all(s & D for s in mis) == (not sat(n,clauses)), (n,clauses,'edge')
    assert all(g.adj[u] >> v & 1 for u,v in combinations(bits(D),2))
    return len(g.names), len(mis)

def embed(F, ports=()):
    g = Graph()
    occurrences = {}
    for j, c in enumerate(F):
        assert len(c) >= 2 and len(set(c)) == len(c)
        group = []
        for x in c:
            v = g.vertex(('occ', j, x))
            group.append(v)
            occurrences.setdefault(x, []).append(v)
        g.clique(group)
    for x, vs in occurrences.items():
        for v in vs[1:]:
            e = g.vertex(('eq', x, v))
            g.edge(vs[0], e)
            g.edge(e, v)
    return g, [occurrences[x][0] for x in ports]

def np_gate(F):
    F = [tuple(c) for c in F]
    for j in range(3):
        F.append((('pad', j, 0), ('pad', j, 1)))
    V = sorted({v for c in F for v in c}, key=repr)
    pat = [(0,0), (0,1), (1,0)]
    a,b = ('port',0),('port',1)
    Z = {(v,k): ('switch', v, k) for v in V for k in pat}
    H = [tuple(c) + tuple(Z[v,k] for v in V if v not in c for k in pat) for c in F]
    H += [(a,) + tuple(Z[v,k] for v in V for k in pat if not k[0]),
          (b,) + tuple(Z[v,k] for v in V for k in pat if not k[1])]
    return H,(a,b),V,Z,F

def verify_np(F):
    H,(a,b),V,Z,Fp = np_gate(F)
    assert all(any(z in c and w in c for c in H) for z,w in combinations(Z.values(),2))
    solutions = []
    for v in product((0,1), repeat=len(V)):
        x = dict(zip(V,v))
        for sw in [None] + list(Z.values()):
            for i,j in product((0,1), repeat=2):
                d = x | {z:int(sw==z) for z in Z.values()} | {a:i,b:j}
                if all(sum(d[z] for z in c)==1 for c in H):
                    solutions.append(d)
    expected = any(all(sum(d[x] for x in c)==1 for c in Fp) for d in (dict(zip(V,v)) for v in product((0,1), repeat=len(V))))
    assert {(d[a],d[b]) for d in solutions} == ({(0,0),(0,1),(1,0)} | ({(1,1)} if expected else set()))
    assert all({d[z] for d in solutions}=={0,1} for z in solutions[0])
    g, ps=embed(H,(a,b))
    assert sorted(c.bit_count() for c in g.cliques()) == sorted([len(c) for c in H]+[2]*2*sum(1 for n in g.names if n[0]=='eq'))
    assert not (g.adj[ps[0]] >> ps[1] & 1)
    return len(g.names), len(solutions)

if __name__ == '__main__':
    clauses = [(1,),(-1,),(2,),(-2,), (1,2),(1,-2),(-1,2),(-1,-2)]
    count=0; total_mis=0; max_n=0
    for m in range(1,4):
        for cs in combinations(clauses,m):
            nv,ni=verify_co(2,cs); count+=1; total_mis+=ni; max_n=max(max_n,nv)
    for cs in [[(1,),(-1,),(1,)],[(1,)],[(1,),(-1,)],[(1,2,3),(-1,-2),(-3,)],[(1,2),(1,-2),(-1,2),(-1,-2)]]:
        nv,ni=verify_co(max(abs(l) for c in cs for l in c),cs);count+=1;total_mis+=ni;max_n=max(max_n,nv)
    print('coNP gate regression:',count,'formulas,',total_mis,'MIS, max',max_n,'vertices')
    for F in [[('x',)], [('x',),('y',),('x','y')], [('x','y')], [('x','y'),('y','z'),('z','x')]]:
        print('NP gate:',F,verify_np(F))
    print('PASS')
