#!/usr/bin/env python3
"""Exact finite certificate for the four-character rank-zero parity theorem.

Uses integer relative Manin symbols, Heilbronn T_2, and traces of the
companion matrix [[T_2,-2I],[I,0]]. The finite period checks are complete
by Cayley-Hamilton, not extrapolated from a long initial prefix.
Dependencies: Python 3.11+, NumPy and SciPy (integer arrays only).
"""
from collections import defaultdict, deque
from itertools import combinations, product
from math import prod
import numpy as np
from scipy.sparse import csr_matrix

PRIMES = (3, 5, 11, 13)
S = (0, -1, 1, 0)
R = (0, -1, 1, -1)
H2 = ((1, 0, 0, 2), (1, 0, 1, 2), (2, 0, 0, 1), (2, 1, 0, 1))
# N: (relative rank, certified trace period, proper parity table on 5|n)
# The proper tables are ordered by n mod 8 = 1,3,5,7.
EXPECTED = {
    3: (1, 1, (1, 1, 1, 1)), 5: (1, 1, (1, 1, 1, 1)),
    11: (3, 1, (1, 1, 1, 1)), 13: (1, 1, (1, 1, 1, 1)),
    15: (5, 2, (0, 0, 0, 0)), 33: (9, 2, (0, 0, 0, 0)),
    39: (9, 4, (0, 1, 0, 1)), 55: (13, 4, (1, 0, 1, 0)),
    65: (13, 4, (1, 0, 1, 0)), 143: (29, 10, (0, 0, 0, 0)),
    165: (49, 8, (1, 0, 0, 1)), 195: (57, 4, (0, 0, 0, 0)),
    429: (113, 20, (0, 0, 0, 0)), 715: (169, 20, (1, 1, 1, 1)),
    2145: (673, 280, None),
}
G7 = (0, 1, 1, 1, 0, 1, 0)
GLOG = tuple(G7[pow(3, j, 7)] for j in range(6))


def manin_matrix(ps):
    """Integral matrix in a free lattice spanning rational relative homology.

    S-fixed generators and R-fixed relations are saturated (kill their
    torsion). The remaining S-pairs are oriented edges, and R-orbits give
    vertex incidence relations. Eliminating a spanning tree gives an
    integral basis with no division.
    """
    vals = list(product(*(range(p + 1) for p in ps)))
    lookup = {x: i for i, x in enumerate(vals)}

    def act(x, mat):
        a, b, c, d = mat
        y = []
        for p, t in zip(ps, x):
            u, v = (1, 0) if t == p else (t, 1)
            u, v = (a*u + c*v) % p, (b*u + d*v) % p
            assert u or v
            y.append(u*pow(v, -1, p) % p if v else p)
        return lookup[tuple(y)]

    sp = [act(x, S) for x in vals]
    rp = [act(x, R) for x in vals]
    L = len(vals)
    assert all(sp[sp[i]] == i and rp[rp[rp[i]]] == i for i in range(L))
    ereps = [i for i in range(L) if i < sp[i]]
    emap = {i: (j, 1) for j, i in enumerate(ereps)}
    emap.update({sp[i]: (j, -1) for j, i in enumerate(ereps)})
    vreps = [i for i in range(L) if i == min(i, rp[i], rp[rp[i]])]
    orbits = [sorted(set((r, rp[r], rp[rp[r]]))) for r in vreps]
    vmap = {i: v for v, orb in enumerate(orbits) for i in orb}
    nv, ne = len(vreps), len(ereps)
    rel = []
    adj = [[] for _ in vreps]
    for i, r in enumerate(ereps):
        u, v = vmap[r], vmap[sp[r]]
        if u != v:
            adj[u].append((v, i))
            adj[v].append((u, i))
    for orb in orbits:
        d = defaultdict(int)
        for x in orb:
            if x in emap:
                e, s = emap[x]
                d[e] += s
        rel.append({e: s for e, s in d.items() if s})
    parent = [None]*nv
    parent[0] = (-1, -1)
    q, order, tree = deque([0]), [], set()
    while q:
        u = q.popleft()
        order.append(u)
        for v, e in adj[u]:
            if parent[v] is None:
                parent[v] = (u, e)
                tree.add(e)
                q.append(v)
    assert len(order) == nv and len(tree) == nv-1
    basis = [e for e in range(ne) if e not in tree]
    nf = {e: {j: 1} for j, e in enumerate(basis)}
    for u in order[:0:-1]:
        _, te = parent[u]
        c = rel[u][te]
        assert abs(c) == 1
        a = defaultdict(int)
        for e, s in rel[u].items():
            if e != te:
                for j, k in nf[e].items():
                    a[j] -= c*s*k
        nf[te] = {j: k for j, k in a.items() if k}

    def red(terms):
        a = defaultdict(int)
        for i, s in terms:
            if i in emap:
                e, t = emap[i]
                for j, k in nf[e].items():
                    a[j] += s*t*k
        return {j: k for j, k in a.items() if k}

    h2 = [[act(x, M) for M in H2] for x in vals]

    def hecke(terms):
        return red((y, s) for i, s in terms for y in h2[i])

    # Check every original relation and its image, including elliptic ones.
    for i in range(L):
        sr = [(i, 1), (sp[i], 1)]
        rr = [(i, 1), (rp[i], 1), (rp[rp[i]], 1)]
        assert not red(sr) and not red(rr)
        assert not hecke(sr) and not hecke(rr)
    A = np.zeros((len(basis), len(basis)), dtype=np.int64)
    for j, e in enumerate(basis):
        for i, c in hecke([(ereps[e], 1)]).items():
            assert abs(c) < 2**31
            A[i, j] = c
    return A


def relative_traces(A, last, mod):
    """Trace P_n(A) mod mod, P0=2I,P1=A,Pn=A P_{n-1}-2 P_{n-2}."""
    # Explicit bound ensures NumPy/SciPy signed 64-bit arithmetic is exact.
    maxrowsum = max(map(int, np.sum(np.abs(A), axis=1)))
    assert (maxrowsum+2)*mod < 2**62
    d = len(A)
    assert d*mod < 2**62
    B = 2*np.eye(d, dtype=np.int64)
    C = A.copy() % mod
    M = csr_matrix(A)
    t = np.empty(last+1, dtype=np.int64)
    t[0], t[1] = int(B.trace()) % mod, int(C.trace()) % mod
    for n in range(2, last+1):
        D = (M@C - 2*B) % mod
        t[n] = int(D.trace()) % mod
        B, C = C, D
    return t


def cum_parity(relative, n, ps):
    """Class-number-weighted + projection mod 2 for odd n."""
    assert n % 2 == 1
    cusps = 2**len(ps)
    mod = 4*cusps
    b = (relative - (cusps-1)*(1+pow(2, n, mod))) % mod
    assert b % 2 == 0
    trace = b//2
    ss = cusps//2 if set(ps) <= {3, 11} or set(ps) <= {5, 13} else 0
    u = (pow(2, n, 2*cusps)+1-cusps-ss-trace) % (2*cusps)
    assert u % cusps == 0
    return u//cusps


def main():
    all_moments = {}
    comparisons = 0
    # On a d x d companion matrix, d consecutive zeros of a difference
    # trace sequence imply all subsequent zeros, by Cayley-Hamilton.
    for k in range(1, 5):
        for ps in combinations(PRIMES, k):
            N = prod(ps)
            rank, period, proper = EXPECTED[N]
            A = manin_matrix(ps)
            assert len(A) == rank and 280 % period == 0
            d, mod = 2*rank, 2**(k+2)
            last = max(6+d-1+period, 286)
            t = relative_traces(A, last, mod)
            assert np.array_equal(t[6:6+d], t[6+period:6+period+d]), N
            comparisons += d
            table = {}
            for n in range(7, 287, 2):
                u = cum_parity(int(t[n]), n, ps)
                table[n % 280] = u
                if n % 5 == 0:
                    if proper is not None:
                        assert u == proper[(n % 8-1)//2], (N, n)
                    else:
                        assert u == G7[n % 7] ^ (n % 8 in (5, 7)), n
            if proper is not None:
                assert sum(proper) % 2 == 0  # affine on (Z/8Z)^*
            all_moments[ps] = table
            print(f'N={N}: relative rank {rank}, T2 nnz {np.count_nonzero(A)}, '
                  f'period {period}, {d} exact trace comparisons', flush=True)
    assert GLOG == (1, 1, 1, 0, 0, 1)
    assert tuple(GLOG[(j-1)%6]^GLOG[(j+1)%6] for j in range(6)) == (0,0,1,1,1,1)
    assert tuple(GLOG[j]^GLOG[j+3] for j in range(3)) == (1,1,0)
    # The affine lower moments have zero mixed difference for all unit pairs.
    for _, _, f in EXPECTED.values():
        if f is None:
            continue
        for x,p,q in product((1,3,5,7), repeat=3):
            value = lambda r: f[(r%8-1)//2]
            assert value(x)^value(x*p)^value(x*q)^value(x*p*q) == 0
    # Exact tensor on the full mixed exponent residue grid. Every parity
    # is the inversion of the complete set of 16 Boolean zeta moments.
    def moment(ps, n):
        return all_moments[ps][n%280] if ps else 1
    for b,c in product(range(2,8), repeat=2):
        f=[]
        for m in range(16):
            ps=tuple(PRIMES[i] for i in range(4) if (m>>i)&1)
            f.append(moment(ps,3**b*5**c)^moment(ps,3**(b-1)*5**c)
                     ^moment(ps,3**b*5**(c-1))^moment(ps,3**(b-1)*5**(c-1)))
        x=[sum(f[j] for j in range(16) if j&m==m)%2 for m in range(16)]
        assert x == [int((b-c)%6 not in (0,1))]*16, (b,c,x)
    # For arbitrary support, the pair-fold h is a nonzero even-weight
    # 3-vector. Every nontrivial shift difference preserves that property.
    for h in ((1,1,0),(1,0,1),(0,1,1)):
        for k in (1,2):
            assert sum(h[j]^h[(j-k)%3] for j in range(3))==2
    print(f'PASS: {comparisons} exact trace comparisons certify all 15 periods; '
          '2100 odd residue moments, 36 full tensors, affine and nonzero-fold checks.')


if __name__ == '__main__':
    main()
