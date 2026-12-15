#!/usr/bin/env python3
"""Finite exact-output diagnostics for the half-height analytic theorem.

MILP is only a witness finder; all column quotas, row requirements,
binary outputs, integral flows, residues, sums, and masses are checked.
No numerical infeasibility claim is used as mathematics.
"""
import argparse
import random
from fractions import Fraction

import numpy as np
from scipy.optimize import Bounds, LinearConstraint, milp
from scipy.sparse import coo_matrix
from scipy.sparse.csgraph import maximum_flow


def rep(x):
    return (int(x) + 1) % 3 - 1


def plant(n, h, t, rng, probs):
    g = n - h
    a = np.zeros((h, n), dtype=np.int64)
    dense_types = [(0, 1), (2, 0), (1, 2), (0, 4), (3, 1)]
    for i in range(t):
        q, z = dense_types[i % len(dense_types)]
        a[i] = 1
        sites = rng.sample(range(n), q + z)
        if z and i % 2 == 0:
            # Exercise B-zero rows when possible.
            sites = [0] + [j for j in sites if j != 0][:q + z - 1]
            rng.shuffle(sites)
            if sites[-1] != 0:
                u = sites.index(0)
                sites[u], sites[-1] = sites[-1], sites[u]
        a[i, sites[:q]] = -1
        a[i, sites[q:]] = 0
    for i in range(t, h - 1):
        a[i, :-1] = rng.choices([-1, 0, 1], weights=probs, k=n - 1)
        a[i, -1] = rep(2 - a[i, :-1].sum())
    a[-1, 0] = rep(2 - g - a[:-1, 0].sum())
    for j in range(1, n):
        a[-1, j] = rep(2 + g - a[:-1, j].sum())
    assert np.all(a.sum(axis=1) % 3 == 2)
    assert (a[:, 0].sum() + g) % 3 == 2
    assert np.all((a[:, 1:].sum(axis=0) - g) % 3 == 2)
    return a


def flow_assign(eligible, demands, caps):
    """Integer bipartite flow; return a checked binary incidence matrix."""
    eligible = np.asarray(eligible, dtype=bool)
    nr, nc = eligible.shape
    demands = np.asarray(demands, dtype=np.int64)
    caps = np.asarray(caps, dtype=np.int64)
    assert np.all(demands >= 0) and np.all(caps >= 0)
    if not demands.sum():
        return np.zeros((nr, nc), dtype=np.int64)
    source, sink = nr + nc, nr + nc + 1
    ii, jj = np.nonzero(eligible)
    rr = np.concatenate((np.full(nr, source), ii, np.arange(nc) + nr))
    cc = np.concatenate((np.arange(nr), jj + nr, np.full(nc, sink)))
    vv = np.concatenate((demands, np.ones(len(ii), dtype=np.int64), caps))
    graph = coo_matrix((vv, (rr, cc)), shape=(sink + 1, sink + 1)).tocsr()
    out = maximum_flow(graph, source, sink)
    assert out.flow_value == int(demands.sum()), (out.flow_value, demands.sum())
    selected = out.flow[:nr, nr:nr+nc].toarray().astype(np.int64)
    assert np.all((selected == 0) | (selected == 1))
    assert np.all(selected <= eligible)
    assert np.array_equal(selected.sum(axis=1), demands)
    assert np.all(selected.sum(axis=0) <= caps)
    return selected


def solve(a, time_limit):
    h, n = a.shape
    g, k = n - h, n // 3
    assert n % 3 == 0 and h >= 191 and n >= 2*h + 100 and 2*n < 5*h + 10
    p, q, z = ((a == v).sum(axis=1) for v in (1, -1, 0))
    pc, qc, zc = ((a == v).sum(axis=0) for v in (1, -1, 0))
    d = (p-q+4)//3
    L = (q+2*z-2)//3
    assert np.all(3*d == p-q+4) and np.all(3*L == q+2*z-2)
    dense = np.flatnonzero(q+z <= 4)
    t = len(dense)
    is_dense = np.zeros(h, dtype=bool)
    is_dense[dense] = True
    assert np.all(d[dense] >= k-1) and np.all(d[dense] <= k+1)
    # Each availability variable is a positive cell, or a zero in C.
    allowed = (a == 1)
    allowed[:, 1:] |= (a[:, 1:] == 0)
    ii, jj = np.nonzero(allowed)
    m = len(ii)
    ids = np.full((h, n), -1, dtype=np.int64)
    ids[ii, jj] = np.arange(m)
    H = (pc + 2*zc + 2)//3
    H[0] = min(pc[0], (pc[0]-qc[0]+g+4)//3)
    assert np.all(3*H[1:] == pc[1:] + 2*zc[1:] + 2)
    # Column exact weight constraints.
    rows = [jj]
    cols = [np.arange(m)]
    weights = [np.where(a[ii, jj] == 1, 1, 2)]
    lo, hi = list(H), list(H)
    designated = np.zeros((h, n), dtype=bool)
    for i in range(h):
        if d[i] <= 0:
            continue
        designated[i] = (a[i] == 1)
        if not is_dense[i]:
            zeros = np.flatnonzero(a[i, 1:] == 0)[:int(L[i])] + 1
            designated[i, zeros] = True
        if not (t >= 14 and is_dense[i]):
            v = ids[i, designated[i]]
            assert np.all(v >= 0)
            rows.append(np.full(len(v), len(lo), dtype=np.int64))
            cols.append(v)
            weights.append(np.ones(len(v), dtype=np.int64))
            lo.append(int(d[i]))
            hi.append(np.inf)
    if t >= 14:
        v = ids[is_dense & (d > 0)][designated[is_dense & (d > 0)]]
        assert np.all(v >= 0)
        rows.append(np.full(len(v), len(lo), dtype=np.int64))
        cols.append(v)
        weights.append(np.ones(len(v), dtype=np.int64))
        lo.append(int(d[dense].sum()))
        hi.append(np.inf)
        cap = (t + 2)//3 + 2
        assert 2*cap <= t
        # The new per-column dense-group cap (C only).
        start = len(lo)
        ix = np.flatnonzero(is_dense[ii] & (a[ii, jj] == 1) & (jj != 0))
        rows.append(start + jj[ix] - 1)
        cols.append(ix)
        weights.append(np.ones(len(ix), dtype=np.int64))
        lo += [0]*(n-1)
        hi += [cap]*(n-1)
    A = coo_matrix((np.concatenate(weights), (np.concatenate(rows), np.concatenate(cols))),
                   shape=(len(lo), m)).tocsc()
    out = milp(np.zeros(m), integrality=np.ones(m),
               bounds=Bounds(0, 1), constraints=LinearConstraint(A, lo, hi),
               options={"time_limit": time_limit})
    assert out.x is not None, out.message
    bits = np.rint(out.x).astype(np.int64)
    assert np.max(np.abs(out.x-bits)) < 1e-5
    assert np.all((bits == 0) | (bits == 1))
    counts = A @ bits
    assert np.all(counts >= lo) and np.all(counts <= hi)
    chosen = np.zeros((h, n), dtype=np.int64)
    chosen[ii, jj] = bits
    # Explicit integral Hall redistribution, not merely aggregate feasibility.
    down = np.zeros((h, n), dtype=np.int64)
    if t >= 14:
        dense_caps = chosen[dense][a[dense] == 1]  # unused, use matrix below
        del dense_caps
        cap_vec = (chosen[dense] * (a[dense] == 1)).sum(axis=0)
        down[dense] = flow_assign(a[dense] == 1, d[dense], cap_vec)
    for i in range(h):
        if d[i] <= 0 or (t >= 14 and is_dense[i]):
            continue
        j = np.flatnonzero((chosen[i] == 1) & designated[i])[:d[i]]
        assert len(j) == d[i]
        down[i, j] = 1
    assert np.all(down <= allowed)
    assert np.array_equal(down.sum(axis=1), np.maximum(d, 0))
    # Weighted down-flip capacity after group reassignment.
    w = np.where(a == 1, 1, 2)
    assert np.all((down*w).sum(axis=0) <= H)
    negative = (a == -1)
    negative[:, 0] = False
    ncaps = (g-4-pc+qc)//3
    ncaps[0] = 0
    assert np.all(3*ncaps[1:] == g-4-pc[1:]+qc[1:])
    assert np.all(3*ncaps[1:] >= qc[1:])
    up = flow_assign(negative, np.maximum(-d, 0), ncaps)
    x = a - 3*down + 3*up
    assert np.all(x.sum(axis=1) == -4)
    assert np.all(np.maximum(x, 0).sum(axis=1) <= 2*k-2)
    P = np.maximum(x, 0).sum(axis=0)
    N = np.maximum(-x, 0).sum(axis=0)
    assert 2*P[0]+N[0] <= 2*h-2
    assert np.all(P[1:]+2*N[1:] <= 2*h+2)
    sums = x.sum(axis=0)
    aB = int((g+sums[0]+4)//3)
    fC = (g-4-sums[1:])//3
    assert 3*aB == g+sums[0]+4 and 0 <= aB <= g
    assert np.all(3*fC == g-4-sums[1:]) and np.all((0 <= fC) & (fC <= g))
    assert int(fC.sum())-aB == g*(k-2)
    block = np.full((g, n), -1, dtype=np.int64)
    block[:, 0] = 1
    at = 0
    for j, f in enumerate(fC, 1):
        block[(np.arange(int(f))+at) % g, j] = 2
        at += int(f)
    block[:aB, 0] = -2
    full = np.vstack((block, x))
    orig = np.vstack((np.tile([1]+[-1]*(n-1), (g,1)), a))
    assert np.all((full-orig) % 3 == 0)
    for ax in (0,1):
        assert np.all(full.sum(axis=ax) == -4)
        assert np.all(np.maximum(full, 0).sum(axis=ax) <= 2*k-2)
    return t


def scalar_checks():
    count = 0
    for h in (191,192,200,250,400,900,910,1000,2048,10000):
        n = 3*((2*h+102)//3)
        if 2*n >= 5*h+10:
            continue
        k = n//3
        # All near-boundary row count types, with representatives of the large region.
        for q in range(min(n,30)+1):
            for z in range(n-q+1):
                if (q+2*z)%3 != 2:
                    continue
                p = n-q-z
                for bz in (0,1):
                    if bz>z:
                        continue
                    L = (q+2*z-2)//3
                    e = min(z-bz,L)
                    d = (p-q+4)//3
                    if q+z>4 and d>0:
                        assert 2*p+h*(q+e) >= 8*h
                    if q+z<=4:
                        assert d in (k-1,k,k+1)
                    count += 1
        m = Fraction(h+2,3*h)
        # Exact marginal transfer algebra in both group-size regimes.
        ts = set(range(1, min(h, max(14,h//64+2))+1))
        ts.update((h, max(14,h//2)))
        for t in sorted(ts):
            if t>h:
                continue
            ell = Fraction(1) if t<=13 else Fraction(1,t)
            M = (k+ell)/(n-4)
            delta = max(Fraction(0), M-m)
            assert M<1 and M<=Fraction(2,3)
            assert (n-4)*M >= k+ell and (n-1)*M >= k+1+ell
            if t>=14:
                assert 2*((t+2)//3+2)<=t
                assert M*t < Fraction(t,3)+1
            if delta:
                assert t<h and n*t*delta/(h-t)<Fraction(1,3)
                if t>=14:
                    assert 64*t<h
                for p in (1, h//3, h//2, max(1,h-1), h):
                    if Fraction(p+2,3*p)>=M:
                        continue
                    for r in (1,min(t,p)):
                        assert r<=p//3 and Fraction(p,3)+2<=p-r
                        assert r*(M-Fraction(1,3))<=Fraction(2,3)
                        other=(Fraction(p+2,3)-r*M)/(p-r)
                        assert other>=m-t*delta/(h-t)
                        count+=1
            count+=1
    return count


def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--cases",type=int,default=5)
    ap.add_argument("--time-limit",type=int,default=180)
    args=ap.parse_args()
    rng=random.Random(1431215)
    print("PASS exact scalar checks:",scalar_checks(),flush=True)
    fixtures=[(501,200,1,(1,1,1)), (501,200,13,(8,1,1)),
              (501,200,14,(1,8,1)), (600,250,125,(1,1,8)),
              (600,250,249,(1,1,1)), (900,400,0,(1,1,1))]
    for n,h,t,probs in fixtures[:args.cases]:
        actual=solve(plant(n,h,t,rng,probs),args.time_limit)
        print("PASS lift n=%d h=%d requested_dense=%d actual_dense=%d"%(n,h,t,actual),flush=True)
    print("PASS all requested exact-output diagnostics",flush=True)


if __name__=="__main__":
    main()
