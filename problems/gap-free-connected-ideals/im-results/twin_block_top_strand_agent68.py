#!/usr/bin/env python3
"""Exact finite diagnostics for the Agent68 block, top-kernel, and rook results.
No finite computation is a premise of the all-order proofs.
Python 3 standard library only. Reproduce: python3 twin_block_top_strand_agent68.py
"""
from collections import Counter, defaultdict
from itertools import combinations, product
from math import comb
import random


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def components(mask, adj):
    while mask:
        frontier = mask & -mask
        mask ^= frontier
        comp = 0
        while frontier:
            bit = frontier & -frontier
            frontier ^= bit
            comp |= bit
            add = adj[bit.bit_length() - 1] & mask
            mask ^= add
            frontier |= add
        yield comp


def graph(n, edges):
    adj = [0] * n
    for a, b in edges:
        assert a != b
        adj[a] |= 1 << b
        adj[b] |= 1 << a
    return adj


def ranks(columns, prime):
    # sparse signed columns, arbitrary (hashable, ordered) row keys
    pivots = {}
    for col in columns:
        col = {r: v % prime for r, v in col.items() if v % prime}
        while col:
            r = max(col)
            if r not in pivots:
                inv = pow(col[r], -1, prime)
                pivots[r] = {i: (v * inv) % prime for i, v in col.items()}
                break
            scale = col[r]
            for i, v in pivots[r].items():
                x = (col.get(i, 0) - scale * v) % prime
                if x:
                    col[i] = x
                else:
                    col.pop(i, None)
    return len(pivots)


def boundary(mask):
    return {mask ^ (1 << v): (-1) ** i for i, v in enumerate(bits(mask))}


def homology(faces, prime):
    # dictionary: cardinality d -> reduced homology dimension in degree d-1
    by_d = defaultdict(list)
    for face in faces:
        by_d[face.bit_count()].append(face)
    if not by_d:
        return {}
    top = max(by_d)
    ranks_d = {d: ranks((boundary(x) for x in by_d[d]), prime)
               for d in range(1, top + 1)}
    out = {}
    for d, group in by_d.items():
        value = len(group) - ranks_d.get(d, 0) - ranks_d.get(d + 1, 0)
        assert value >= 0
        if value:
            out[d] = value
    return out


def actual_faces(adj, s):
    return [mask for mask in range(1 << len(adj))
            if all(c.bit_count() <= s for c in components(mask, adj))]


def admissible(q, types, counts, s):
    support = sum(1 << i for i, c in enumerate(counts) if c)
    for comp in components(support, q):
        if comp.bit_count() == 1 and not types[comp.bit_length() - 1]:
            continue
        if sum(counts[i] for i in bits(comp)) > s:
            return False
    return True


def weighted_hom(q, types, counts, s, prime, capped=False):
    U = sum(1 << i for i, n in enumerate(counts) if n)
    idx = list(bits(U))
    out = Counter()
    ranges = [range(min(counts[i], s + int(types[i])) if capped else counts[i])
              for i in idx]
    for local_b in product(*ranges):
        b = [0] * len(q)
        mult = 1
        for i, x in zip(idx, local_b):
            b[i] = x
            mult *= comb(counts[i] - 1, x)
        faces = []
        for T in range(1 << len(q)):
            if T & ~U:
                continue
            c = [x + int(bool(T >> i & 1)) for i, x in enumerate(b)]
            if admissible(q, types, c, s):
                faces.append(T)
        for d, h in homology(faces, prime).items():
            out[d + sum(b)] += mult * h
    return dict(out)


def expanded(q, types, counts):
    labels = [i for i, n in enumerate(counts) for _ in range(n)]
    adj = graph(len(labels), ((u, v) for u, v in combinations(range(len(labels)), 2)
                             if (types[labels[u]] if labels[u] == labels[v]
                                 else (q[labels[u]] >> labels[v]) & 1)))
    return adj, labels


def graded_formula(q, types, counts, s, prime):
    # Compute identity (4) via polynomial multiplication, rather than summing W.
    out = Counter({(0, 0): 1})
    for U in range(1, 1 << len(q)):
        if any(not counts[i] for i in bits(U)):
            continue
        idx = list(bits(U))
        ranges = [range(min(counts[i], s + int(types[i]))) for i in idx]
        for local_b in product(*ranges):
            b = [0] * len(q)
            poly = {0: 1}
            for i, x in zip(idx, local_b):
                b[i] = x
                temp = Counter()
                for a in range(x + 1, counts[i] + 1):
                    for degree, coeff in poly.items():
                        temp[a + degree] += coeff * comb(counts[i], a) * comb(a - 1, x)
                poly = dict(temp)
            faces = [T for T in range(1 << len(q)) if not T & ~U and
                     admissible(q, types,
                                [x + int(bool(T >> i & 1)) for i, x in enumerate(b)], s)]
            for d, h in homology(faces, prime).items():
                for u, coeff in poly.items():
                    assert u >= d + sum(b)
                    out[u, d + sum(b)] += coeff * h
    return dict(out)


def check_blocks():
    rng = random.Random(681415)
    checks = 0
    for case in range(52):
        m = rng.randrange(1, 5)
        sizes = tuple(rng.randrange(1, 4) for _ in range(m))
        if sum(sizes) > 9:
            continue
        types = tuple(rng.randrange(2) for _ in range(m))
        q = graph(m, ((i, j) for i, j in combinations(range(m), 2) if rng.randrange(2)))
        adj, labels = expanded(q, types, sizes)
        for s in range(1, min(4, len(adj)) + 1):
            faces = actual_faces(adj, s)
            for prime in (2, 3):
                predicted = graded_formula(q, types, sizes, s, prime)
                observed = Counter()
                reg = 0
                trunc_reg = 0
                # Independent direct chains for every induced restriction.
                for W in range(1 << len(adj)):
                    H = homology([F for F in faces if not F & ~W], prime)
                    restricted = [0] * m
                    for v in bits(W):
                        restricted[labels[v]] += 1
                    for d, h in H.items():
                        observed[W.bit_count(), d] += h
                        reg = max(reg, d)
                        if all(restricted[i] <= s + int(types[i]) for i in range(m)):
                            trunc_reg = max(trunc_reg, d)
                    assert H == weighted_hom(q, types, restricted, s, prime), (case, s, prime, W)
                    assert H == weighted_hom(q, types, restricted, s, prime, capped=True), (case, s, prime, W)
                    checks += 1
                assert predicted == dict(observed), (case, s, prime)
                assert trunc_reg == reg, (case, s, prime)
    print('Block homology (uncapped and capped), all graded Betti coefficients, regularity kernel:', checks, 'restriction/degree/field checks PASS')


def packings(adj, s, W):
    cs = [sum(1 << v for v in c) for c in combinations(list(bits(W)), s)]
    cs = [c for c in cs if len(list(components(c, adj))) == 1]
    closed = {c: c | union_neighborhood(c, adj) for c in cs}
    out = defaultdict(list)
    def visit(P, forbidden, start):
        out[len(P)].append((P, W & ~forbidden))
        for h in range(start, len(cs)):
            c = cs[h]
            if not c & forbidden:
                visit(P + (c,), forbidden | closed[c], h + 1)
    visit((), 0, 0)
    return out


def union_neighborhood(mask, adj):
    ans = 0
    for v in bits(mask):
        ans |= adj[v]
    return ans


def kernel_dim(adj, s, k, W, prime):
    ps = packings(adj, s, W)
    assert max(ps) <= k
    B = []
    for Q, A in ps[k - 1]:
        for tup in combinations(list(bits(A)), s):
            c = sum(1 << v for v in tup)
            if len(list(components(c, adj))) > 1:
                B.append({(Q, r): coeff for r, coeff in boundary(c).items()})
    M = []
    for P, A in ps[k]:
        if A:
            continue
        col = {}
        for i, c in enumerate(P):
            Q = P[:i] + P[i + 1:]
            for r, coeff in boundary(c).items():
                col[Q, r] = (-1) ** (s * i) * coeff
        M.append(col)
    return len(M) - ranks(B + M, prime) + ranks(B, prime)


def check_kernel():
    rng = random.Random(681416)
    cases = []
    for n in range(3, 10):
        for _ in range(15):
            p = rng.choice((0.2, 0.4, 0.6, 0.8))
            cases.append(graph(n, ((a, b) for a, b in combinations(range(n), 2) if rng.random() < p)))
    # Include the classical C7 top example and two disjoint cliques.
    cases.append(graph(7, ((i, (i + 1) % 7) for i in range(7))))
    cases.append(graph(8, ((i, j) for i, j in combinations(range(8), 2) if i // 4 == j // 4)))
    checks = nonzero = 0
    for adj in cases:
        n = len(adj)
        W_all = (1 << n) - 1
        D1 = actual_faces(adj, 1)
        for prime in (2, 3):
            # Exact R2 on all induced restrictions.
            k = max((max(homology([F for F in D1 if not F & ~W], prime), default=0)
                     for W in range(1 << n)), default=0)
            k = max(2, k)
            for s in (2, 3, 4):
                if k * s > n:
                    continue
                Ds = actual_faces(adj, s)
                Ws = [W_all] + [rng.randrange(1 << n) for _ in range(8)]
                for W in Ws:
                    H = homology([F for F in Ds if not F & ~W], prime)
                    expected = H.get(k * s, 0)
                    got = kernel_dim(adj, s, k, W, prime)
                    assert expected == got, (adj, s, k, W, prime, expected, got)
                    checks += 1
                    nonzero += bool(got)
    print('Extreme-strand kernel:', checks, 'restriction/degree/field checks PASS;', nonzero, 'nonzero top strands')


def signed_partitions(capacities):
    B = sum(capacities)
    def visit(remaining, rows, i):
        if i == len(capacities):
            seq = tuple(x for row in rows for x in row) + remaining
            assert len(remaining) == 1
            inv = sum(a > b for h, a in enumerate(seq) for b in seq[h + 1:])
            facet = tuple((r, c) for r, row in enumerate(rows) for c in row)
            yield facet, (-1) ** inv
            return
        for row in combinations(remaining, capacities[i]):
            selected = set(row)
            yield from visit(tuple(c for c in remaining if c not in selected), rows + (row,), i + 1)
    yield from visit(tuple(range(B + 1)), (), 0)


def check_rook():
    checks = 0
    for a, s in ((2, 1), (2, 2), (2, 3), (2, 4), (3, 1), (3, 2), (3, 3), (4, 1), (4, 2)):
        for capacities in ((s,) * a, (s - 1,) + (s,) * (a - 1)):
            B = sum(capacities)
            chain = list(signed_partitions(capacities))
            assert chain and len({F for F, _ in chain}) == len(chain)
            bdry = Counter()
            for F, c in chain:
                assert len(F) == B and len({j for _, j in F}) == B
                assert all(sum(r == i for r, _ in F) == capacities[i] for i in range(a))
                for h in range(len(F)):
                    bdry[F[:h] + F[h + 1:]] += c * (-1) ** h
            assert not any(bdry.values()), (a, s, capacities)
            checks += len(chain)
            # Independent unique-coface obstruction in the zero-spare case.
            if capacities[0] == s - 1:
                assert all(sum(r == 0 for r, _ in F) == s - 1 for F, _ in chain)
    print('Rook blank-column integral cycles:', checks, 'oriented facets PASS')
    for a, n in ((2, 2), (2, 3), (2, 4), (2, 5), (3, 3), (3, 4), (3, 6)):
        adj = graph(a * n, ((i, j) for i, j in combinations(range(a*n), 2)
                            if i // n == j // n or i % n == j % n))
        for s in range(1, n // a + 1):
            if n < a*s:
                continue
            Ds = actual_faces(adj, s)
            H = homology(Ds, 2)
            assert max(H, default=0) == a*s - int(n == a*s), (a, n, s, H)
    print('Rook literal full-chain boundary cases PASS')


if __name__ == '__main__':
    check_blocks()
    check_kernel()
    check_rook()
