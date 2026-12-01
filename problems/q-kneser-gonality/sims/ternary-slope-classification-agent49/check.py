#!/usr/bin/env python3
"""Exact classification of ternary aligned paired-core trace slopes.
Run: OPENBLAS_NUM_THREADS=1 python check.py
Requires Python 3, NumPy, and a C++17 compiler (g++). No search heuristic.
All coefficient arithmetic is over F_3; the finite searches use exact lists.
"""
import itertools
import os
import subprocess
import tempfile
from pathlib import Path
import numpy as np

root = Path(__file__).resolve().parent
ns = {}
exec((root.parent / 'ternary-aligned-core-agent49.py').read_text().split('# Coordinates (w,z,y,x)')[0], ns)
ADD, MUL, INV, DIG = [ns[x] for x in ('ADD', 'MUL', 'INV', 'DIG')]


def rref(M, n=None):
    M = M.copy() % 3
    rows, cols = M.shape
    r, piv = 0, []
    for j in range(cols if n is None else n):
        ix = np.flatnonzero(M[r:, j])
        if not len(ix):
            continue
        i = r + ix[0]
        M[[r, i]] = M[[i, r]]
        M[r] = M[r] * M[r, j] % 3
        ix = np.flatnonzero(M[:, j]); ix = ix[ix != r]
        M[ix, j:] = (M[ix, j:] - M[ix, j, None] * M[r, j:]) % 3
        piv.append(j); r += 1
        if r == rows:
            break
    return M, piv


def null(M):
    R, p = rref(M)
    fr = [j for j in range(M.shape[1]) if j not in set(p)]
    K = np.zeros((M.shape[1], len(fr)), np.int16)
    K[fr, np.arange(len(fr))] = 1
    K[p, :] = -R[:len(p), fr] % 3
    assert np.all(M @ K % 3 == 0)
    return K


def affine(A, b):
    R, p = rref(np.hstack((A, b[:, None])), A.shape[1])
    r = len(p)
    if np.any(R[r:, -1]):
        return None
    z = np.zeros(A.shape[1], np.int16); z[p] = R[:r, -1]
    fr = [j for j in range(A.shape[1]) if j not in set(p)]
    K = np.zeros((A.shape[1], len(fr)), np.int16)
    K[fr, np.arange(len(fr))] = 1; K[p, :] = -R[:r, fr] % 3
    assert np.all(A @ z % 3 == b % 3) and np.all(A @ K % 3 == 0)
    return z, K


def basis(M):
    R, p = rref(M)
    return R[:len(p)], p


# Every trace offset Q_a(w) is an arbitrary quadratic form in four coordinates.
mons = list(itertools.combinations_with_replacement(range(4), 2))
exps = list(itertools.product(range(3), repeat=3))
ts = [a for a in range(1, 81) if next(x for x in DIG[a] if x) == 1]
uvals = [sum(a[j] * 3**(j+1) for j in range(3)) for a in exps]
L, D = [], []
for t in ts:
    w = INV[t]
    v = np.array([DIG[w][i] * DIG[w][j] % 3 for i, j in mons], np.int16)
    for u in uvals:
        a = MUL[t][u]; b = ADD[a][t]; c = ADD[b][t]
        l = np.zeros(810, np.int16); g = l.copy()
        for x in (a, b, c): l[x*10:(x+1)*10] = v
        g[a*10:(a+1)*10] = -v; g[b*10:(b+1)*10] = v
        L.append(l); D.append(g % 3)
L = np.array(L); D = np.array(D); assert L.shape == (1080, 810)
N = null(L); assert N.shape == (810, 177)
S = D @ N % 3; assert len(basis(S)[1]) == 149
E = np.array([[np.prod([a[j]**e[j] for j in range(3)], dtype=np.int16) % 3 for e in exps] for a in exps], np.int16)
R, p = rref(np.hstack((E, np.eye(27, dtype=np.int16))), 27)
assert p == list(range(27)); EI = R[:, 27:]
assert np.array_equal(E @ EI % 3, np.eye(27, dtype=np.int16))
coeff = EI @ S.reshape(40, 27, 177) % 3
for deg, dim in enumerate((149, 121, 66, 18, 4, 0, 0)):
    I = [i for i, e in enumerate(exps) if sum(e) >= deg]
    assert len(basis(coeff[:, I, :].reshape(-1, 177))[1]) == dim
print('line-sum rank 633, kernel dimension 177; slope rank 149; degree >= 1,2,3,4 dimensions 121,66,18,4', flush=True)

# Constant-slope classification and exact count.
one = exps.index((0, 0, 0)); nonconst = [i for i, e in enumerate(exps) if any(e)]
Kc = null(coeff[:, nonconst, :].reshape(-1, 177)); assert Kc.shape[1] == 56
Gc, pc = basis((coeff[:, one, :] @ Kc % 3).T); assert len(pc) == 28
fr = [j for j in range(40) if j not in set(pc)]
Hc = np.zeros((12, 40), np.int8); Hc[np.arange(12), fr] = 1; Hc[:, pc] = -Gc[:, fr].T % 3
assert np.all(Gc @ Hc.T % 3 == 0)
def subsets(A):
    V = np.zeros((1, 12), np.int8)
    for x in A.T: V = np.concatenate([V, (V+x) % 3])
    return V
P = 3**np.arange(12, dtype=np.int64); target = -Hc.sum(axis=1) % 3
left = np.bincount(subsets(Hc[:, :20]) @ P, minlength=3**12)
right = np.bincount(((target-subsets(Hc[:, 20:])) % 3) @ P, minlength=3**12)
assert int(left @ right) == 2085376
print('constant-slope trace-space dimension 56; 2,085,376 nowhere-zero slopes in the dimension-28 code', flush=True)

quad = [i for i, e in enumerate(exps) if sum(e) == 2]
lin = [i for i, e in enumerate(exps) if sum(e) == 1]
zero = [i for i, e in enumerate(exps) if sum(e) not in (0, 2)]
K = null(coeff[:, zero, :].reshape(-1, 177)); C = coeff @ K % 3
J = np.vstack([C[:, quad, :].reshape(240, -1), C[:, one, :]])
R, p = basis(J.T); assert len(p) == 76 and sum(j < 240 for j in p) == 48
Qrows, Crows = R[:48], R[48:]; Cgen = Crows[:, 240:].T; assert np.all(Crows[:, :240] == 0)
# The even quadratic projection code has dimension 48.
G, piv = basis(Qrows[:, :240]); assert len(piv) == 48
assert piv[:36] == list(range(36)) and piv[41] < 78 and piv[42:] == list(range(78, 84))
ls = [l for l in exps if any(l) and next(x for x in l if x) == 1]
forms = {}; choices = [np.zeros(6, np.int16)]
for sign in (1, 2):
    for l in ls:
        q = []
        for j in quad:
            e = exps[j]; z = sign
            for c, ee in zip(l, e): z = z*c**ee % 3
            if max(e) == 1: z = 2*z % 3
            q.append(z)
        forms[tuple(q)] = (sign, np.array([l[exps[j].index(1)] for j in lin], np.int16))
        choices.append(np.array(q, np.int16))
assert len(forms) == 26 and len(choices) == 27
Klin = null(coeff[:, [i for i, e in enumerate(exps) if sum(e) != 1], :].reshape(-1, 177))
LR, pl = basis((coeff[:, lin, :] @ Klin % 3).reshape(120, -1).T)
assert len(pl) == 55; Glin = LR.T.reshape(40, 3, 55)


def row(f, x):
    f.write(' '.join(map(str, x)) + '\n')


def run(exe, infile, *args):
    with infile.open('rb') as f:
        return subprocess.check_output([str(exe), *map(str, args)], stdin=f, text=True)


with tempfile.TemporaryDirectory(prefix='ternary-slope-') as td:
    td = Path(td)
    for name in ('quadratic', 'high', 'lift'):
        subprocess.run([os.environ.get('CXX', 'g++'), '-std=c++17', '-O3', str(root/(name+'.cpp')), '-o', str(td/name)], check=True)
    f = td/'quad.in'
    with f.open('w') as out:
        row(out, [48, 40]); row(out, range(40)); row(out, piv)
        for r in G: row(out, r)
        for _ in range(40):
            for r in choices: row(out, r)
    log = run(td/'quadratic', f)
    assert 'FINAL visits=186535791 partial=161 full=351' in log
    n = 0
    for line in log.splitlines():
        if not line.startswith('blocks:'): continue
        n += 1; a = list(map(int, line.split()[1:])); assert len(a) == 40
        q = np.array([[v//3**j % 3 for j in range(6)] for v in a], np.int16)
        qf = q.flatten(); qrow = qf[p[:48]] @ Qrows % 3; assert np.array_equal(qrow[:240], qf)
        c0 = qrow[240:]; active = np.flatnonzero(np.any(q != 0, axis=1)); inactive = [i for i in range(40) if i not in set(active)]
        signs, lvec, constraints, lm = [], [], [], []
        for i in range(40):
            if i in inactive: constraints.extend(Glin[i]); continue
            sig, ell = forms[tuple(q[i])]; signs.append(sig); lvec.append(ell)
            j = next(j for j, x in enumerate(ell) if x); lm.append(Glin[i, j] * ell[j] % 3)
            for k in range(3):
                if k != j: constraints.append((Glin[i, k]*ell[j] - Glin[i, j]*ell[k]) % 3)
        # Every admissible linear term is a translate of the pure quadratic term.
        V = null(np.array(constraints, np.int16)); W = np.array(lm) @ V % 3; assert V.shape[1] == 4
        trn = []
        for b in (1, 3, 9, 27):
            v = []
            for i, sig, ell in zip(active, signs, lvec):
                u = MUL[b][INV[ts[i]]]; co = np.array(DIG[u][1:][::-1], np.int16)
                v.append(2*sig*int(ell @ co) % 3)
            trn.append(v)
        assert len(basis(np.array(trn, np.int16))[1]) == 4
        assert len(basis(np.vstack([W.T, np.array(trn, np.int16)]))[1]) == 4
        # After translating, no linear term remains. Nonzero rank-one block
        # sig * ell^2 requires constant sig; zero block requires nonzero constant.
        sol = affine(Cgen[active], (np.array(signs, np.int16)-c0[active]) % 3)
        assert sol is not None; z, V = sol; assert V.shape[1] == 2
        for x in itertools.product(range(3), repeat=2):
            c = (c0 + Cgen @ ((z + V @ np.array(x, np.int16)) % 3)) % 3
            assert not np.all(c != 0)
    assert n == 351
    print('quadratic: 351 normalized nonzero rank-one parts; all linear parts removable by translation; all 9 constant lifts per part fail', flush=True)

    high = [i for i, e in enumerate(exps) if sum(e) >= 3]; low = [i for i, e in enumerate(exps) if sum(e) < 3]
    H = coeff[:, high, :].reshape(680, -1); HR, hp = basis(H.T); assert len(hp) == 18
    local = [basis(H[17*i:17*(i+1)].T)[0] for i in range(40)]
    assert all(x.shape == (11, 17) and np.array_equal(x, local[0]) for x in local)
    _, lp = basis(local[0]); assert len(lp) == 11
    Ghigh = HR.reshape(18, 40, 17)[:, :, lp].reshape(18, 440); assert len(basis(Ghigh)[1]) == 18
    f = td/'high.in'
    with f.open('w') as out:
        row(out, lp)
        for r in EI[high]: row(out, r)
        for r in local[0]: row(out, r)
        for r in Ghigh: row(out, r)
    listsfile = td/'lists.txt'; log = run(td/'high', f, listsfile)
    assert 'local full-support sign vectors=183230 high keys=138561 maxlist=80 zero-high=80' in log
    assert 'FINAL normalized_first=69280 visits=151515360 passed=3244' in log
    print('high degree: 183,230 admissible local sign vectors, 138,561 local keys; 3,244 normalized global candidates', flush=True)
    # Full global coefficient code, high key trits first, then lower coefficients.
    J = np.vstack([coeff[:, high, :][:, lp, :].reshape(440, -1), coeff[:, low, :].reshape(400, -1)])
    R, p = basis(J.T); assert len(p) == 149 and sum(j < 440 for j in p) == 18
    Qrows = R[:18]; Lrows = R[18:]; Lgen = Lrows[:, 440:].T.reshape(40, 10, 131)
    assert np.all(Lrows[:, :440] == 0)
    lists = {}
    for line in listsfile.read_text().splitlines():
        a = list(map(int, line.split())); lists[a[0]] = a[1:]
    assert sum(map(len, lists.values())) == 183230
    lines = [x for x in log.splitlines() if x.startswith('HIGH ')]
    assert len(lines) == 3244
    lines.sort(key=lambda line: sum(len(lists[int(k)]) == 1 for k in line.split('keys ')[1].split()), reverse=True)
    f = td/'lift.in'
    with f.open('w') as out:
        for r in EI[low]: row(out, r)
        for r in Lgen.reshape(400, 131): row(out, r)
        row(out, [len(lines)])
        for line in lines:
            ks = list(map(int, line.split('keys ')[1].split()))
            q = np.array([[a//3**j % 3 for j in range(11)] for a in ks], np.int16).flatten()
            qrow = q[p[:18]] @ Qrows % 3; assert np.array_equal(qrow[:440], q)
            row(out, ks); row(out, qrow[440:])
    log = run(td/'lift', f, listsfile)
    final = next(x for x in log.splitlines() if x.startswith('FINAL '))
    assert 'FINAL rejected=3244' in final and 'FOUND' not in log
    print(final, flush=True)
print('PASS: every full-support slope is constant on parallel label lines', flush=True)
