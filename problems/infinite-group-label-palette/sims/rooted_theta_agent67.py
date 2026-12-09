"""Exact lower-table closure for block trees of bridges, cycles and rooted thetas.
Run in sims/ beside the pinned A19 affine_cactus_agent19.py and
theta_cactus_agent19.py. Python 3 + NumPy; assertions enabled.
No bound on block count, degrees, path lengths, or nesting depth.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
import numpy as np
import affine_cactus_agent19 as c
import theta_cactus_agent19 as t


def theta_table(roots, U):
    """One direct terminal edge and one nondirect other path; root on the
    third path, with one direct arc and one nondirect arc to the terminals.
    State (p,x): terminal target p and color x of the other path's end edge.
    Each port-entry must have a witness for EVERY pair of root representatives.
    """
    N = c.N
    rr = [(h, s, F) for (h, s), Fs in roots.items() for F in Fs]
    K = [0] * (3*N)
    for p, q in product(range(N), repeat=2):
        if not (c.ADJ[p] >> q) & 1:
            continue
        for x, y in product(range(3), repeat=2):
            if int(U[p, q]) >> (3*x+y) & 1:
                K[3*p+x] |= 1 << (3*q+y)

    @lru_cache(None)
    def image(v):
        o = 0
        for i in c.bits(v):
            o |= K[i]
        return o

    C = [[[0 for _ in rr] for _ in range(3)] for _ in range(3)]
    for j, (h, s, F) in enumerate(rr):
        for p, (d, i, q, _) in enumerate(c.TGT):
            if d != c.adddeg(h, 3):
                continue
            for x, y, z in product(range(3), repeat=3):
                w = c.plus(c.plus(c.E[x], c.E[y]), c.E[z])
                if F[p] & c.bit(i, c.valsub(i, q, c.proj(i, w))):
                    C[z][y][j] |= 1 << (3*p+x)

    # Terminal states (p,x) admitted by direct or nondirect root arc.
    D = [sum(7 << (3*p) for p in range(N) if c.ADJ[r] >> p & 1)
         for r in range(N)]
    A = [[[sum(7 << (3*p) for p in range(N)
               if int(U[r, p]) >> (3*a+y) & 1)
           for y in range(3)] for a in range(3)] for r in range(N)]
    S = [[[[image(C[z][a][j] & D[r]) for j in range(len(rr))]
           for a in range(3)] for r in range(N)] for z in range(3)]
    Q = [[[[((C[z][0][j] & A[r][a][0]) |
              (C[z][1][j] & A[r][a][1]) |
              (C[z][2][j] & A[r][a][2])) for j in range(len(rr))]
           for a in range(3)] for r in range(N)] for z in range(3)]
    H = [0]*N
    tests = 0
    for r in range(N):
        for a in range(3):
            for b in range(a, 3):
                port = c.PORT[a, b][r] & c.MASK[r]
                if not port:
                    continue
                tests += 1
                if all(any((S[z][r][a][f] & Q[z][r][b][g]) or
                           (a != b and S[z][r][b][f] & Q[z][r][a][g])
                           for z in range(3))
                       for f, g in product(range(len(rr)), repeat=2)):
                    H[r] |= port
    print('theta-port candidates', tests, 'retained',
          sum(v.bit_count() for v in H), 'terminal pairs', len(rr)**2, flush=True)
    return tuple(H)


def common_relation(T, W):
    L = t.lower_paths(T, W)
    U = np.bitwise_and.reduce(L, axis=0)
    # Check containment in every path representative, not just discovery order.
    assert all(t.subset(U, t.path_mask(A)) for A in T+W)
    return U, len(L)


def verify(R, B, T, W):
    c.verify(R, B, T, W)
    U, l = common_relation(T, W)
    H = theta_table(R, U)
    assert c.contains(B[2, 2], H)
    print('PASS rooted theta closure', sum(map(len, R.values())),
          sum(map(len, B.values())), len(T), len(W), l,
          'theta entries', sum(v.bit_count() for v in H), flush=True)


def discover():
    R, B, T, W = c.discover()
    for rnd in range(20):
        R = c.roots(B)
        Bnew = defaultdict(list)
        T = []
        for (h, s), Fs in R.items():
            for F in Fs:
                c.addmin(Bnew[1, min(2, s+1)], c.bridge(h, F))
                c.addmin(T, c.trans(h, F))
        W = c.walks(T, W)
        for A in W:
            c.addmin(Bnew[2, 2], c.close(A))
        for k, Fs in B.items():
            for F in Fs:
                c.addmin(Bnew[k], F)
        U, l = common_relation(T, W)
        c.addmin(Bnew[2, 2], theta_table(R, U))
        print('round', rnd, 'R', sum(map(len, R.values())),
              'B', sum(map(len, Bnew.values())), 'T', len(T),
              'W', len(W), 'L', l, flush=True)
        if all(set(Bnew.get(k, [])) == set(B.get(k, []))
               for k in set(B)|set(Bnew)):
            return R, Bnew, T, W
        B = Bnew
    raise AssertionError('not closed')


if __name__ == '__main__':
    verify(*discover())
