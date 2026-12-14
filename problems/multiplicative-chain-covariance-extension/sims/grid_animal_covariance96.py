"""Finite obstruction-size search for c(4)=c(6)=1/2.

Every connected positive-covariance component is an induced square-grid
animal: choose n0, then n=n0*4^r*6^s. We quotient only translations and
central inversion, both of which preserve all unordered quotient data.
The search uses SLSQP only to propose rational PSD completions; acceptance
is by exact rational LDL. Negative numerical optima are candidate leads,
never proofs. Shape enumeration and all exact classifications are saved.
"""

from __future__ import annotations

from fractions import Fraction as F
from itertools import product
from multiprocessing import Pool
from pathlib import Path
import json
import time

import numpy as np
from scipy.optimize import minimize


OUT = Path(__file__).with_name('grid_search96')
OUT.mkdir(exist_ok=True)


def normalize(shape):
    x0 = min(p[0] for p in shape)
    y0 = min(p[1] for p in shape)
    return tuple(sorted((x-x0, y-y0) for x, y in shape))


def canonical(shape):
    a = normalize(shape)
    b = normalize([(-x, -y) for x, y in shape])
    return min(a, b)


def animals(n):
    shapes = {((0, 0),)}
    for k in range(2, n+1):
        new = set()
        for shape in shapes:
            present = set(shape)
            for x, y in shape:
                for dx, dy in [(1, 0), (-1, 0), (0, 1), (0, -1)]:
                    q = (x+dx, y+dy)
                    if q not in present:
                        new.add(normalize(shape+(q,)))
        shapes = new
        print('ENUM', k, len(shapes), flush=True)
    return shapes


def prescribed(shape):
    """Scaled entries 2C, with None for incomparable pairs."""
    n = len(shape)
    M = [[0 for _ in range(n)] for _ in range(n)]
    unknown = []
    for i, (r, s) in enumerate(shape):
        M[i][i] = 2
        for j in range(i+1, n):
            dr, ds = shape[j][0]-r, shape[j][1]-s
            da, db = 2*dr+ds, ds
            if da >= 0 and db >= 0 or da <= 0 and db <= 0:
                value = 1 if (abs(da), abs(db)) in ((2, 0), (1, 1)) else 0
            else:
                value = None
                unknown.append((i, j))
            M[i][j] = M[j][i] = value
    return M, unknown


def exact_psd(M):
    """Unpivoted rational LDL, including exact singular PSD cases."""
    n = len(M)
    L = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    pivots = []
    for j in range(n):
        d = M[j][j]-sum(L[j][k]*L[j][k]*pivots[k] for k in range(j))
        if d < 0:
            return None
        column = [M[i][j]-sum(L[i][k]*L[j][k]*pivots[k] for k in range(j))
                  for i in range(j+1, n)]
        if d == 0:
            if any(column):
                return None
        else:
            for i, value in zip(range(j+1, n), column):
                L[i][j] = value/d
        pivots.append(d)
    return [str(d) for d in pivots]


def rational_certificate(raw, unknown, values):
    candidates = []
    for limit in [8, 24, 120, 1000, 10000]:
        candidates.append(tuple(F(float(v)).limit_denominator(limit) for v in values))
    for denominator in [8, 16, 32, 64, 256, 4096, 65536, 1048576]:
        candidates.append(tuple(F(round(float(v)*denominator), denominator) for v in values))
    seen = set()
    for r in candidates:
        if r in seen:
            continue
        seen.add(r)
        C = [[F(0) if x is None else F(x, 2) for x in row] for row in raw]
        for value, (i, j) in zip(r, unknown):
            C[i][j] = C[j][i] = value
        pivots = exact_psd(C)
        if pivots is not None:
            return {'unknown_values':[str(x) for x in r], 'pivots':pivots}
    return None


def solve(shape):
    raw, unknown = prescribed(shape)
    n = len(shape)
    points = set(shape)
    bad9 = sum((r-1, s+2) in points for r, s in shape)
    if bad9 == 0:
        # Unit-circle law with first moment 1/2, all higher moments zero,
        # applied only to the homogeneous level r+s. No ratio-9 pair exists.
        return {'shape':shape,'status':'exact-level-kernel','bad9':bad9}
    zero = rational_certificate(raw, unknown, [0.0]*len(unknown))
    if zero is not None:
        return {'shape':shape,'status':'exact-zero','certificate':zero}
    M = np.array([[0.0 if x is None else x/2 for x in row] for row in raw])

    def mat(z):
        out = M.copy()
        for value, (i, j) in zip(z, unknown):
            out[i, j] = out[j, i] = value
        return out

    def constraints(z):
        return np.linalg.eigvalsh(mat(z[:-1]))-z[-1]

    def jacobian(z):
        val, V = np.linalg.eigh(mat(z[:-1]))
        J = np.empty((n, len(z)))
        for k, (i, j) in enumerate(unknown):
            J[:, k] = 2*V[i, :]*V[j, :]
        J[:, -1] = -1
        return J

    best = None
    for initial in [0.0, 0.4]:
        start = np.r_[np.full(len(unknown), initial), -1.0]
        result = minimize(lambda z:-z[-1], start,
                          jac=lambda z:np.r_[np.zeros(len(unknown)),-1],
                          bounds=[(-1,1)]*len(unknown)+[(-2,1)],
                          constraints={'type':'ineq','fun':constraints,'jac':jacobian},
                          method='SLSQP',options={'ftol':2e-10,'maxiter':600})
        actual = float(np.linalg.eigvalsh(mat(result.x[:-1]))[0])
        if best is None or actual > best[0]:
            best = (actual,result)
        cert = rational_certificate(raw, unknown, result.x[:-1])
        if cert is not None:
            return {'shape':shape,'status':'exact-psd','certificate':cert,
                    'numeric_margin':actual,'solver_success':bool(result.success)}
        if actual < -1e-5 and result.success:
            # One restart protects against accidental nonsmooth early stops.
            continue
    actual,result = best
    return {'shape':shape,'status':'negative-candidate' if actual < -1e-7 else 'unresolved',
            'numeric_margin':actual,'values':list(map(float,result.x[:-1])),
            'unknown':unknown,'solver_success':bool(result.success),'message':result.message}


def score(shape):
    points = set(shape)
    bad9 = sum((r-1,s+2) in points for r,s in shape)
    return (-bad9, max(y for _,y in shape), shape)


def main():
    import argparse
    parser=argparse.ArgumentParser()
    parser.add_argument('--size',type=int,default=10)
    parser.add_argument('--workers',type=int,default=4)
    parser.add_argument('--limit',type=int,default=0)
    args=parser.parse_args()
    shapes = sorted({canonical(s) for s in animals(args.size)}, key=score)
    if args.limit:
        shapes=shapes[:args.limit]
    print('CANONICAL',args.size,len(shapes),flush=True)
    (OUT/f'animals-{args.size}.json').write_text(json.dumps(shapes))
    counts={}
    start=time.monotonic()
    with (OUT/f'certificates-{args.size}.jsonl').open('w') as stream, Pool(args.workers) as pool:
        for i,result in enumerate(pool.imap_unordered(solve,shapes,chunksize=8),1):
            stream.write(json.dumps(result)+'\n')
            stream.flush()
            status=result['status']
            counts[status]=counts.get(status,0)+1
            if status in ('negative-candidate','unresolved'):
                print('ATTENTION',json.dumps(result),flush=True)
            if i%100==0 or i==len(shapes):
                print('PROGRESS',i,len(shapes),counts,'seconds',round(time.monotonic()-start,1),flush=True)
    (OUT/f'summary-{args.size}.json').write_text(json.dumps({'size':args.size,'count':len(shapes),'counts':counts,'seconds':time.monotonic()-start}))


if __name__=='__main__':
    main()
