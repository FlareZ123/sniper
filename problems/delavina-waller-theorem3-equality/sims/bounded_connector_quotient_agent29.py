"""Exact diagnostics for bounded-connector quotient hardness (Agent29).
Python 3, NetworkX 3.x for planarity checks. No external input.
"""
from itertools import product, combinations
from random import Random
import networkx as nx


def instance(domains, constraints, tree):
    """Literal B cliques and A-neighborhoods (vertex labels are integers)."""
    cliques, witnesses, anchor, data = [], [], {}, {}
    def clique(size):
        start = sum(map(len, cliques))
        C = tuple(range(start, start + size))
        cliques.append(C)
        witnesses.extend((x,) for x in C)  # private leaves
        return C
    def pair(x, y):
        witnesses.append((x, y))
    for i, X in enumerate(domains):
        C = clique(1 + len(X))
        anchor[i], data[i] = C[0], dict(zip(X, C[1:]))
        witnesses.extend(combinations(C[1:], 2))
    for i, j in tree:
        s, = clique(1)
        for v in cliques[i] + cliques[j]:
            pair(s, v)
    for scope, allowed in constraints:
        assert allowed
        M = clique(len(allowed))
        witnesses.extend(combinations(M, 2))
        for u, t in zip(M, allowed):
            for i, x in zip(scope, t):
                pair(u, anchor[i])
                for y, v in data[i].items():
                    if y != x:
                        pair(u, v)
    return cliques, witnesses


def choices(C):
    yield 0, 0
    for u in C:
        yield 1 << u, 0
        yield 0, 1 << u
    for u, v in product(C, repeat=2):
        if u != v:
            yield 1 << u, 1 << v


def exact_scores(cliques, witnesses, literal=False):
    """Optimize the actual colored score, not a pre-assumed gadget state.
    Conflict-free search uses no gadget-specific pruning; literal mode also
    allows conflicting pairs and computes their exact witness multiplicities.
    """
    W = [sum(1 << x for x in s) for s in witnesses]
    opts = [list(choices(C)) for C in cliques]
    opts.sort(key=len)
    m = len(cliques)
    n = sum(map(len, cliques))
    if literal:
        best = -m
        for states in product(*opts):
            R = sum(x for x, _ in states)
            B = sum(y for _, y in states)
            c = sum(bool(w & R) and bool(w & B) for w in W)
            best = max(best, R.bit_count() + B.bit_count() - m - c)
        return best
    # Pair/hyperedge conflict test, using neighbors of each selected vertex.
    # A conflict is exactly an opposite-colored pair in a common witness.
    N = [0] * n
    for s in witnesses:
        for u in s:
            N[u] |= sum(1 << v for v in s if v != u)
    def forbidden(S):
        result = 0
        while S:
            b = S & -S
            result |= N[b.bit_length() - 1]
            S -= b
        return result
    states = []
    for O in opts:
        local = []
        for r, b in O:
            nr, nb = forbidden(r), forbidden(b)
            if not nr & b:
                local.append((r, b, nr, nb, r.bit_count() + b.bit_count()))
        local.sort(key=lambda t: -t[-1])
        states.append(local)
    caps = [0] * (m + 1)
    for i in range(m - 1, -1, -1):
        caps[i] = caps[i + 1] + states[i][0][-1]
    best = m  # one red vertex per clique is always feasible
    def dfs(i, R, B, count):
        nonlocal best
        if count + caps[i] <= best:
            return
        if i == m:
            best = max(best, count)
            return
        for r, b, nr, nb, c in states[i]:
            if not (nr & B or nb & R):
                dfs(i + 1, R | r, B | b, count + c)
    dfs(0, 0, 0, 0)
    return best - m


def sat(domains, constraints):
    return any(all(tuple(a[i] for i in scope) in allowed
                   for scope, allowed in constraints)
               for a in product(*domains))


def expanded_grid(k):
    H = nx.Graph()
    def port(i, j, side):
        if 0 < i < k-1 and 0 < j < k-1:
            return (i, j, 0 if side in 'NE' else 2)
        return (i, j, 0)
    for i, j in product(range(k), repeat=2):
        H.add_node((i,j,0))
        if 0 < i < k-1 and 0 < j < k-1:
            H.add_edge((i,j,0),(i,j,1))
            H.add_edge((i,j,1),(i,j,2))
        if i+1 < k:
            H.add_edge(port(i,j,'S'), port(i+1,j,'N'))
        if j+1 < k:
            H.add_edge(port(i,j,'E'), port(i,j+1,'W'))
    assert nx.is_connected(H) and max(dict(H.degree()).values()) <= 3
    return H


def edge(u, v):
    return tuple(sorted((u, v)))


def planar_degree_four(H):
    planar, emb = nx.check_planarity(H)
    assert planar
    seen, faces, side = set(), [], {}
    for u, v in emb.edges():
        if (u,v) in seen:
            continue
        F = emb.traverse_face(u,v,seen)
        f = len(faces)
        faces.append(F)
        for x,y in zip(F,F[1:]+F[:1]):
            side[x,y] = f
    dual = nx.Graph()
    dual.add_nodes_from(range(len(faces)))
    for u,v in H.edges():
        f,g = side[u,v], side[v,u]
        if f != g:
            dual.add_edge(f,g,original=edge(u,v))
    assert nx.is_connected(dual)
    dual_tree = {d['original'] for _,_,d in nx.minimum_spanning_edges(dual,data=True)}
    # The boundary occurrences are ordered, not merely the set of vertices.
    used_v, used_e, face_terms = set(), set(), []
    for f, F in enumerate(faces):
        terms = []
        for u,v in zip(F,F[1:]+F[:1]):
            if u not in used_v:
                used_v.add(u)
                terms.append(('v',u))
            e = edge(u,v)
            key = (e,f) if e in dual_tree else e
            if key not in used_e:
                used_e.add(key)
                terms.append(('e',e))
        assert terms
        face_terms.append(terms)
    T = nx.Graph()
    for f, terms in enumerate(face_terms):
        ds = [('d',f,j) for j in range(len(terms))]
        T.add_edges_from(zip(ds,ds[1:]))
        T.add_edges_from(zip(ds,terms))
    assert nx.is_tree(T)
    assert len(T) == 2*(len(H)+H.number_of_edges())+len(faces)-1
    Q = nx.Graph()
    for i,(u,v) in enumerate(T.edges()):
        Q.add_edge(u,('s',i)); Q.add_edge(v,('s',i))
    for i,(u,v) in enumerate(H.edges()):
        w = ('e',edge(u,v))
        for j,x in enumerate((u,v)):
            Q.add_edge(('v',x),('m',i,j)); Q.add_edge(w,('m',i,j))
    assert nx.is_connected(Q) and nx.is_bipartite(Q)
    assert nx.check_planarity(Q)[0] and max(dict(Q.degree()).values()) <= 4
    assert len(Q) == 2*len(T)-1+2*H.number_of_edges()
    return len(Q)


def cubic_quotient(H):
    E = sorted(edge(u,v) for u,v in H.edges())
    T = nx.Graph()
    T.add_edges_from((('v',e),('d',j)) for j,e in enumerate(E))
    T.add_edges_from((('d',j),('d',j+1)) for j in range(len(E)-1))
    assert nx.is_tree(T)
    Q = nx.Graph()
    for j,(u,v) in enumerate(T.edges()):
        Q.add_edge(u,('s',j)); Q.add_edge(v,('s',j))
    for u in H:
        for v in H[u]:
            Q.add_edge(('m',u),('v',edge(u,v)))
    assert nx.is_connected(Q) and nx.is_bipartite(Q)
    assert max(dict(Q.degree()).values()) <= 3
    assert len(Q) == 4*len(E)+len(H)-1
    return len(Q)


def main():
    rng = Random(20261203)
    ncases = nlit = nternary = nlemma = 0
    # Every nonempty binary relation on two binary variables.
    for mask in range(1,16):
        allowed = [x for i,x in enumerate(product(range(2),repeat=2)) if mask>>i&1]
        D = [range(2)]*2
        C = [((0,1),allowed)]
        B,W = instance(D,C,[(0,1)])
        expected = int(sat(D,C))
        assert exact_scores(B,W) == exact_scores(B,W,True) == expected
        ncases += 1; nlit += 1
    # Two independent constraints on the same pair; may be inconsistent.
    for x,y in product(range(1,16),repeat=2):
        allowed = lambda mask: [a for i,a in enumerate(product(range(2),repeat=2)) if mask>>i&1]
        D = [range(2)]*2; C = [((0,1),allowed(x)),((0,1),allowed(y))]
        B,W = instance(D,C,[(0,1)])
        assert exact_scores(B,W) == int(sat(D,C))
        ncases += 1
    # Ternary relations, random two-relation systems, and active dummy leaves.
    for _ in range(80):
        D = [range(2)]*3 + [range(1)]
        triples = list(product(range(2),repeat=3))
        C = [((0,1,2),rng.sample(triples,rng.randrange(1,9))) for _ in range(2)]
        B,W = instance(D,C,[(0,3),(1,3),(2,3)])
        assert exact_scores(B,W) == int(sat(D,C))
        ncases += 1; nternary += 1
    # Degree-three conflict-elimination lemma on literal small witness systems.
    for _ in range(180):
        B = [tuple(range(2*j,2*j+2)) for j in range(3)]
        W = [(u,) for u in range(6)]
        for _ in range(rng.randrange(12)):
            a = tuple(rng.sample(range(6),rng.randrange(2,4)))
            if len({u//2 for u in a}) <= 2:
                W.append(a)
        assert exact_scores(B,W) == exact_scores(B,W,True)
        nlemma += 1
    B = [(0,1),(2,3)]
    W = [(i,) for i in range(4)]+[(0,1,2,3)]
    assert exact_scores(B,W) == 0 and exact_scores(B,W,True) == 1
    max4 = max3 = 0
    for k in range(2,25):
        H = expanded_grid(k)
        max4 = max(max4,planar_degree_four(H))
        max3 = max(max3,cubic_quotient(H))
    print(f'PASS {ncases} literal CSP constructions ({nlit} full signed-score checks, {nternary} ternary), {nlemma} degree-three elimination checks, degree-four sharp control, 23 planar and 23 cubic quotient layouts (max orders {max4}, {max3})')


if __name__ == '__main__':
    main()
