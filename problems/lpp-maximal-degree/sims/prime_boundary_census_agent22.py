#!/usr/bin/env python3
"""Exact normalized one-color census for SR(p,p-1), p=5 or 7.
Uses arbitrary-integer bit masks. Optional Lean certificate for p=7.
No external dependencies. See symmetric-prime7-agent22.md for the normalization.
"""
from itertools import combinations
from pathlib import Path
import argparse


def compositions(n, k):
    if k == 1:
        yield (n,)
        return
    for a in range(n + 1):
        for b in compositions(n - a, k - 1):
            yield (a,) + b


def code(c):
    return sum(a << (4 * i) for i, a in enumerate(c))


def bits(x):
    while x:
        b = x & -x
        yield b.bit_length() - 1
        x -= b


def census(p, emit=None):
    assert p in (5, 7)
    n = p - 1
    vv = list(compositions(n, p))
    dd = [d for m in range(n) for d in compositions(m, p)]
    vs, ds = list(map(code, vv)), list(map(code, dd))
    vi, di = {v: i for i, v in enumerate(vs)}, {d: i for i, d in enumerate(ds)}
    row_options = [[vi[d + ((n - sum(t)) << (4 * i))] for i in range(p)] for d, t in zip(ds, dd)]
    rows = [sum(1 << v for v in opts) for opts in row_options]
    vr = [0] * len(vs)
    for r, opts in enumerate(row_options):
        for v in opts:
            vr[v] |= 1 << r
    assert all(x.bit_count() == n for x in vr)
    conflict = []
    for rs in vr:
        m = 0
        for r in bits(rs):
            m |= rows[r]
        conflict.append(m)
    target = [i for i, c in enumerate(vv) if sum(a*j for j,a in enumerate(c)) % p == 0]
    target_mask = sum(1 << v for v in target)
    # Fix the diagonal 0 and label all nonzero symbols using the star at label 1.
    fixed = [vi[n]]
    for m in range(1, n):
        j = next(j for j in range(2, p) if (m+(n-m)*j) % p == 0)
        fixed.append(vi[(m << 4) + ((n-m) << (4*j))])
    remaining, active = (1 << len(ds)) - 1, (1 << len(vs)) - 1
    for v in fixed:
        assert active >> v & 1
        remaining &= ~vr[v]
        active &= ~conflict[v]
    nodes = leaves = 0
    max_depth = 0

    def dfs(remaining, active, selected):
        nonlocal nodes, leaves, max_depth
        nodes += 1
        max_depth = max(max_depth, len(selected))
        if remaining == 0:
            leaves += 1
            assert sum(1 << v for v in selected) == target_mask, "nonlinear exact cover found"
            return '.done' if emit else None
        r = min(bits(remaining), key=lambda r: (rows[r] & active).bit_count())
        # Complete branching on every possible cover of a currently uncovered row.
        children = []
        for v in row_options[r]:
            if active >> v & 1:
                sub = dfs(remaining & ~vr[v], active & ~conflict[v], selected + [v])
            else:
                other = next(w for w in selected if vr[w] & vr[v])
                assert other != v
                rr = next(bits(vr[v] & vr[other]))
                sub = f'.clash {vs[v]} {vs[other]} {ds[rr]}' if emit else None
            if emit:
                children.append(f'({vs[v]}, {sub})')
        return f'.split {ds[r]} [' + ',\n'.join(children) + ']' if emit else None

    cert = dfs(remaining, active, fixed)
    assert leaves == 1
    assert len(target) * p == len(vs)
    # Additional direct checks that all rows meet the linear target exactly once.
    assert all((mask & target_mask).bit_count() == 1 for mask in rows)
    print(f'p={p}, vertices={len(vs)}, rows={len(ds)}, fixed={len(fixed)}, nodes={nodes}, solutions={leaves}, selected={len(target)}, depth={max_depth}')
    if emit:
        target_codes = [vs[v] for v in target]
        fixed_codes = [vs[v] for v in fixed]
        out = 'def target : List Nat := ' + str(target_codes) + '\n'
        out += 'def fixed : List Nat := ' + str(fixed_codes) + '\n'
        out += 'def certificate : CoverProof :=\n' + cert + '\n'
        Path(emit).write_text(out)


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--p', type=int, choices=(5,7), default=7)
    ap.add_argument('--emit-lean', default=None)
    args = ap.parse_args()
    census(args.p,args.emit_lean)
