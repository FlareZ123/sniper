#!/usr/bin/env python3
"""Exact rational verification of the five-centroid mask bound.

Usage: python verify_childmask_agent82.py [certificate.json.gz.b64]
Only Python standard library needed; no optimization solver is trusted.
"""
from itertools import combinations
from fractions import Fraction
from pathlib import Path
import base64, gzip, json, sys

V = tuple(range(5))
masks = [frozenset(c) for k in range(4) for c in combinations(V, k)]
m = len(masks)
rows, rhs = [], []
def row(ws, a, b):
    rows.append(tuple(ws) + (a,))
    rhs.append(b)
for v in V:
    row([-int(v in T) for T in masks], 1, 0)
for P in combinations(V, 2):
    row([int(set(P) <= T) for T in masks], 1, 1)
base = set(range(len(rows)))
cond = []
for S in masks:
    ids = []
    if S:
        ids.append(len(rows))
        row([-int(len(S & T) <= 1) for T in masks], 1, 0)
        for P in combinations([v for v in V if v not in S], 2):
            ids.append(len(rows))
            row([-3 * int(len(S & T) <= 1 and not set(P) <= T)
                 for T in masks], 0, -1)
    cond.append(ids)

path = Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('childmask_agent82.json.gz.b64')
cert = json.loads(gzip.decompress(base64.b64decode(path.read_bytes())))
assert Fraction(cert['target']) == Fraction(41, 78)
nodes = cert['nodes']
seen = set()
leaf_count = 0

def verify(k, forbidden, active):
    global leaf_count
    assert type(k) is int and 0 <= k < len(nodes) and k not in seen
    seen.add(k)
    assert not (forbidden & active)
    node = nodes[k]
    tag = node[0]
    if tag == 'B':
        _, i, left, right = node
        assert type(i) is int and 0 < i < m and i not in (forbidden | active)
        verify(left, forbidden | {i}, active)
        verify(right, forbidden, active | {i})
        return
    if tag == 'E':
        assert len(forbidden) == m
        leaf_count += 1
        return
    assert tag in ('D','P')
    _, zz, terms = node
    z = Fraction(zz)
    rr = base | {j for i in active for j in cond[i]}
    y = {}
    for i, yy in terms:
        assert type(i) is int and i in rr and i not in y
        y[i] = Fraction(yy)
        assert y[i] <= 0
    # Primal variables nonnegative; all allowed columns must satisfy the
    # weak-duality inequalities. Equality sum(mask weights)=1 contributes z.
    for j in range(m+1):
        if j in forbidden:
            continue
        coeff = sum((a * rows[i][j] for i,a in y.items()), Fraction(0))
        if j < m:
            coeff += z
        assert coeff <= (-1 if tag == 'D' and j == m else 0)
    bound = sum((a * rhs[i] for i,a in y.items()), Fraction(0)) + z
    if tag == 'D':
        assert bound >= -Fraction(41,78)
    else:
        # Phase-I variable tau>=0 has coefficient -1 in each <= constraint.
        assert -sum(y.values()) <= 1 and bound > 0
    leaf_count += 1

verify(cert['root'], set(), set())
assert len(seen) == len(nodes)
print(f'PASS: {len(seen)} exact nodes, {leaf_count} certified leaves; A/N <= 41/78')
