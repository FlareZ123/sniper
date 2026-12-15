#!/usr/bin/env python3
"""Exact ternary-five residual tests; optionally generate the Lean certificate data.

No numerical solver, randomized choices, or external dependencies. Vertex IDs
are base-three words, most significant coordinate first. Every graph shape is
classified up to simultaneous owner-pair relabeling and interchange of B/P.
"""
from collections import Counter
from functools import reduce
from itertools import combinations, combinations_with_replacement, permutations, product
from operator import and_, or_
import argparse
import time

V = list(product(range(3), repeat=5))
N = len(V)
FULL = (1 << N) - 1


def bits(mask):
    while mask:
        v = mask & -mask
        mask ^= v
        yield v.bit_length() - 1


def bitmask(ids):
    return sum(1 << i for i in set(ids))


def vertex(word):
    return reduce(lambda a, b: 3*a+b, word, 0)


def adj(x, y):
    return all(a != b for a, b in zip(V[x], V[y]))


EDGES = [bitmask(y for y in range(N) if adj(x, y)) for x in range(N)]
CLOSED = [m | (1 << x) for x, m in enumerate(EDGES)]


def independent_subset(mask, k):
    if k == 0:
        return []
    if mask.bit_count() < k:
        return None
    for i in bits(mask):
        mask &= ~(1 << i)
        result = independent_subset(mask & ~EDGES[i], k-1)
        if result is not None:
            return [i] + result
    return None


def minimize(masks):
    out = []
    for m in sorted(set(masks), key=lambda x: (x.bit_count(), x)):
        if not any(z & m == z for z in out):
            out.append(m)
    return out


def solve(clauses, conflicts):
    """Independent hitting set; None means exact exhaustive rejection.

    At each node choose a smallest restricted positive clause. Branch on its
    first chosen witness, so earlier candidates may be excluded in later
    branches. Remove only clauses satisfied by the witness. The reduced
    clauses determine the future problem, so memoizing their tuple is sound.
    """
    calls = 0
    memo = set()

    def rec(U, avail):
        nonlocal calls
        calls += 1
        if not U:
            return []
        U = tuple(sorted({m & avail for m in U}))
        if not U[0] or U in memo:
            return None
        clause = min(U, key=int.bit_count)
        for j in bits(clause):
            v = 1 << j
            result = rec(tuple(m for m in U if not m & v), avail & ~(v | conflicts[j]))
            if result is not None:
                return [j] + result
            avail &= ~v
        memo.add(U)
        return None

    return rec(tuple(clauses), (1 << len(conflicts))-1), calls


def constraints(X, b):
    """Eligible A cells and initial clauses from independent (b-1)-subsets of X."""
    xm = bitmask(X)
    cm = FULL ^ xm
    for i in X:
        cm &= ~EDGES[i]
    C = list(bits(cm))
    pos = {j:i for i,j in enumerate(C)}

    def project(mask):
        return bitmask(pos[i] for i in bits(mask & cm))

    E = [project(EDGES[i]) for i in C]
    cl = [project(a) for a in CLOSED]
    T = 0
    for I in combinations(X, b-1):
        if any(EDGES[i] >> j & 1 for i,j in combinations(I,2)):
            continue
        m = FULL ^ xm
        for i in I:
            m &= ~EDGES[i]
        T |= m
    return C, E, cl, T


def reject_embedding(X, b):
    C, E, cl, T = constraints(X, b)
    M = minimize(cl[i] for i in bits(T))
    calls = 0
    rounds = 0
    while True:
        W, count = solve(M, E)
        calls += count
        rounds += 1
        if W is None:
            return True, calls, rounds
        A = [C[i] for i in W]
        H = FULL
        for a in A:
            H &= ~CLOSED[a]
        assert bitmask(X) & H == bitmask(X)
        assert not any(adj(i, j) for i,j in combinations(A,2))
        I = independent_subset(H, b)
        if I is None:
            print('COUNTEREXAMPLE', 'X',X,'A',A,'H',list(bits(H)),flush=True)
            return False, calls, rounds
        # All true counterexamples must delete some vertex of this I.
        m = reduce(or_, (cl[i] for i in I), 0)
        assert all(not(m >> j & 1) for j in W)
        M = minimize(M + [m])


def partitions(n, q):
    """Restricted-growth words: one representative per partition into <=q blocks."""
    def rec(p, largest):
        if len(p) == n:
            yield tuple(p)
            return
        for x in range(min(largest+2, q)):
            yield from rec(p+[x], max(x,largest))
    yield from rec([0], 0)


def shape_orbits(b):
    pairs = list(combinations(range(b),2))
    allp = list(permutations(range(b)))
    pairidx = {p:i for i,p in enumerate(pairs)}
    transforms = [[pairidx[tuple(sorted((p[i],p[j])))] for i,j in pairs] for p in allp]

    def transform(mask, t):
        return bitmask(t[i] for i in bits(mask))

    def edges(u,v):
        return {(i,j) for k,(i,j) in enumerate(pairs) if u>>k&1} | {(i+b,j+b) for k,(i,j) in enumerate(pairs) if v>>k&1} | {(i,i+b) for i in range(b)}

    def admissible(g):
        e = {p for k,p in enumerate(pairs) if g>>k&1}
        return all(any(i in p for p in e) for i in range(b)) and not any(all(p in e for p in combinations(I,2)) for I in combinations(range(b),4))

    gs = [g for g in range(1<<len(pairs)) if admissible(g)]
    images = {g:[transform(g,t) for t in transforms] for g in gs}
    for u,v in combinations_with_replacement(gs,2):
        if min(tuple(sorted(x)) for x in zip(images[u],images[v])) != (u,v):
            continue
        e = edges(u,v)
        if any(all(p not in e for p in combinations(I,2)) for I in combinations(range(2*b),b)):
            continue
        yield u,v,e


def embeddings(b, e):
    pp = list(combinations(range(2*b),2))
    target = bitmask(k for k,p in enumerate(pp) if p not in e)
    colorings = [p for p in partitions(2*b,3) if all(p[i]!=p[j] for i,j in e)]
    masks = [bitmask(k for k,(i,j) in enumerate(pp) if p[i]==p[j]) for p in colorings]
    if reduce(or_,masks,0) != target:
        return
    for inds in combinations_with_replacement(range(len(colorings)),5):
        if reduce(or_,(masks[i] for i in inds),0) != target:
            continue
        if reduce(and_,(masks[i] for i in inds),target) != 0:
            continue
        X = [vertex(colorings[i][r] for i in inds) for r in range(2*b)]
        assert len(set(X)) == 2*b
        assert all(adj(X[i],X[j]) == ((i,j) in e) for i,j in pp)
        yield X


def verify(b):
    start = time.monotonic()
    count = Counter()
    calls = Counter()
    rounds = Counter()
    maxcalls = 0
    for u,v,e in shape_orbits(b):
        count[u,v] = 0
        for X in embeddings(b,e):
            ok,c,r = reject_embedding(X,b)
            assert ok, ('Counterexample!',b,u,v,X)
            count[u,v] += 1
            calls[u,v] += c
            rounds[r] += 1
            maxcalls = max(maxcalls,c)
    print('pairs',b,'shape orbits',len(count),'embeddings',sum(count.values()),'shape counts',dict(count),flush=True)
    print('exact calls',sum(calls.values()),'max',maxcalls,'round histogram',dict(rounds),'seconds',round(time.monotonic()-start,3),flush=True)
    return count


def kernel_data():
    """Generate a pure-data rejection tree for the second normalized prism.

    Each node chooses an unhit necessary clause, branches on *all* available
    witnesses (not first-witness exclusions), and forbids their neighbors.
    The Lean checker checks the literal completeness of each node, so neither
    this generator nor its choice of clauses needs to be trusted.
    """
    X = [0,121,242,134,216,13]
    C, E, cl, T = constraints(X,3)
    bymask = {}
    for y in bits(T):
        bymask.setdefault(cl[y], y)
    M = minimize(bymask)
    ys = [bymask[m] for m in M]
    used = set()
    nodes = 0

    def rec(avail,U):
        nonlocal nodes
        nodes += 1
        assert U, 'unexpected hitting set'
        c = min(U, key=lambda j:(M[j]&avail).bit_count())
        used.add(c)
        out = []
        for j in bits(M[c]&avail):
            out.append((C[j], rec(avail & ~E[j], [i for i in U if not M[i]>>j&1])))
        return ys[c],out

    tree = rec((1<<len(C))-1,list(range(len(M))))
    usedys = [ys[i] for i in sorted(used)]

    def actual(mask):
        return bitmask(C[j] for j in bits(mask))

    def lean(t):
        y,ch = t
        return f'.node {y} ['+', '.join(f'({a}, {lean(k)})' for a,k in ch)+']'

    data = 'def ys : List Nat := ['+', '.join(map(str,usedys))+']\n'
    data += 'def es : List (Nat × BitVec 243) := [\n'+',\n'.join(f'  ({C[i]}, {actual(E[i])}#243)' for i in range(len(C)))+']\n'
    data += 'def cs : List (Nat × BitVec 243) := [\n'+',\n'.join(f'  ({y}, {actual(cl[y])}#243)' for y in usedys)+']\n'
    data += 'set_option maxRecDepth 100000 in\nset_option maxHeartbeats 0 in\ndef tree : Cert := '+lean(tree)+'\n'
    return data,nodes,len(usedys)


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--lean-template')
    p.add_argument('--lean-output')
    args = p.parse_args()
    c3 = verify(3)
    c4 = verify(4)
    assert sum(c3.values()) == 4 and len(c3) == 1
    assert len(c4) == 18 and sum(c4.values()) == 3016
    assert {k:v for k,v in c4.items() if v} == {(12,51):1324,(13,19):1324,(13,23):112,(13,51):197,(15,15):6,(15,27):29,(30,45):24}
    if args.lean_template or args.lean_output:
        assert args.lean_template and args.lean_output
        data,nodes,used = kernel_data()
        template = open(args.lean_template,encoding='utf-8').read()
        assert template.count('-- GENERATED DATA HERE') == 1
        open(args.lean_output,'w',encoding='utf-8').write(template.replace('-- GENERATED DATA HERE',data))
        print('Lean certificate: nodes',nodes,'clauses',used,flush=True)
