#!/usr/bin/env python3
"""Generate and verify rational compact weighted-transversal certificates.

Compile compact_compatible_moments.cpp, run it with n n 3 rankcap output.bin
output.psd. Then run this program with --generate, or --verify CERT.npz.
Numerical LP/PSD direction selection is only a certificate discovery procedure.
The verification path uses integer/rational arithmetic and checks all residuals.
"""
import argparse
import heapq
import math
import time
from fractions import Fraction

import numpy as np
from scipy.sparse import coo_matrix, csr_matrix, diags, vstack


def load(path):
    with open(path, 'rb') as f:
        n, d, m = map(int, np.fromfile(f, '<i4', 3))
        s = np.fromfile(f, '<i4', m)
        c = np.fromfile(f, '<i4', d + 1)
        off = np.r_[0, np.cumsum(c)]
        keys, ch = [], []
        for k in range(d + 1):
            keys.append(np.fromfile(f, '<u8', c[k]))
            if k < d:
                a = np.fromfile(f, '<i4', c[k] * m).reshape(c[k], m)
                a[a >= 0] += off[k + 1]
                ch.append(a)
        o = np.fromfile(f, '<i4', off[-1])
        w = np.fromfile(f, '<u8', off[-1])
        assert f.read() == b''
    assert np.all(w > 0) and n == d and 1 <= n <= 7
    return n, d, s, c, off, keys, ch, o, w


def matrix(n, d, s, c, off, ch):
    # y_empty=1; each lifted row sum is sum(children)-parent=0.
    rows, cols, vals, r = [0], [0], [1], 1
    for k in range(d):
        for i, a in enumerate(ch[k]):
            uniq = set()
            for j in range(n):
                z = tuple(sorted(a[(s & (1 << j) != 0) & (a >= 0)].tolist()))
                if z in uniq:
                    continue
                uniq.add(z)
                rows.extend([r] * (len(z) + 1))
                cols.extend(z)
                cols.append(int(off[k] + i))
                vals.extend([1] * len(z))
                vals.append(-1)
                r += 1
    return coo_matrix((np.array(vals, dtype=np.int64),
                       (np.array(rows, dtype=np.int32), np.array(cols, dtype=np.int32))),
                      shape=(r, int(off[-1]))).tocsr()


def loadpsd(path):
    with open(path, 'rb') as f:
        num, m = map(int, np.fromfile(f, '<i4', 2))
    return np.memmap(path, mode='r', dtype='<i4', offset=8,
                     shape=(num, m * (m + 1) // 2)), m


def square_row(P, m, i, v):
    # Expand x_M (v_0 + sum_S v_S x_S)^2, group by monomial orbit.
    # Entries with index -1 are identically zero by the deficit constraint.
    assert 0 <= i < len(P) and len(v) == m
    a = {}
    k = 0
    for j in range(m):
        for l in range(j, m):
            idx = int(P[i, k]); k += 1
            t = int(v[j]) * int(v[l]) * (1 if j == l else 2)
            if idx >= 0 and t:
                a[idx] = a.get(idx, 0) + t
    a = {j: t for j, t in a.items() if t}
    assert a
    g = math.gcd(*map(abs, a.values()))
    ids = np.array(sorted(a), dtype=np.int32)
    val = np.array([a[j] // g for j in ids], dtype=np.int64)
    return ids, val, g


def csr_rows(rows, N):
    ind, cols, vals = [0], [], []
    for ids, val, *_ in rows:
        cols.extend(ids); vals.extend(val); ind.append(len(cols))
    return csr_matrix((np.array(vals, dtype=np.int64), np.array(cols, dtype=np.int32),
                       np.array(ind, dtype=np.int32)), shape=(len(rows), N))


def exact_bound(n, d, off, A, o, w, q, den, neq):
    assert den > 0 and q.dtype.kind in 'iu' and len(q) == A.shape[0]
    assert np.all(q[neq:] >= 0)
    # A universal bound on every intermediate absolute coefficient of A.T @ q,
    # including summation of all contributions; hence no signed int64 overflow.
    bound = sum(abs(int(a)) * max(map(abs, map(int, A.data[A.indptr[j]:A.indptr[j+1]])), default=0)
                for j, a in enumerate(q)) + den * max(map(abs, map(int, o)))
    assert bound < 2**63
    residual = den * o.astype(np.int64) - A.T.dot(q.astype(np.int64))
    low = Fraction(int(q[0]), den)
    errors = []
    for k in range(d + 1):
        mn = Fraction(0)
        for v, t in zip(residual[off[k]:off[k+1]], w[off[k]:off[k+1]]):
            if v < 0 and int(v) * mn.denominator < mn.numerator * int(t):
                mn = Fraction(int(v), int(t))
        err = mn * n**k / den
        low += err; errors.append(err)
    return low, errors


def verify(data, P, m, A, path):
    n, d, s, c, off, keys, ch, o, w = data
    with np.load(path, allow_pickle=False) as z:
        den = int(z['den']); q = z['q']
        rows = []
        if 'cut_indices' in z:
            assert len(z['cut_indices']) == len(z['cut_vectors'])
            assert z['cut_indices'].dtype.kind in 'iu' and z['cut_vectors'].dtype.kind in 'iu'
            for i, v in zip(z['cut_indices'], z['cut_vectors']):
                ids, val, _ = square_row(P, m, int(i), v)
                rows.append((ids, val))
    B = vstack([A, csr_rows(rows, len(o))], format='csr') if rows else A
    low, errors = exact_bound(n, d, off, B, o, w, q, den, A.shape[0])
    print('EXACT', low, float(low), 'cuts', len(rows), 'errors', list(map(float, errors)), flush=True)
    return low


def cuts(P, m, x, W, seen, limit, scale=20):
    # Find candidate violated squares by floating-point eigenvectors.  The
    # actual certificate uses their rounded integer vectors, not eigenvalues.
    ix, jx = np.triu_indices(m)
    y = np.r_[x, 0.]
    Q = np.zeros((m, m)); heap = []
    for i, mp in enumerate(P):
        if x[i] * W[i] < 1e-10:
            continue
        Q[ix, jx] = y[mp]; Q[jx, ix] = Q[ix, jx]
        active = np.r_[True, mp[1:m] >= 0]; inds = np.flatnonzero(active)
        eig, vec = np.linalg.eigh(Q[np.ix_(inds, inds)])
        for k in range(min(2, len(eig))):
            if eig[k] * W[i] > -1e-8:
                break
            vv = vec[:, k]; v = np.zeros(m, dtype=np.int64)
            v[inds] = np.rint(vv * (scale / np.max(np.abs(vv)))).astype(np.int64)
            cc = v[ix] * v[jx] * np.where(ix == jx, 1, 2)
            good = (mp >= 0) & (cc != 0)
            ids, iv = np.unique(mp[good], return_inverse=True)
            val = np.bincount(iv, weights=cc[good]).astype(np.int64)
            nz = val != 0; ids, val = ids[nz], val[nz]
            if not len(ids):
                continue
            g = math.gcd(*map(abs, val)); val //= g
            key = tuple(zip(map(int, ids), map(int, val)))
            if key in seen:
                continue
            sc = W[i] * g / int(v @ v)
            viol = -float(x[ids] @ val) * sc
            if viol <= 1e-8:
                continue
            item = (viol, i, k, ids, val, sc, key, v)
            if len(heap) < limit:
                heapq.heappush(heap, item)
            elif viol > heap[0][0]:
                heapq.heapreplace(heap, item)
    out = []
    for viol, i, k, ids, val, sc, key, v in sorted(heap, key=lambda t: -t[0]):
        if key in seen:
            continue
        seen.add(key)
        # Reconstruct each proposed square exactly before using it.
        ids2, val2, _ = square_row(P, m, i, v)
        assert np.array_equal(ids, ids2) and np.array_equal(val, val2)
        out.append((ids, val, sc, i, v))
    return out


def hsolve(A, b, obj, neq, seconds=300, method='pdlp'):
    from scipy.optimize._highspy import _core as H
    A = A.tocsc(); h = H._Highs()
    options = dict(output_flag=False, solver=method, threads=2,
                   time_limit=float(seconds), dual_feasibility_tolerance=1e-8,
                   primal_feasibility_tolerance=1e-8, run_crossover='off',
                   presolve='off', pdlp_iteration_limit=1000000)
    for k, v in options.items():
        h.setOptionValue(k, v)
    lp = H.HighsLp(); lp.num_col_ = A.shape[1]; lp.num_row_ = A.shape[0]
    lp.col_cost_ = obj; lp.col_lower_ = np.zeros(A.shape[1])
    lp.col_upper_ = np.full(A.shape[1], H.kHighsInf)
    lp.row_lower_ = b; u = b.copy(); u[neq:] = H.kHighsInf; lp.row_upper_ = u
    lp.a_matrix_.format_ = H.MatrixFormat.kColwise
    lp.a_matrix_.start_ = A.indptr; lp.a_matrix_.index_ = A.indices
    lp.a_matrix_.value_ = A.data
    assert h.passModel(lp) == H.HighsStatus.kOk
    h.run(); sol = h.getSolution()
    return np.array(sol.col_value), np.array(sol.row_dual), h.getModelStatus(), h.getObjectiveValue()


def generate(data, P, m, A, output, target, seconds, rounds, limit, method):
    n, d, s, c, off, keys, ch, o, w = data
    W = w.astype(float) / (n ** np.repeat(np.arange(d + 1), c))
    parents = np.minimum.reduceat(A.indices, A.indptr[:-1]); wr = W[parents]
    Ap = diags(wr) @ A @ diags(1/W)
    b = np.zeros(A.shape[0]); b[0] = 1
    rows, seen = [], set(); neq = A.shape[0]; den = 10**11
    start = time.time()
    x, q, status, opt = hsolve(Ap, b, o/W, neq, seconds, method)
    x /= W
    print('pure LP', status, opt, 'elapsed', time.time()-start, flush=True)
    for it in range(rounds + 1):
        if it:
            new = cuts(P, m, x, W, seen, limit)
            if not new:
                print('no new cuts'); break
            rows += new
            I = csr_rows(rows, len(o)); si = np.array([r[2] for r in rows])
            Ip = diags(si) @ I @ diags(1/W)
            Z = vstack([Ap, Ip], format='csr'); BB = np.r_[b, np.zeros(len(rows))]
            x, q, status, opt = hsolve(Z, BB, o/W, neq, seconds, method)
            x /= W; B = vstack([A, I], format='csr'); sc = np.r_[wr, si]
        else:
            B, sc = A, wr
        print('LP', it, status, opt, 'cuts', len(rows), 'elapsed', time.time()-start, flush=True)
        qi = np.rint(q * sc * den).astype(np.int64)
        qi[neq:] = np.maximum(qi[neq:], 0)
        low, _ = exact_bound(n, d, off, B, o, w, qi, den, neq)
        print('EXACT', low, float(low), flush=True)
        np.savez_compressed(output, den=den, q=qi,
                            cut_indices=np.array([r[3] for r in rows], dtype=np.int32),
                            cut_vectors=np.array([r[4] for r in rows], dtype=np.int16),
                            low=float(low), primal=x)
        if low >= target:
            assert verify(data, P, m, A, output) >= target
            return
    raise SystemExit('Target not certified; no claim based on floating-point solver status.')


def main():
    p = argparse.ArgumentParser()
    p.add_argument('moments'); p.add_argument('psd')
    g = p.add_mutually_exclusive_group(required=True)
    g.add_argument('--verify'); g.add_argument('--generate')
    p.add_argument('--target', type=Fraction, default=Fraction(253, 1000))
    p.add_argument('--seconds', type=int, default=300)
    p.add_argument('--rounds', type=int, default=12)
    p.add_argument('--limit', type=int, default=200)
    p.add_argument('--method', choices=['pdlp', 'ipm'], default='pdlp')
    args = p.parse_args()
    data = load(args.moments); n, d, s, c, off, keys, ch, o, w = data
    A = matrix(n, d, s, c, off, ch); P, m = loadpsd(args.psd)
    assert m == len(s)+1 and len(P) == off[d-1]
    print('orbits', c.tolist(), 'rows', A.shape[0], 'nnz', A.nnz, flush=True)
    if args.verify:
        assert verify(data, P, m, A, args.verify) >= args.target
        print('PASS')
    else:
        generate(data, P, m, A, args.generate, args.target, args.seconds,
                 args.rounds, args.limit, args.method)


if __name__ == '__main__':
    main()
