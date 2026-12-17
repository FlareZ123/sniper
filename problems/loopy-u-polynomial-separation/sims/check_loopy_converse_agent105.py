#!/usr/bin/env python3
"""Exact 26-vertex converse certificate, independent direct factor elimination.
The universal loopy equality is proved in the accompanying manuscript.
"""
from fractions import Fraction
from itertools import combinations, permutations, product
from math import prod

I = range(4)
M = (((0, 1), (2, 3)), ((0, 2), (1, 3)), ((0, 3), (1, 2)))
D = tuple(combinations(I, 2))
ROOT = tuple(range(4))
MATCH = tuple(range(11, 14))
P = dict(zip(D, range(14, 20)))
T = dict(zip(D, range(20, 26)))
GADGETS = ((), ((1, 4), (4, 5)), ((2, 6), (2, 7), (6, 7)),
           ((3, 8), (3, 9), (3, 10)))
N = 26

def parity(p):
    return sum(a > b for i, a in enumerate(p) for b in p[i+1:]) % 2

def sign(m, a):
    if not all(sum(x in a for x in e) == 1 for e in m):
        return None
    mate = {x: y for u, v in m for x, y in ((u, v), (v, u))}
    return parity(a + tuple(mate[x] for x in a))

def edges(side, decorate=True):
    E = [e for g in GADGETS for e in g] if decorate else []
    for d in D:
        for i in d:
            E.extend(((i, P[d]), (i, T[d])))
        E.append((MATCH[next(j for j, m in enumerate(M) if d in m)], P[d]))
        E.append((MATCH[next(j for j, m in enumerate(M) if sign(m, d) == side)], T[d]))
    for d, e in M:
        E.append((P[d], P[e]))
    assert all(u != v for u, v in E)
    E = [tuple(sorted(e)) for e in E]
    assert len(E) == len(set(E)) == (47 if decorate else 39)
    return set(E)

def check_graphs():
    for side in (0, 1):
        E = edges(side)
        reached = {0}
        while True:
            new = reached | {v for u, v in E if u in reached} | {u for u, v in E if v in reached}
            if new == reached:
                break
            reached = new
        assert reached == set(range(N))
        for pi in permutations(I):
            md = lambda d: tuple(sorted(pi[i] for i in d))
            mm = lambda m: tuple(sorted(md(d) for d in m))
            act = {i: pi[i] for i in I}
            act.update({MATCH[j]: MATCH[M.index(mm(m))] for j, m in enumerate(M)})
            act.update({P[d]: P[md(d)] for d in D})
            act.update({T[d]: T[md(d)] for d in D})
            assert {tuple(sorted((act[u], act[v]))) for u, v in edges(side, False)} == edges(side ^ parity(pi), False)

def component_evaluation(E, fixed, weights, mono, exclude_fixed_weights=False):
    """Independent exact variable elimination from an edge list."""
    fixed = tuple(fixed)
    vertices = {v for e in E for v in e} | set(fixed)
    free = vertices - set(fixed)
    q = len(weights)
    factors = []
    while free:
        component = {min(free)}
        while True:
            new = component | {v for u, v in E if u in component and v in free} | {u for u, v in E if v in component and u in free}
            if new == component:
                break
            component = new
        free -= component
        C = tuple(sorted(component))
        CE = sorted(e for e in E if any(v in component for v in e))
        B = tuple(v for v in fixed if any(v in e for e in CE))
        table = {}
        for a in product(range(q), repeat=len(B)):
            total = 0
            for b in product(range(q), repeat=len(C)):
                col = dict(zip(B + C, a + b))
                total += prod(weights[i] for i in b) * prod(mono[col[u]] if col[u] == col[v] else 1 for u, v in CE)
            table[a] = total
        factors.append((tuple(fixed.index(v) for v in B), table))
    FE = [(fixed.index(u), fixed.index(v)) for u, v in E if u in fixed and v in fixed]
    def evaluate(a):
        base = 1 if exclude_fixed_weights else prod(weights[i] for i in a)
        base *= prod(mono[a[u]] if a[u] == a[v] else 1 for u, v in FE)
        return base * prod(table[tuple(a[i] for i in loc)] for loc, table in factors)
    return evaluate

def direct_tutte(side, w=(1, 2, 3, 4), b=2):
    ev = component_evaluation(edges(side), ROOT + MATCH, w, (b,) * len(w))
    return sum(ev(a) for a in product(range(len(w)), repeat=7))

def det(A):
    return sum((-1)**parity(p) * prod(A[i][p[i]] for i in range(len(A))) for p in permutations(range(len(A))))

def rooted_functions(w, b):
    q = len(w)
    S = sum(w)
    c = [w[i] * (b[i] - 1) for i in range(q)]
    V = sum(w[i] * c[i] for i in range(q))
    formula = [[1, S*S+V+S*x+x*x, S*S+V+2*S*x+(b[i]+2)*x*x, (S+x)**3] for i, x in enumerate(c)]
    for j in I:
        ev = component_evaluation(set(GADGETS[j]), (j,), w, b, True)
        assert [ev((i,)) for i in range(q)] == [row[j] for row in formula]
    return formula

def hub(C, side, w, b):
    ev = component_evaluation(edges(side, False), ROOT + MATCH, w, b, True)
    return sum(prod(w[i] for i in a) * ev(C+a) for a in product(range(len(w)), repeat=3))

def main():
    check_graphs()
    w = (1, 2, 3, 4)
    b = (2,) * 4
    F = rooted_functions(w, b)
    assert F == [[1,141,154,1331],[1,154,186,1728],[1,169,226,2197],[1,186,274,2744]]
    assert det(F) == 240
    H = [hub(tuple(I), side, w, b) for side in (0, 1)]
    assert H == [7046574119816400000, 7046567130834360000]
    delta = prod(w) * det(F) * (H[0] - H[1])
    Z = [direct_tutte(side) for side in (0, 1)]
    assert Z[0] - Z[1] == delta == 40256536550400000
    b2 = tuple(map(Fraction, (2, 3, 5, 7)))
    w2 = tuple(x/(x-1) for x in b2)
    F2 = rooted_functions(w2, b2)
    assert det(F2) == 0
    print('n=26 m=47, both simple and connected; all 48 parity transports pass')
    print('rooted matrix:', F, 'determinant:', det(F))
    print('parity gadget:', H, 'difference:', H[0] - H[1])
    print('direct full 4-color sums:', Z, 'difference:', delta)
    print('loopy-specialized rooted determinant:', det(F2))
    print('PASS: exact ordinary U inequality certificate')

if __name__ == '__main__':
    main()
