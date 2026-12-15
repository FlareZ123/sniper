#!/usr/bin/env python3
"""Finite exact-output diagnostics for the strengthened template theorem.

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


def plant(n, h, t, b, rng, probs, sparse_B=False):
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
        if sparse_B:
            a[i, :b] = 0
        a[i, -1] = rep(2 - a[i, :-1].sum())
    for j in range(b):
        a[-1, j] = rep(2 - g - a[:-1, j].sum())
    for j in range(b, n):
        a[-1, j] = rep(2 + g - a[:-1, j].sum())
    assert np.all(a.sum(axis=1) % 3 == 2)
    assert np.all((a[:, :b].sum(axis=0) + g) % 3 == 2)
    assert np.all((a[:, b:].sum(axis=0) - g) % 3 == 2)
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


def solve(a, b, time_limit):
    h, n = a.shape
    g, k = n - h, n // 3
    assert n % 3 == 0 and h >= 3 and b in (1,4)
    p, q, z = ((a == v).sum(axis=1) for v in (1, -1, 0))
    pc, qc, zc = ((a == v).sum(axis=0) for v in (1, -1, 0))
    m0 = max(27, int(pc[b:].max())) if b == 1 else max(27,h)
    if b == 1:
        assert n >= 60 and n >= 2*m0+4 and h <= 2*g+3
    else:
        assert n >= 90 and n >= 3*h+8
    assert np.all(pc[:b]+qc[:b] <= g+4)
    assert np.all(pc[b:] <= g-4)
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
    allowed[:, b:] |= (a[:, b:] == 0)
    ii, jj = np.nonzero(allowed)
    m = len(ii)
    ids = np.full((h, n), -1, dtype=np.int64)
    ids[ii, jj] = np.arange(m)
    H = (pc + 2*zc + 2)//3
    H[:b] = np.minimum(pc[:b], (pc[:b]-qc[:b]+g+4)//3)
    assert np.all(3*H[b:] == pc[b:] + 2*zc[b:] + 2)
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
            zeros = np.flatnonzero(a[i, b:] == 0)[:int(L[i])] + b
            designated[i, zeros] = True
        if not (t >= 6 and is_dense[i]):
            v = ids[i, designated[i]]
            assert np.all(v >= 0)
            rows.append(np.full(len(v), len(lo), dtype=np.int64))
            cols.append(v)
            weights.append(np.ones(len(v), dtype=np.int64))
            lo.append(int(d[i]))
            hi.append(np.inf)
    if t >= 6:
        v = ids[is_dense & (d > 0)][designated[is_dense & (d > 0)]]
        assert np.all(v >= 0)
        rows.append(np.full(len(v), len(lo), dtype=np.int64))
        cols.append(v)
        weights.append(np.ones(len(v), dtype=np.int64))
        lo.append(int(d[dense].sum()))
        hi.append(np.inf)
        cap = (t + 2)//3 + 2
        assert cap <= t
        # The new per-column dense-group cap (C only).
        start = len(lo)
        ix = np.flatnonzero(is_dense[ii] & (a[ii, jj] == 1) & (jj >= b))
        rows.append(start + jj[ix] - b)
        cols.append(ix)
        weights.append(np.ones(len(ix), dtype=np.int64))
        lo += [0]*(n-b)
        hi += [cap]*(n-b)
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
    if t >= 6:
        cap_vec = (chosen[dense] * (a[dense] == 1)).sum(axis=0)
        down[dense] = flow_assign(a[dense] == 1, d[dense], cap_vec)
    for i in range(h):
        if d[i] <= 0 or (t >= 6 and is_dense[i]):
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
    negative[:, :b] = False
    ncaps = (g-4-pc+qc)//3
    ncaps[:b] = 0
    assert np.all(3*ncaps[b:] == g-4-pc[b:]+qc[b:])
    assert np.all(3*ncaps[b:] >= qc[b:])
    up = flow_assign(negative, np.maximum(-d, 0), ncaps)
    x = a - 3*down + 3*up
    assert np.all(x.sum(axis=1) == -4)
    assert np.all(np.maximum(x, 0).sum(axis=1) <= 2*k-2)
    P = np.maximum(x, 0).sum(axis=0)
    N = np.maximum(-x, 0).sum(axis=0)
    assert np.all(2*P[:b]+N[:b] <= 2*h-2)
    assert np.all(P[b:]+2*N[b:] <= 2*h+2)
    sums = x.sum(axis=0)
    aB = (g+sums[:b]+4)//3
    fC = (g-4-sums[b:])//3
    assert np.all(3*aB == g+sums[:b]+4) and np.all((0 <= aB) & (aB <= g))
    assert np.all(3*fC == g-4-sums[b:]) and np.all((0 <= fC) & (fC <= g))
    ell=(b-1)//3
    assert int(fC.sum()-aB.sum()) == g*(k-2*ell-2)
    assert aB.sum() <= g*(ell+1)
    block = np.full((g,n), -1, dtype=np.int64)
    block[:, :b] = 1
    for start, counts, value in ((0,aB,-2),(b,fC,2)):
        at=0
        for j,f in enumerate(counts,start):
            block[(np.arange(int(f))+at)%g,j]=value
            at += int(f)
    full=np.vstack((block,x))
    orig=np.vstack((np.tile([1]*b+[-1]*(n-b),(g,1)),a))
    assert np.all((full-orig) % 3 == 0)
    for ax in (0,1):
        assert np.all(full.sum(axis=ax) == -4)
        assert np.all(np.maximum(full, 0).sum(axis=ax) <= 2*k-2)
    return t


def scalar_checks():
    count=0
    for b,kmin in ((1,20),(4,30)):
        for t in range(6,14):
            a=(t+2)//3+2
            assert kmin*(t-a)>=(b+1)*t+5*a
            for s in range(a+1,t):
                assert 4*s//(s-a+1)<=16
                count+=1
        assert kmin-1>=4*(b+3)
        assert kmin-1>=16+b
    for b in (1,4):
        for m0 in (27,28,40,90,200,1000):
            lower=2*m0+4 if b==1 else 3*m0+8
            n=max(60 if b==1 else 90,3*((lower+2)//3))
            k=n//3
            m=Fraction(m0+2,3*m0)
            boost=Fraction(k+1,n-4)
            assert m>=Fraction(k,n-4)
            assert (n-1)*m>=k+1
            assert (n-1)*boost>=k+2
            for q in range(min(n,30)+1):
                for z in range(n-q+1):
                    if (q+2*z)%3!=2:continue
                    p=n-q-z
                    d=(p-q+4)//3
                    L=(q+2*z-2)//3
                    e=min(max(0,z-b),L)
                    if q+z<=4:
                        assert (k-1)<=d<=k+1
                        assert p*m>=d and p*boost>=d+1
                    elif d>0:
                        assert 2*p+m0*(q+e)>=8*m0-6
                    count+=1
            delta=max(Fraction(0),boost-m)
            for t in range(1,6):
                assert n*t*delta/(m0-t)<Fraction(1,3)-Fraction(2,m0)
                for p in range(1,m0+1):
                    mp=Fraction(p+2,3*p)
                    if mp>=boost:continue
                    for r in range(1,min(t,p)+1):
                        assert r<=p//3 and Fraction(p,3)+2<=p-r
                        assert (p*mp-r*boost)/(p-r)>=m-t*delta/(m0-t)
                        count+=1
    return count

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--cases",type=int,default=10)
    ap.add_argument("--time-limit",type=int,default=60)
    args=ap.parse_args()
    rng=random.Random(1431216)
    print("PASS exact strengthened arithmetic:",scalar_checks(),flush=True)
    fixtures=[
      (60,28,0,1,(1,1,1),False),
      (60,28,1,1,(1,1,1),False),
      (60,28,5,1,(8,1,1),False),
      (60,28,6,1,(1,8,1),False),
      (60,28,7,1,(1,1,8),False),
      (60,28,13,1,(1,1,1),False),
      (60,28,27,1,(1,1,1),False),
      (90,27,6,4,(1,1,1),False),
      (90,27,7,4,(1,8,1),False),
      (90,27,26,4,(1,1,1),False),
      (90,58,0,1,(1,8,1),True),
      (120,79,5,1,(1,8,1),True),
      (120,79,14,1,(1,15,1),True),
      (120,37,5,4,(8,1,1),False),
      (120,37,36,4,(1,1,1),False)]
    for n,h,t,b,probs,sparse in fixtures[:args.cases]:
        a=plant(n,h,t,b,rng,probs,sparse)
        actual=solve(a,b,args.time_limit)
        print(f"PASS lift n={n} h={h} b={b} dense={actual} beyond_half={2*h>n}",flush=True)
    print("PASS all requested exact-output diagnostics",flush=True)

if __name__=="__main__":
    main()
