"""Standalone exact verifier for the order-27 degree-nine trace theorem.

Python standard library only.  The adjacent .json.gz.b64 file contains literal
integer-weight certificates.  No optimizer or cached enumeration is used by
this verifier.  Default: verify all inequalities and regenerate the exhaustive
family coverage.  --certificates-only skips only the family enumeration.
"""

import base64
from collections import Counter, defaultdict
from fractions import Fraction
from functools import reduce
import gzip
from itertools import combinations
import json
from pathlib import Path
import sys
from time import monotonic

ALL = 511
TRIPLES = tuple(s for s in range(512) if s.bit_count() == 3)
POSITION = {s: i for i, s in enumerate(TRIPLES)}
BALANCED = tuple(s for s in range(512) if s.bit_count() == 4)
CAP = (18, 12, 8, 5, 3, 1, 0)


def bits(x):
    while x:
        z = x & -x
        yield z.bit_length() - 1
        x ^= z


FORBIDDEN = tuple(sum(1 << j for j, s in enumerate(BALANCED)
                      if not a & s or not a & (ALL ^ s))
                  for a in TRIPLES)
FOUR_MONO = tuple(sum(1 << j for j, s in enumerate(BALANCED)
                      if not a & s or not a & (ALL ^ s))
                  for a in BALANCED)
ALL_BALANCED = (1 << len(BALANCED)) - 1


def easy(f):
    m = f.bit_count()
    if m >= 18:
        return True
    bad = 0
    for i in bits(f):
        bad |= FORBIDDEN[i]
    good = ALL_BALANCED ^ bad
    g = good.bit_count()
    if m * 6 + g > 17 * 6:
        return True
    if not g:
        return False
    k = max((good & p).bit_count() for p in FOUR_MONO)
    return not k or m * k + g > 17 * k


def common(f):
    return reduce(int.__and__, (TRIPLES[i] for i in bits(f)), ALL)


def triple_structure(f):
    edges = {TRIPLES[i] for i in bits(f)}
    degree = [0] * 9
    codegree = [[0] * 9 for _ in range(9)]
    for edge in edges:
        vertices = tuple(bits(edge))
        for i in vertices:
            degree[i] += 1
            for j in vertices:
                codegree[i][j] += 1
    signature = tuple((degree[i], tuple(sorted((degree[j], codegree[i][j])
                                              for j in range(9) if j != i)))
                      for i in range(9))
    return edges, degree, codegree, signature


def triple_key(structure):
    return tuple(sorted(structure[3]))


def triple_isomorphic(a, b):
    ea, da, ca, sa = a
    eb, db, cb, sb = b
    pools = [tuple(j for j in range(9) if sa[i] == sb[j]) for i in range(9)]
    if any(not p for p in pools):
        return False
    order = sorted(range(9), key=lambda i: (len(pools[i]), -da[i]))
    mapping = {}

    def extend(k, used):
        if k == 9:
            return True
        i = order[k]
        for j in pools[i]:
            if used >> j & 1:
                continue
            if any(ca[i][x] != cb[j][y] for x, y in mapping.items()):
                continue
            if any(((1 << i | 1 << x | 1 << z) in ea) !=
                   ((1 << j | 1 << mapping[x] | 1 << mapping[z]) in eb)
                   for x, z in combinations(mapping, 2)):
                continue
            mapping[i] = j
            if extend(k + 1, used | 1 << j):
                return True
            del mapping[i]
        return False

    return extend(0, 0)


def maximal_intersecting():
    adjacency = tuple(sum(1 << j for j, b in enumerate(TRIPLES)
                          if i != j and a & b)
                      for i, a in enumerate(TRIPLES))

    def bron_kerbosch(r, p, x):
        if not p and not x:
            yield r
            return
        pivot = max(bits(p | x), key=lambda j: (p & adjacency[j]).bit_count())
        for i in bits(p & ~adjacency[pivot]):
            q = 1 << i
            yield from bron_kerbosch(r | q, p & adjacency[i], x & adjacency[i])
            p ^= q
            x |= q

    return list(bron_kerbosch(0, (1 << len(TRIPLES)) - 1, 0))


def graph_structure(n, edges):
    adjacency = [0] * n
    for i, j in edges:
        adjacency[i] |= 1 << j
        adjacency[j] |= 1 << i
    degree = tuple(a.bit_count() for a in adjacency)
    signature = tuple((degree[i], tuple(sorted(
        (degree[j], bool(adjacency[i] >> j & 1),
         (adjacency[i] & adjacency[j]).bit_count())
        for j in range(n) if j != i))) for i in range(n))
    return adjacency, degree, signature


def graph_isomorphic(a, b):
    aa, da, sa = a
    ab, db, sb = b
    n = len(aa)
    pools = [tuple(j for j in range(n) if sa[i] == sb[j]) for i in range(n)]
    if any(not p for p in pools):
        return False
    order = sorted(range(n), key=lambda i: (len(pools[i]), -da[i]))
    mapping = {}

    def extend(k, used):
        if k == n:
            return True
        i = order[k]
        for j in pools[i]:
            if used >> j & 1:
                continue
            if any(bool(aa[i] >> x & 1) != bool(ab[j] >> y & 1)
                   for x, y in mapping.items()):
                continue
            mapping[i] = j
            if extend(k + 1, used | 1 << j):
                return True
            del mapping[i]
        return False

    return extend(0, 0)


def star_representatives():
    representatives = [[]]
    expected = {2: 2, 3: 4, 4: 11, 5: 34, 6: 156, 7: 1044, 8: 12346}
    for n in range(2, 9):
        out = []
        groups = defaultdict(list)
        for edges in representatives:
            for s in range(1 << (n - 1)):
                enlarged = edges + [(i, n - 1) for i in range(n - 1) if s >> i & 1]
                st = graph_structure(n, enlarged)
                key = tuple(sorted(st[2]))
                if not any(graph_isomorphic(st, other) for other in groups[key]):
                    groups[key].append(st)
                    out.append(enlarged)
        representatives = out
        assert len(out) == expected[n]
    return [sum(1 << POSITION[1 | 1 << (i + 1) | 1 << (j + 1)] for i, j in edges)
            for edges in representatives]


def possible_traces(f, excluded=frozenset()):
    actual = [TRIPLES[i] for i in bits(f)]
    assert all(a & b for a in actual for b in actual)
    assert not excluded.intersection(actual)
    possible = actual + [s for s in range(512)
                         if s.bit_count() >= 4 and s not in excluded
                         and all(s & a for a in actual)]
    return actual, possible


def verify_weights(f, certificate, excluded=frozenset()):
    actual, possible = possible_traces(f, excluded)
    denominator, rows = certificate
    assert isinstance(denominator, int) and denominator > 0 and rows
    loads = [0] * len(possible)
    total = 0
    for kind, a, b, z, rhs, weight in rows:
        assert isinstance(weight, int) and weight > 0
        if kind == 'full':
            assert 0 < a < ALL and b == ALL ^ a and z == 0 and rhs == 1
            coefficients = [int(not s & a or not s & b) for s in possible]
        else:
            assert a in actual and not a & b and 0 < b <= ALL
            s = b.bit_count()
            assert 1 <= s <= 6
            k = CAP[s] + s - 5
            if kind == 'partial':
                assert z == 0 and rhs == k
                coefficients = [int(not t & b) for t in possible]
            else:
                assert kind == 'degree' and z.bit_count() == 1 and not z & (a | b)
                assert rhs == s * (k + 1)
                coefficients = [s * int(not t & b) + int(bool(t & z))
                                for t in possible]
        total += rhs * weight
        for j, c in enumerate(coefficients):
            loads[j] += c * weight
    assert max(loads) <= denominator
    assert total > 17 * denominator
    return Fraction(total, denominator)


def verify_tree(f, tree, excluded=frozenset()):
    kind = tree[0]
    if kind == 'leaf' or kind == 'degree':
        return 1, verify_weights(f, tree[1], excluded)
    assert kind == 'branch'
    _, a, b, left, right = tree
    actual, possible = possible_traces(f, excluded)
    assert a in possible and b in possible and not a & b
    assert a not in actual and b not in actual
    n1, v1 = verify_tree(f, left, excluded | {a})
    n2, v2 = verify_tree(f, right, excluded | {b})
    return n1 + n2, min(v1, v2)


def verify_all_certificates(data):
    # The elementary closed-degree averaging recurrence behind every cap.
    assert CAP[6] == 0
    for s in range(6):
        available = 24 - s
        assert all(x - (7 * x + available - 1) // available <= CAP[s + 1]
                   for x in range(CAP[s] + 1))
    started = monotonic()
    minima = {}
    for name, count in (('nonstar', 2196), ('star', 8058)):
        assert len(data[name]) == count
        assert len({f for f, cert in data[name]}) == count
        minima[name] = min(verify_weights(f, cert) for f, cert in data[name])
        print(f'{name}: {count} exact weighted certificates; minimum={minima[name]}', flush=True)
    assert len(data['exceptions']) == 12
    leaves = 0
    minimum = None
    kinds = Counter()
    for f, tree in data['exceptions']:
        kinds[tree[0]] += 1
        count, value = verify_tree(f, tree)
        leaves += count
        minimum = value if minimum is None else min(minimum, value)
    assert kinds == {'branch': 8, 'degree': 4}
    print(f'exceptions: eight intersection trees and four degree certificates; '
          f'leaves={leaves}; minimum={minimum}', flush=True)
    print(f'certificate inequalities verified in {monotonic() - started:.2f}s', flush=True)


def verify_exhaustion(data):
    started = monotonic()
    maximal_reps = data['maximal_representatives']
    assert len(maximal_reps) == 15
    groups = defaultdict(list)
    for f in maximal_reps:
        st = triple_structure(f)
        key = triple_key(st)
        assert not any(triple_isomorphic(st, other) for other in groups[key])
        groups[key].append(st)
    maximal = maximal_intersecting()
    assert len(maximal) == 72531
    assert set(maximal_reps) <= set(maximal)
    for f in maximal:
        st = triple_structure(f)
        assert any(triple_isomorphic(st, other) for other in groups[triple_key(st)])
    print('maximal intersecting triple families: 72,531 labelled; 15 orbits', flush=True)

    all_nonstar = set()
    for f in maximal_reps:
        if common(f):
            continue
        q = f
        while q:
            if not common(q):
                all_nonstar.add(q)
            q = (q - 1) & f
    assert len(all_nonstar) == 798073
    hard = [f for f in all_nonstar if not easy(f)]
    assert len(hard) == 795994
    certificate_groups = defaultdict(list)
    for f, cert in data['nonstar']:
        assert f in all_nonstar and not common(f) and not easy(f)
        st = triple_structure(f)
        key = triple_key(st)
        assert not any(triple_isomorphic(st, other) for other in certificate_groups[key])
        certificate_groups[key].append(st)
    for f in hard:
        st = triple_structure(f)
        assert any(triple_isomorphic(st, other)
                   for other in certificate_groups[triple_key(st)])
    print('nonstar: 798,073 representative subfamilies; '
          '795,994 hard labelled cases; all covered by 2,196 certificates', flush=True)

    all_star = star_representatives()
    assert len(all_star) == 12346
    hard_star = {f for f in all_star if not easy(f)}
    covered_star = {f for f, cert in data['star']} | {f for f, tree in data['exceptions']}
    assert len(hard_star) == 8070
    assert len(covered_star) == 8070 and hard_star == covered_star
    assert all(common(f) for f in covered_star)
    print('star: all 12,346 unlabeled eight-leaf graphs generated; '
          'all 8,070 hard cases certified', flush=True)
    print(f'exhaustive family coverage verified in {monotonic() - started:.2f}s', flush=True)


if __name__ == '__main__':
    path = Path(__file__).with_name('order27_degree9_certificate_data_agent30.json.gz.b64')
    data = json.loads(gzip.decompress(base64.b64decode(path.read_bytes())))
    assert data['version'] == 1
    verify_all_certificates(data)
    if '--certificates-only' not in sys.argv:
        verify_exhaustion(data)
    print('PASS: order-27 degree-nine trace theorem; every failure bound exceeds 17')
