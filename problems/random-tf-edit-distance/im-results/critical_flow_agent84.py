"""Exact rational allocation and critical-bridge cone membership (standard library)."""
from collections import deque
from fractions import Fraction
from itertools import product
import random
from math import lcm


def maxflow(vertices, edges, source, sink):
    """Return exact flow value and original edge flows; no floating point."""
    cap = {u: {} for u in vertices}
    orig = {}
    for u, v, c in edges:
        c = Fraction(c)
        if c < 0:
            raise ValueError("negative capacity")
        cap[u][v] = cap[u].get(v, Fraction(0)) + c
        cap[v].setdefault(u, Fraction(0))
        orig[u, v] = orig.get((u, v), Fraction(0)) + c
    value = Fraction(0)
    while True:
        parent = {source: None}
        todo = deque([source])
        while todo and sink not in parent:
            u = todo.popleft()
            for v, c in cap[u].items():
                if c > 0 and v not in parent:
                    parent[v] = u
                    todo.append(v)
        if sink not in parent:
            break
        v, aug = sink, None
        while v != source:
            u = parent[v]
            aug = cap[u][v] if aug is None else min(aug, cap[u][v])
            v = u
        v = sink
        while v != source:
            u = parent[v]
            cap[u][v] -= aug
            cap[v][u] += aug
            v = u
        value += aug
    return value, {(u, v): c - cap[u][v] for (u, v), c in orig.items()}


def critical_graph(l, weights):
    """weights maps nonempty subset bitmasks to nonnegative rational masses.
    Total need not be 1. Return implication edges and exact allocation.
    Raise ValueError on an unbalanced input.
    """
    if l < 1:
        raise ValueError("empty vertex set")
    weights = {m: Fraction(w) for m, w in weights.items() if w != 0}
    if any(m <= 0 or m >= (1 << l) or w < 0 for m, w in weights.items()):
        raise ValueError("invalid support or mass")
    total = sum(weights.values(), Fraction(0))
    if total <= 0:
        raise ValueError("zero mass")
    source, sink = ('s',), ('t',)
    roots = [('v', i) for i in range(l)]
    feats = [('f', m) for m in weights]
    arcs = [(source, ('f', m), w) for m, w in weights.items()]
    arcs += [(('f', m), ('v', i), total) for m in weights
             for i in range(l) if m >> i & 1]
    arcs += [(v, sink, total/l) for v in roots]
    value, flow = maxflow([source, sink] + feats + roots, arcs, source, sink)
    if value != total:
        raise ValueError("unbalanced weights")
    graph = set()
    alloc = {}
    for m in weights:
        for i in range(l):
            if not (m >> i & 1):
                continue
            a = flow[('f', m), ('v', i)]
            alloc[m, i] = a
            if a > 0:
                graph.update((i, j) for j in range(l) if j != i and m >> j & 1)
    return sorted(graph), alloc


def critical_masks(l, graph):
    """Only for small-instance tests; enumerate forward-closed sets."""
    return [s for s in range(1 << l)
            if all(not (s >> i & 1) or s >> j & 1 for i, j in graph)]


def in_cone(z, graph):
    """Decide all critical cap inequalities by one exact max flow."""
    z = [Fraction(x) for x in z]
    if sum(z) != 0:
        raise ValueError("not a bridge")
    total = sum(x for x in z if x > 0)
    if total == 0:
        return True
    source, sink = -1, -2
    edges = [(source, i, x) for i, x in enumerate(z) if x > 0]
    edges += [(i, sink, -x) for i, x in enumerate(z) if x < 0]
    edges += [(i, j, total) for i, j in graph if i != j]
    value, _ = maxflow([source, sink] + list(range(len(z))), edges, source, sink)
    return value == total


def compositions(total, k):
    if k == 1:
        yield (total,)
    else:
        for x in range(total + 1):
            for t in compositions(total-x, k-1):
                yield (x,) + t


def realize_preorder(sizes, quotient_arcs):
    """Integer type multiplicities at p=1/2 realizing the given DAG of SCCs.
    Caller supplies a DAG on blocks; arcs may be any presentation of its order.
    """
    if not sizes or any(m < 1 for m in sizes):
        raise ValueError("bad SCC sizes")
    l = sum(sizes)
    blocks = []
    for m in sizes:
        start = sum(map(len, blocks))
        blocks.append(list(range(start, start + m)))
    q = sorted(set(quotient_arcs))
    if any(i == j or min(i,j)<0 or max(i,j)>=len(sizes) for i,j in q):
        raise ValueError("bad quotient arc")
    reach = [set() for _ in sizes]
    for i,j in q:
        reach[i].add(j)
    for k in range(len(sizes)):
        for i in range(len(sizes)):
            if k in reach[i]:
                reach[i].update(reach[k])
    if any(i in reach[i] for i in range(len(sizes))):
        raise ValueError("quotient must be acyclic")
    eps = Fraction(1,10*l)
    pair = {}
    diag = {}
    implied = set()
    allocations = {}
    external = {i: [] for i in range(l)}
    for i,j in q:
        u,v = blocks[i][0], blocks[j][0]
        external[u].append(v)
    for B in blocks:
        c = Fraction(len(B)-1,2)
        r = (1-c*eps*eps)/(1+c*eps*eps)
        a = 2*eps/(1+c*eps*eps)
        for u in B:
            for v in B:
                if u<v:
                    pair[u,v] = a
                    allocations[u,v] = (Fraction(1,2),Fraction(1,2))
                    implied.update([(u,v),(v,u)])
            s = len(external[u])*eps*eps
            diag[u] = r*(1-s)/(1+s)
            b = r*2*eps/(1+s)
            for v in external[u]:
                ij = tuple(sorted((u,v)))
                pair[ij] = b
                allocations[ij] = (Fraction(int(u<v)),Fraction(int(v<u)))
                implied.add((u,v))
    scale = lcm(*(x.denominator for x in list(diag.values())+list(pair.values())))
    types = {1<<u: int(scale*(diag[u]-sum(w for ij,w in pair.items() if u in ij)))
             for u in range(l)}
    assert all(x>0 for x in types.values())
    for (u,v), w in pair.items():
        types[(1<<u)|(1<<v)] = int(scale*w)
    weights = {}
    for s in range(1,1<<l):
        w = sum(a for m,a in types.items() if m&s==s)
        if w:
            weights[s] = w*w
    assert sum(weights.values())==l*scale*scale
    vertex = [int(scale*diag[u])**2 for u in range(l)]
    for (u,v),w in pair.items():
        au,av = allocations[u,v]
        mass = int(scale*w)**2
        vertex[u]+=au*mass
        vertex[v]+=av*mass
    assert vertex==[scale*scale]*l
    return types, weights, sorted(implied), scale


def exact_test():
    checks = 0
    accepted = 0
    cone_checks = 0
    rng = random.Random(84)
    for l, total in [(1, 1), (2, 4), (3, 6), (4, 4)]:
        for amounts in compositions(total, (1 << l)-1):
            weights = {m: a for m, a in enumerate(amounts, 1) if a}
            vals = [sum(a for m, a in weights.items() if m & s == m)
                    for s in range(1 << l)]
            balanced = all(l*v <= total*s.bit_count() for s, v in enumerate(vals))
            checks += 1
            try:
                graph, alloc = critical_graph(l, weights)
            except ValueError:
                assert not balanced
                continue
            assert balanced
            accepted += 1
            critical = [s for s, v in enumerate(vals) if l*v == total*s.bit_count()]
            assert critical == critical_masks(l, graph)
            for m, w in weights.items():
                assert sum(a for (r, i), a in alloc.items() if r == m) == w
            for i in range(l):
                assert sum(a for (m, j), a in alloc.items() if j == i) == Fraction(total,l)
            for _ in range(4):
                z = [rng.randint(-5, 5) for i in range(l-1)]
                z.append(-sum(z))
                explicit = all(sum(z[i] for i in range(l) if s >> i & 1) <= 0
                               for s in critical)
                assert in_cone(z, graph) == explicit
                cone_checks += 1
    realizations=0
    for k in range(1,5):
        poss=[(i,j) for i in range(k) for j in range(i+1,k)]
        for flags in product([0,1], repeat=len(poss)):
            arcs=[a for a,f in zip(poss,flags) if f]
            for sizes in ([1]*k,[1+(i%2) for i in range(k)]):
                _, weights, expected, _=realize_preorder(sizes,arcs)
                l=sum(sizes)
                graph,_=critical_graph(l,weights)
                assert critical_masks(l,graph)==critical_masks(l,expected)
                realizations+=1
    print(f'PASS: {checks} exact mass arrays; {accepted} balanced; {cone_checks} bridge checks; {realizations} preorder realizations')


if __name__ == '__main__':
    exact_test()
