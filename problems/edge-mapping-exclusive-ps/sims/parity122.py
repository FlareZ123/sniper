#!/usr/bin/env python3
"""Exact regular-group parity on the actual-support projection.

A122: six-witness extension + residual ordinary-transport five-cycles.
See im-results/agent122-projected-parity.md. These gates are necessary
for the actual host, not sufficient for a host to exist.

q must implement true, conj, disj, xor and eq as in the A91 CNF class.
All residual leaves and all actual tags must be represented. Ordinary
and outward must mean the actual A36 types (latent partners allowed).
"""
from itertools import product


def diagonal5(q, vertices, edge):
    """Boolean (NOT integer/mod-2 matrix) fifth-power diagonal."""
    W = tuple(vertices)
    n = len(W)
    A = [[edge(a, b) if a != b else -q.true for b in W] for a in W]

    def mul(X, Y):
        return [[q.disj(*(q.conj(X[i][k], Y[k][j])
                          for k in range(n)))
                 for j in range(n)] for i in range(n)]

    A2 = mul(A, A)
    A3 = mul(A2, A)
    return [q.disj(*(q.conj(A2[i][k], A3[k][i])
                     for k in range(n))) for i in range(n)]


def correction(q, vertices, residual, ordinary, paired, *, pure5_possible=True):
    """Parity of mixed full five-orbit cycles.

    residual(a), ordinary(a,b), paired(a,b) return propositional literals.
    ordinary is the actual directed transported-red step restricted to
    residual vertices. paired is symmetric actual L_v adjacency.
    Only skip pure5_possible if pure residual paired 5-cycles are excluded
    by a separate host theorem, NOT merely by lack of projected vertices.
    """
    W = tuple(vertices)
    def restricted(edge):
        return lambda a, b: q.conj(residual(a), residual(b), edge(a, b))
    bits = diagonal5(q, W, restricted(ordinary))
    if pure5_possible:
        bits += diagonal5(q, W, restricted(paired))
    par = -q.true
    for bit in bits:
        par = q.xor(par, bit)
    return par


def impose_parity(q, v, W, h_parity, odd, G, Q, R, F, Pa,
                  ts, ordinary, outward, blue, *, pure5_possible=True):
    """Add exact parity at one centre; h_parity = residual alpha mod 2.

    Interface matches A91 mixed8_91_corrected.py. h_parity is a Python
    boolean (known residual independence parity), not a SAT literal.
    For unknown h use the equivalent XOR with a separate h literal.
    """
    W = tuple(x for x in W if x != v)
    wit = {}
    for x in W:
        ws = [R(x, v)] + [t for i, a, t in ts[v] if a == x]
        ws += [z for (i, a, w), z in ordinary.items() if i == x and w == v]
        ws += [z for (i, a, w), z in outward.items() if i == x and w == v]
        ws += [q.conj(blue[i, a, v], F(i, a, x), Pa(v, a, x))
               for i, a, t in ts[v] if x not in (i, a)]
        ws += [z for (i, a, w), z in ordinary.items() if i == v and w == x]
        ws += [z for (i, a, w), z in outward.items() if i == v and w == x]
        wit[x] = q.conj(Q(v, x), q.disj(*ws))
    par = q.true if h_parity else -q.true
    seen = []
    for x in W:
        rep = q.conj(wit[x], *[-q.conj(wit[y], G(v, x, y)) for y in seen])
        seen.append(x)
        par = q.xor(par, rep)
    c = correction(q, W, lambda a: R(v, a),
                   lambda a, b: ordinary.get((v, a, b), -q.true),
                   lambda a, b: Pa(v, a, b), pure5_possible=pure5_possible)
    q.eq(odd[v], q.xor(par, c))


class Eval:
    """Evaluate the same literal gates on concrete truth values."""
    true = 1

    def conj(self, *xs):
        return 1 if all(x == 1 for x in xs) else -1

    def disj(self, *xs):
        return 1 if any(x == 1 for x in xs) else -1

    def xor(self, a, b):
        return 1 if a != b else -1


def slow_diagonal5(vertices, edge):
    """Independent literal walk enumeration, used for small fixtures."""
    out = []
    for x in vertices:
        endpoints = {x}
        for _ in range(5):
            endpoints = {v for u in endpoints for v in vertices if edge(u, v)}
        out.append(x in endpoints)
    return out


def component_fixture(n, cycle, residual, k=0, reverse=False):
    """Abstract paired component; only cycle/path direction geometry.
    For cycles, residual is a set of positions. For paths, k is the
    forward-prefix length (out of n-2 two-step edges).
    """
    vertices = tuple(range(n))
    pairs = {(i, i + 1) for i in range(n - 1)}
    if cycle:
        pairs.add((n - 1, 0))
        direction = -2 if reverse else 2
        steps = {(i, (i + direction) % n) for i in vertices}
    else:
        steps = {(i, i + 2) if i < k else (i + 2, i)
                 for i in range(n - 2)}
    pairs |= {(b, a) for a, b in pairs}
    # Actual ordinary residual transports are a subset of directed steps.
    steps = {(a, b) for a, b in steps if a in residual and b in residual}
    return vertices, steps, pairs


def check_fixture(n, cycle, residual, k, reverse, expected):
    V, steps, pairs = component_fixture(n, cycle, residual, k, reverse)
    q = Eval()
    lit = lambda b: 1 if b else -1
    od = diagonal5(q, V, lambda a, b: lit((a, b) in steps))
    pd = diagonal5(q, V, lambda a, b: lit(a in residual and b in residual
                                        and (a, b) in pairs))
    assert [x == 1 for x in od] == slow_diagonal5(V, lambda a,b:(a,b) in steps)
    assert [x == 1 for x in pd] == slow_diagonal5(
        V, lambda a,b:a in residual and b in residual and (a,b) in pairs)
    actual = correction(q, V, lambda a: lit(a in residual),
                        lambda a,b: lit((a,b) in steps),
                        lambda a,b: lit((a,b) in pairs)) == 1
    assert actual == expected, (n,cycle,residual,k,reverse,actual,expected)


def self_test():
    cases = 0
    # Pure cycles and valid alternating mixed/regular cycles. Include
    # pure 5 and 10 explicitly: the former must cancel, the latter
    # contributes TWO ordinary five-orbits and cancels modulo two.
    for n in range(5, 23):
        for reverse in (False, True):
            check_fixture(n, True, set(range(n)), 0, reverse, False)
            cases += 1
            if n in (6, 8, 10):
                for start in (0, 1):
                    check_fixture(n, True, set(range(start,n,2)), 0,
                                  reverse, n == 10)
                    cases += 1
                check_fixture(n, True, set(), 0, reverse, False)
                cases += 1
    # All path orientations and all residual label masks through n=7.
    # Larger paths: deterministic representative residual masks.
    for n in range(1, 15):
        masks = (range(1 << n) if n <= 7 else
                 [0, (1 << n)-1, sum(1 << i for i in range(0,n,2)),
                  sum(1 << i for i in range(1,n,2)), 1, 1 << (n-1)])
        for k in range(max(1, n-1)):
            for mask in masks:
                R = {i for i in range(n) if mask >> i & 1}
                check_fixture(n, False, R, k, False, False)
                cases += 1
    # Independent exhaustive tiny digraph check: diagonal5 equals
    # explicit walks, not a mod-2 matrix multiplication.
    q=Eval()
    V=tuple(range(3))
    arcs=[(a,b) for a,b in product(V,repeat=2) if a!=b]
    for mask in range(1 << len(arcs)):
        E={e for j,e in enumerate(arcs) if mask >> j & 1}
        d=diagonal5(q,V,lambda a,b:1 if (a,b) in E else -1)
        assert [x==1 for x in d] == slow_diagonal5(V,lambda a,b:(a,b) in E)
    print("PARITY122 PASS", cases, "component fixtures; 64 arbitrary digraphs")


if __name__ == "__main__":
    self_test()
