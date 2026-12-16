#!/usr/bin/env python3
"""Exact weighted pair certificate for finite-support geometric halfspace depth.
Positive coordinates are capped, negative coordinates are discarded above cutoff.
SciPy generates candidate integer flows; independently check each used edge and capacity.
"""
import argparse
import itertools
import math
from collections import defaultdict
from fractions import Fraction

import numpy as np
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import maximum_flow

BITS = 30
DEN = 1 << BITS

def forms(signs, poscap, negcap):
    n = len(signs)
    base = 0
    dic = defaultdict(int)
    for x in itertools.product(*(range(-1, (poscap if s == 1 else negcap) + 1) for s in signs)):
        exponent = 2*n + sum(x) - sum(s == 1 and t == poscap for s, t in zip(signs, x))
        if exponent > BITS:
            continue  # round sub-unit mass down, never up
        mass = 1 << (BITS - exponent)
        h = tuple(itertools.accumulate(s*t for s, t in zip(signs, x)))
        if min(h) >= 0:
            if max(h) > 0:
                base += mass
            continue
        if max(h) <= 0:
            continue
        g = math.gcd(*h)
        dic[tuple(t//g for t in h)] += mass
    left, right = [], []
    for h, p in sorted(dic.items()):
        q = dic.get(tuple(-t for t in h), 0)
        positive = next(t for t in h if t) > 0
        if p > q:
            (left if positive else right).append((h, p-q))
        if positive:
            base += min(p, q)
    return base, left, right

def compatible(h, k):
    lo = Fraction(0)
    hi = None
    for a, b in zip(h, k):
        if b == 0:
            if a < 0: return False
        elif b > 0:
            lo = max(lo, Fraction(-a, b))
        else:
            upper = Fraction(a, -b)
            if upper <= 0: return False
            hi = upper if hi is None else min(hi, upper)
    return (hi is None or lo <= hi) and (hi is None or hi > 0)

def graph(left, right, n):
    B = np.array([h for h, p in right], dtype=np.int32)
    lw = np.array([p for h, p in left], dtype=np.int64)
    rw = np.array([p for h, p in right], dtype=np.int64)
    rows, cols, caps = [], [], []
    for i, (h, p) in enumerate(left):
        ok = np.ones(len(B), dtype=bool)
        for j in range(n):
            if h[j] < 0: ok &= B[:, j] > 0
            elif h[j] == 0: ok &= B[:, j] >= 0
        for j in range(n):
            if h[j] > 0:
                for t in range(n):
                    if h[t] < 0:
                        ok &= (B[:, j] >= 0) | ((-h[t])*(-B[:, j]) <= h[j]*B[:, t])
        ids = np.flatnonzero(ok)
        if len(ids):
            rows.append(np.full(len(ids), i, dtype=np.int32))
            cols.append(ids.astype(np.int32) + len(left))
            caps.append(np.minimum(p, rw[ids]))
    v = len(left) + len(right)
    rows += [np.full(len(left), v, dtype=np.int32), np.arange(len(right), dtype=np.int32) + len(left)]
    cols += [np.arange(len(left), dtype=np.int32), np.full(len(right), v+1, dtype=np.int32)]
    caps += [lw, rw]
    return coo_matrix((np.concatenate(caps),(np.concatenate(rows),np.concatenate(cols))), shape=(v+2,v+2)).tocsr()

def check_flow(left, right, flow):
    ul = [0]*len(left)
    ur = [0]*len(right)
    used = 0
    coo = flow.flow.tocoo()
    count = 0
    for i, j, f in zip(coo.row, coo.col, coo.data):
        i, j, f = int(i), int(j), int(f)
        if f <= 0 or i >= len(left) or j < len(left) or j >= len(left)+len(right):
            continue
        j -= len(left)
        assert compatible(left[i][0], right[j][0]), (left[i][0], right[j][0])
        ul[i] += f; ur[j] += f; used += f; count += 1
    assert all(f <= p for f, (_, p) in zip(ul, left))
    assert all(f <= p for f, (_, p) in zip(ur, right))
    assert used == int(flow.flow_value)
    return used, count

def solve(signs, poscap, negcap):
    n = len(signs)
    target = ((4**n-1)//3)*(DEN//4**n)
    base, left, right = forms(signs, poscap, negcap)
    if base >= target or not left or not right:
        gain = count = edges = 0
    else:
        mat = graph(left, right, n)
        edges = mat.nnz
        flow = maximum_flow(mat, mat.shape[0]-2, mat.shape[0]-1)
        gain, count = check_flow(left, right, flow)
    bound = base + gain
    print(''.join('+' if s>0 else '-' for s in signs), 'n', n, 'caps',poscap,negcap,'base',base,'gain',gain,'bound',bound,'target',target,'margin',bound-target,'forms',len(left),len(right),'edges',edges,'used',count,flush=True)
    return bound >= target

if __name__ == '__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('n',type=int)
    ap.add_argument('poscap',type=int)
    ap.add_argument('negcap',type=int)
    ap.add_argument('--positive-only',action='store_true')
    ap.add_argument('--pattern')
    args=ap.parse_args()
    if args.pattern:
        signs=[tuple(1 if c=='+' else -1 for c in args.pattern)]
        assert len(signs[0])==args.n
    elif args.positive_only:
        signs=[(1,)*args.n]
    else:
        signs=itertools.product([1,-1],repeat=args.n)
    good=total=0
    for sign in signs:
        total+=1
        good+=solve(sign,args.poscap,args.negcap)
    print('passed',good,'of',total,flush=True)
    raise SystemExit(0 if good==total else 1)
