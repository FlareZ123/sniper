"""Exact finite diagnostics for the exterior-power square-colength theorem.

Uses integer modular elimination, never floating rank.  The universal
exterior-power and Hilbert-function arguments are in the manuscript.
"""
from itertools import permutations
import numpy as np


def modrank(a, p):
    a = np.array(a, dtype=np.int64, copy=True) % p
    n, m = a.shape
    r = 0
    for j in range(m):
        inds = np.flatnonzero(a[r:, j])
        if not len(inds):
            continue
        k = r + int(inds[0])
        if k != r:
            a[[k, r]] = a[[r, k]]
        a[r, j:] = a[r, j:] * pow(int(a[r, j]), -1, p) % p
        if r + 1 < n:
            a[r+1:, j:] = (a[r+1:, j:] -
                a[r+1:, j, None] * a[r, None, j:]) % p
        r += 1
        if r == n:
            break
    return r


def add(a, b, p, sign=1):
    out = a.copy()
    for ij, c in b.items():
        out[ij] = (out.get(ij, 0) + sign*c) % p
    return {ij: c for ij, c in out.items() if c}


def mul(a, b, p, trunc=False):
    out = {}
    for (i, j), c in a.items():
        for (u, v), d in b.items():
            ij = (i+u, j+v)
            if trunc and max(ij) >= p:
                continue
            out[ij] = (out.get(ij, 0) + c*d) % p
    return {ij: c for ij, c in out.items() if c}


def determinant(L, p):
    s = len(L)
    out = {}
    for perm in permutations(range(s)):
        term = {(0, 0): 1}
        for i, j in enumerate(perm):
            term = mul(term, L[i][j], p)
        inv = sum(perm[i] > perm[j]
                  for i in range(s) for j in range(i+1, s))
        out = add(out, term, p, (-1)**inv)
    return out


def multmat(f, p):
    out = np.zeros((p*p, p*p), dtype=np.int64)
    for (a, b), c in f.items():
        for i in range(p-a):
            for j in range(p-b):
                out[(i+a)*p+j+b, i*p+j] = c
    return out


def colength(L, p):
    s = len(L)
    mat = np.block([[multmat(f, p) for f in row] for row in L])
    return s*p*p-modrank(mat, p)


def eligible(p, b):
    return any(j*p-j*j//4 <= b <= j*p for j in range(1, p+1))


def bent_witness(p, j, deficit):
    # Return one principal factor and a number of linear factors in a
    # block-diagonal presentation.  Every j*p-deficit is attained.
    if deficit == 0:
        return {(1, 0): 1}, j-1
    if deficit < j-1:
        return {(deficit, 1): 1}, j-deficit-1
    for a in range(1, j//2+1):
        c = j-a
        u = deficit-a*c
        if 0 <= u <= max(c-a-2, 0):
            q = c-a-u if u else max(2, c-a)
            f = mul({(0, a): 1}, {(1, 0): 1, (0, q): p-1}, p, True)
            for lam in range(1, c):
                f = mul(f, {(1, 0): 1, (0, 1): (-lam) % p}, p, True)
            assert f
            return f, 0
    raise AssertionError((p, j, deficit))


def run_witnesses():
    n = 0
    for p in (2, 3, 5, 7, 11, 13):
        for j in range(1, p+1):
            for delta in range(j*j//4+1):
                f, linear = bent_witness(p, j, delta)
                length = p*p-modrank(multmat(f, p), p)+linear*p
                assert length == j*p-delta, (p, j, delta, length)
                n += 1
        # All gaps occur below the Hilbert-function cut.
        for b in range(p*(p+1)//2, p*p):
            assert eligible(p, b), (p, b)
    return n


def random_poly(rng, p, deg=3, start=1):
    return {(i, j): c for i in range(deg+1)
            for j in range(deg+1-i) if i+j >= start and
            (c := int(rng.integers(p)))}


def run_presentations():
    rng = np.random.default_rng(2026120920)
    n = 0
    for p in (2, 3, 5, 7, 11):
        for s in range(1, 5 if p <= 7 else 4):
            for trial in range(18):
                typ = trial % 6
                L = [[random_poly(rng, p, 3,
                     2 if typ == 1 and j == s-1 else 1)
                     for j in range(s)] for i in range(s)]
                if typ == 2:
                    # Identically singular linear part with shared
                    # constant row kernel but higher-order corrections.
                    for j in range(s):
                        L[-1][j] = {ij:c for ij,c in L[-1][j].items()
                                    if sum(ij) >= 2}
                if typ == 3:
                    # Same linear column; degree-one determinant cancels.
                    for i in range(s):
                        L[i][-1] = add(
                            {ij:c for ij,c in L[i][-1].items() if sum(ij)>=2},
                            {ij:c for ij,c in L[i][0].items() if sum(ij)==1}, p)
                if typ == 4:
                    # Triangular presentation, unequal entry/column orders.
                    for i in range(s):
                        for j in range(i):
                            L[i][j] = {}
                if typ == 5:
                    # Full determinant zero before the harmless lift.
                    for i in range(s):
                        L[i][-1] = {}
                det = determinant(L, p)
                if not det:
                    for i in range(s):
                        L[i][i] = add(L[i][i], {(10*s+p, 0): 1}, p)
                    det = determinant(L, p)
                    assert det
                D = min(map(sum, det))
                b = colength(L, p)
                assert D*p-D*D//4 <= b <= D*p, (p,s,trial,D,b)
                if D >= p:
                    assert b >= p*(p+1)//2
                if b < p*p:
                    assert eligible(p, b), (p,s,trial,D,b)
                n += 1
    return n


if __name__ == "__main__":
    print("square presentations:", run_presentations(), "PASS")
    print("attaining presentations:", run_witnesses(), "PASS")
