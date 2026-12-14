#!/usr/bin/env python3
"""Independent exact matrix replay for Agent43's continuant review.

No author code is imported.  Integer Bareiss elimination solves the whole
type-level signless system; all final matrix tests use literal sparse entries.
The 'reserved' construction uses Agent43's universal core with three layers.
The 'single' construction uses the same core and the new single-edge gadget.
Run with --single for its independent 35-matrix diagnostic; the default
preserves the original 35-case, three-layer diagnostic.
"""
from fractions import Fraction as F
from math import gcd, lcm
from collections import deque
from itertools import product
import json
import sys


def solve_integer(a, b):
    n = len(b)
    z = [list(row) + [rhs] for row, rhs in zip(a, b)]
    old = 1
    for k in range(n - 1):
        pivot = z[k][k]
        assert pivot != 0, (k, "zero pivot")
        for i in range(k + 1, n):
            a_ik = z[i][k]
            for j in range(k + 1, n + 1):
                numerator = pivot*z[i][j] - a_ik*z[k][j]
                assert numerator % old == 0
                z[i][j] = numerator // old
            z[i][k] = 0
        old = pivot
    x = [F(0)]*n
    for i in range(n - 1, -1, -1):
        x[i] = (F(z[i][n]) - sum(z[i][j]*x[j] for j in range(i+1, n)))/z[i][i]
    assert all(sum(a[i][j]*x[j] for j in range(n)) == b[i] for i in range(n))
    return x


def build_types(m, digits, kind, alphabet=None):
    q = max(digits) if alphabet is None else alphabet
    assert m >= 3 and len(digits) == m and all(1 <= d <= q for d in digits)
    if kind == "original":
        q = m
        assert max(digits) <= q
        anchors = 26*m
        baseline = anchors - q
        reserved = (0, 1)
    elif kind in ("reserved", "single"):
        assert q <= m
        baseline = 4*m + q + 1
        anchors = baseline + q + 2
        reserved = (baseline + q, baseline + q + 1)
    else:
        raise ValueError(kind)
    sizes = [m, m, m-1, m-1]
    blocks = []
    at = anchors
    for size in sizes:
        blocks.append(list(range(at, at+size)))
        at += size
    t = at
    adj = [set() for _ in range(t)]

    def edge(i, j):
        adj[i].add(j)
        adj[j].add(i)

    if kind == "original":
        for i in range(anchors):
            for j in range(anchors):
                edge(i, j)
    else:
        # Precisely the universal baseline is looped.  Selectors and reserved
        # anchors have no mutual edges or loops.
        for i in range(baseline):
            for j in range(t):
                edge(i, j)

    word = [baseline + d + 1 for d in digits]
    for k, block in enumerate(blocks):
        for i, v in enumerate(block):
            delta = 1 if i in (0, len(block)-1) else 2
            rho = int(kind != "original" and i == 0)
            ordinary_count = word[i] - delta - rho
            assert baseline <= ordinary_count <= anchors
            for j in range(ordinary_count):
                edge(v, j)
            if rho:
                edge(v, reserved[0 if k < 2 else 1])
            if i:
                edge(block[i-1], v)
    marked_pairs = [(blocks[0][0], reserved[0]), (reserved[0], blocks[0][0]),
                    (blocks[2][0], reserved[1]), (reserved[1], blocks[2][0])]
    marks = {blocks[0][0], blocks[2][0], *reserved}
    assert all(j in adj[i] for i, j in marked_pairs)
    for block in blocks:
        assert [len(adj[v]) for v in block] == word[:len(block)]
    if kind != "original":
        r = t - baseline
        assert r == 4*m + q and baseline == r + 1
        assert not marks.intersection(range(baseline))
        assert all(len(adj[v].difference(range(baseline))) <= q+1 for v in marks)
        assert baseline > 3*(q+1)
    return baseline, t, q, word, adj, blocks, marked_pairs, marks


def check(m, digits, kind="reserved", alphabet=None):
    baseline, t, q, word, adj, blocks, marked_pairs, marks = build_types(m, digits, kind, alphabet)
    mat = [[int(j in adj[i]) + (len(adj[i]) if j == i else 0)
            for j in range(t)] for i in range(t)]
    x = solve_integer(mat, [2 if i in marks else 3 for i in range(t)])
    u = [a/3 for a in x]
    assert min(u) > 0
    assert max(u) <= F(1, baseline)
    if kind != "original":
        r = t-baseline
        s = sum(u[:baseline])
        assert all(a == u[0] for a in u[:baseline])
        assert F(baseline-r, 2*baseline) <= s <= F(1, 2)

    layers = 1 if kind == "single" else 3
    n = layers*t+12
    rowpot = [u[i] for i in range(t) for _ in range(layers)]
    colpot = list(rowpot)
    support = [set() for _ in range(n)]
    markset = set(marked_pairs)
    for i, neighbors in enumerate(adj):
        for j in neighbors:
            if (i, j) not in markset:
                for layer in range(layers):
                    support[layers*i+layer].add(layers*j+layer)
    for g, (i, j) in enumerate(marked_pairs):
        extra = range(layers*t+3*g, layers*t+3*g+3)
        if kind == "single":
            R = F(1, 9)+u[i]/3-2*u[j]/3
            S = F(1, 6)-u[i]/2+u[j]/2
            T = F(2, 9)-u[i]/3+2*u[j]/3
            assert min(R, S, T) > 0
            assert 4*R+2*S+T+u[j] == 1
            assert 4*S+3*R+u[i] == 1
            assert 3*T+3*R == 1
            assert 2*(u[i]+S) == u[i]+u[j]+F(1, 3)
            assert 3*(R+u[j]) == u[i]+u[j]+F(1, 3)
            rowpot.extend([R]*3)
            colpot.extend([S, S, T])
            support[i].update(list(extra)[:2])
            for rr in extra:
                support[rr].update(extra)
                support[rr].add(j)
            continue
        z = u[i]+u[j]
        e = z/3+F(1, 9)
        f = F(2, 9)-z/3
        up_y = e-u[j]
        vp_x = e-u[i]
        assert min(e, f, up_y, vp_x) > 0
        assert up_y+vp_x == f
        assert 3*(e+f) == 1 and 3*e == z+F(1, 3)
        rowpot.extend([up_y]*3)
        colpot.extend([vp_x]*3)
        for layer in range(3):
            support[3*i+layer].update(extra)
        for rr in extra:
            support[rr].update(extra)
            support[rr].update(range(3*j, 3*j+3))
    assert len(rowpot) == len(colpot) == n
    assert min(rowpot) > 0 and min(colpot) > 0
    rows = [{c: rowpot[r]+colpot[c] for c in neighbors}
            for r, neighbors in enumerate(support)]
    assert all(sum(row.values()) == 1 for row in rows)
    colsum = [F(0)]*n
    norm = F(0)
    denominator = 1
    graph = [set() for _ in range(2*n)]
    for r, row in enumerate(rows):
        for c, value in row.items():
            assert value > 0
            colsum[c] += value
            norm += value*value
            denominator = lcm(denominator, value.denominator)
            graph[r].add(n+c)
            graph[n+c].add(r)
    assert all(value == 1 for value in colsum)
    assert norm == sum(rowpot)+sum(colpot)
    seen = {0}
    queue = deque([0])
    while queue:
        for v in graph[queue.popleft()]:
            if v not in seen:
                seen.add(v)
                queue.append(v)
    assert len(seen) == 2*n
    if kind != "original":
        # Literal permutation specified in the manuscript: pair consecutive
        # path vertices, reserve one baseline vertex per odd leftover,
        # selector and reserved anchor, then use baseline loops.  Each new
        # gadget has its own internal identity matching.
        partner = list(range(t))
        leftovers = []
        for block in blocks:
            for h in range(0, len(block)-1, 2):
                a, b = block[h], block[h+1]
                partner[a], partner[b] = b, a
            if len(block) % 2:
                leftovers.append(block[-1])
        assert len(leftovers) == 2
        external = leftovers + list(range(baseline, baseline+q+2))
        assert len(external) == q+4 < baseline
        for h, vertex in enumerate(external):
            partner[h], partner[vertex] = vertex, h
        assert sorted(partner) == list(range(t))
        assert all((i, partner[i]) not in markset for i in range(t))
        explicit = [layers*partner[i]+layer for i in range(t) for layer in range(layers)]
        explicit.extend(range(layers*t, n))
        assert sorted(explicit) == list(range(n))
        assert all(c in support[r] for r, c in enumerate(explicit))
        assert sum(rows[r][c] for r, c in enumerate(explicit)) == norm
    match = [-1]*n
    def augment(r, visited):
        for c in support[r]:
            if c in visited:
                continue
            visited.add(c)
            if match[c] == -1 or augment(match[c], visited):
                match[c] = r
                return True
        return False
    for r in range(n):
        assert augment(r, set())
    assert sum(rows[r][c] for c, r in enumerate(match)) == norm

    k_prevprev, k_prev = 0, 1
    ks = [1]
    for w in word:
        k = w*k_prev-k_prevprev
        assert k > k_prev and gcd(k, k_prev) == 1
        ks.append(k)
        k_prevprev, k_prev = k_prev, k
    witness_anchor = 2 if kind == "original" else 0
    diff_m = rows[layers*blocks[1][-1]][layers*witness_anchor] - rows[layers*blocks[0][-1]][layers*witness_anchor]
    diff_prefix = rows[layers*blocks[3][-1]][layers*witness_anchor] - rows[layers*blocks[2][-1]][layers*witness_anchor]
    assert diff_m == F((-1)**(m-1), 3*ks[m])
    assert diff_prefix == F((-1)**(m-2), 3*ks[m-1])
    assert denominator % (3*ks[m]*ks[m-1]) == 0
    recovered = []
    x, y = ks[m], ks[m-1]
    for _ in range(m):
        d = (x+y-1)//y
        recovered.append(d)
        x, y = y, d*y-x
    assert list(reversed(recovered)) == word and (x, y) == (1, 0)
    return {"kind":kind,"m":m,"alphabet":q,"digits":list(digits),
            "order":n,"edges":sum(map(len,support)),"denominator_bits":denominator.bit_length(),
            "min_potential":str(min(rowpot+colpot)),"lcd":str(denominator)}


def main():
    cases = []
    single = "--single" in sys.argv
    kind = "single" if single else "reserved"
    if single:
        for digits in ([1,2,1], [2,3,2], [3,1,3]):
            cases.append(check(3, digits, kind, alphabet=3))
    else:
        for digits in ([1,1,1], [1,2,3], [3,3,3]):
            cases.append(check(3, digits, "original"))
    # All binary words at the smallest allowed m test the marked first/end
    # vertices and the two-vertex prefix paths; larger words test selector
    # and degree variation.  This is diagnostic, not an exhaustive theorem.
    for digits in product((1,2), repeat=3):
        cases.append(check(3, digits, kind, alphabet=2))
    for m in range(3,9):
        for digits in ([1]*m, [m]*m, [1+(i % m) for i in range(m)],
                       [1+((m-1-i) % m) for i in range(m)]):
            cases.append(check(m, digits, kind, alphabet=m))
    print(json.dumps({"status":"PASS","cases":len(cases),"checks":[
        "literal positive rational row/column margins",
        "additive extension positive on all positions",
        "supported perfect matching and Frobenius equality",
        "reserved variants: explicit permutation avoids every marked edge",
        "full bipartite support connected",
        "actual entry differences 1/(3K_m) and 1/(3K_(m-1))",
        "actual lcd divisible by 3K_m K_(m-1)",
        "negative-continuant word recovered uniquely",
        "universal-core positivity bounds in new reserved-anchor construction"
    ],"results":cases}, indent=2))


if __name__ == "__main__":
    main()
