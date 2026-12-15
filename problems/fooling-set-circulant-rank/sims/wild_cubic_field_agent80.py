"""Exact certificates for the fixed cubic real field rank theorem.

Requires SymPy; all elimination is over cyclotomic number fields, not floats.
The analytic reduction and lifting argument are in the companion manuscript.
"""
from itertools import combinations, product
from collections import Counter
from sympy.polys.domains import QQ


def eliminate(rows, cols, K):
    a = [list(row) for row in rows]
    k = 0
    pivots = []
    for j in range(cols):
        i = next((i for i in range(k, len(a)) if a[i][j] != K.zero), None)
        if i is None:
            continue
        a[i], a[k] = a[k], a[i]
        v = a[k][j]
        a[k] = [x / v for x in a[k]]
        for i in range(len(a)):
            if i == k:
                continue
            v = a[i][j]
            if v != K.zero:
                a[i] = [x - v * y for x, y in zip(a[i], a[k])]
        pivots.append(j)
        k += 1
        if k == len(a):
            break
    return a, pivots


def solve(rows, K):
    d = len(rows[0]) - 1
    a, pivots = eliminate(rows, d, K)
    if any(row[-1] != K.zero for row in a[len(pivots):]):
        return None, len(pivots)
    out = [K.zero] * d
    for j, row in zip(pivots, a):
        out[j] = row[-1]
    return out, len(pivots)


def local_cases():
    K = QQ.cyclotomic_field(9)
    z = [K.unit ** i for i in range(9)]
    cos = lambda i: (z[i % 9] + z[-i % 9]) / 2
    gs = [(j, s, (-cos(j * (s - 1)), K.one / 2, -cos(2 * j)))
          for j in (1, 2, 4) for s in (3, 6)]
    orientations = list(product(*[(i, 9 - i) for i in (1, 2, 4)]))
    Jsets = [tuple(sorted(set(t) | {-x % 9 for x in t}))
             for t in combinations((1, 2, 4), 2)]
    return K, z, gs, orientations, Jsets


def check_local_necessity():
    K, z, gs, orientations, _ = local_cases()
    count = 0
    feasible = Counter()
    for b in (0, 1):
        for k in range(5):
            for T in combinations(range(1, 5), k):
                S = tuple(sorted(({0} if b else set()) | set(T) | {-t % 9 for t in T}))
                for Z in orientations:
                    rows = (0, 3, 6) + Z
                    A = [[z[(i * t) % 9] for t in S] for i in rows]
                    for _, _, g in gs:
                        count += 1
                        C, _ = solve([a + [v] for a, v in zip(A, g + (K.zero,) * 3)], K)
                        if C is None:
                            continue
                        prim = sum(t % 3 != 0 for t in S)
                        pair = 3 in S and 6 in S
                        assert prim == 6 or (prim == 4 and pair), (S, Z, g)
                        feasible[len(S), prim, pair, bool(b)] += 1
    assert count == 1536
    assert feasible == Counter({(6, 4, True, False): 144,
                                (7, 4, True, True): 144,
                                (8, 6, True, False): 48,
                                (9, 6, True, True): 48,
                                (7, 6, False, True): 36})
    print('PASS local necessary support: 1536 exact systems, 420 feasible', flush=True)


def check_rank32():
    K, z, gs, orientations, Jsets = local_cases()
    zero = K.zero
    zero_systems = cross_systems = masks = 0
    for J in Jsets:
        # For each zero mask, eliminate the four unrestricted high
        # coefficients; remaining rows are conditions on the two low ones.
        constraints = {}
        for mask in range(512):
            T = [i for i in range(9) if mask >> i & 1]
            M = [[z[(i * t) % 9] for t in J] + [z[3 * i % 9], z[-3 * i % 9]] for i in T]
            a, pivots = eliminate(M, 4, K)
            constraints[mask] = tuple(tuple(row[-2:]) for row in a[len(pivots):]
                                      if row[-2:] != [zero, zero])

        def possible(mask, A, B):
            return all(u * A + v * B == zero for u, v in constraints[mask])

        S = J + (3, 6)
        for Z in orientations:
            rows = (0, 3, 6) + Z
            for j, s, g in gs:
                C, r = solve([[z[i * t % 9] for t in S] + [y]
                              for i, y in zip(rows, g + (zero,) * 3)], K)
                zero_systems += 1
                assert C is not None and r == 6 and C[-2] != zero and C[-1] != zero
                A, B = C[-2:]
                for v in (1, 2, 4):
                    # H(x)=a*z^(vx)+b*z^(-vx) on Z/9, and
                    # H(3t)=A*w^t+B*w^(-t), w=z^3.
                    a, b = (A, B) if v % 3 == 1 else (B, A)
                    c, d = a * z[v], b * z[-v % 9]
                    e, f = b * z[v], a * z[-v % 9]
                    if v % 3 == 2:
                        c, d = d, c
                        e, f = f, e
                    cross_systems += 1
                    for mask in range(512):
                        masks += 1
                        assert not (possible(mask, c, d) and possible(511 ^ mask, e, f)), (J, Z, j, s, v, mask)
        print('PASS rank-32 exclusion for primitive pairs', J, flush=True)
    assert (zero_systems, cross_systems, masks) == (144, 432, 221184)
    print('PASS rank-32 exclusion: 144 local systems, 221184 exact mask tests', flush=True)


def check_witnesses():
    K = QQ.cyclotomic_field(27)
    z = [K.unit ** i for i in range(27)]
    zero, one = K.zero, K.one
    cos = lambda i: (z[3 * i % 27] + z[-3 * i % 27]) / 2
    S = (0, 2, 4, 5, 7, 11, 12, 13, 14, 15, 16, 20, 22, 23, 25)
    group = [u for u in range(27) if u % 9 in (1, 8)]
    assert len(group) == 6 and all({u * t % 27 for t in S} == set(S) for u in group)

    def action(x, u):
        v = zero
        for c in x.to_list():
            v = v * z[u] + K.convert(c)
        return v

    def fixed(f):
        return all(action(x, 10) == x and action(x, 26) == x for x in f)

    def spectrum(f):
        return {t for t in range(27) if sum((f[i] * z[-i * t % 27] for i in range(27)), zero) != zero}

    g = (-cos(2), one / 2, -cos(2))
    rows = [(0, g[0]), (9, g[1]), (18, g[2])] + [(i, zero) for i in range(1, 14) if i != 9]
    C, r = solve([[z[i * t % 27] for t in S] + [y] for i, y in rows], K)
    assert C is not None and r == 15
    F = [sum((c * z[i * t % 27] for c, t in zip(C, S)), zero) for i in range(27)]
    assert all(F[i] == y for i, y in rows) and fixed(F) and spectrum(F) == set(S)
    assert all(F[i] * F[-i] == zero for i in range(1, 27) if i % 9 != 0)
    h = [F[x % 27] + (cos(x // 9 - 1) if x % 9 == 0 else zero) for x in range(81)]
    assert h[0] != zero
    h = [x / h[0] for x in h]
    assert h[0] == one and all(h[i] * h[-i] == zero for i in range(1, 81)) and fixed(h)
    mean = sum(h, zero) / 81
    assert mean != zero

    masks = (7, 31, 31)
    ZA = [c + 3 * t for c, m in enumerate(masks) for t in range(9) if m >> t & 1]
    ZB = [(-c - 3 * t) % 27 for c, m in enumerate(masks) for t in range(9) if not m >> t & 1]
    assert len(ZA) == 13 and len(ZB) == 14 and all(i in ZA or -i % 27 in ZB for i in range(27))
    cross = []
    for Z in (ZA, ZB):
        C, r = solve([[z[i * t % 27] for t in S[1:]] + [-one] for i in Z], K)
        assert C is not None and r == len(Z)
        f = [one + sum((c * z[i * t % 27] for c, t in zip(C, S[1:])), zero) for i in range(27)]
        f = [sum((action(x, u) for u in group), zero) / len(group) for x in f]
        assert all(f[i] == zero for i in Z) and fixed(f)
        assert sum(f, zero) == 27 * one and spectrum(f) == set(S)
        cross.append(f)
    A, B = cross
    assert all(A[i] * B[-i] == zero for i in range(27))

    # Verify the literal higher-order functions independently of the
    # analytic spectrum count, which follows from coset Fourier inversion.
    for q in (1, 3, 9):
        n = 81 * q
        f = [zero] * n
        for t in range(81):
            f[q * t] = h[t]
        for x in range(1, (q + 1) // 2):
            for t in range(81):
                f[(x + q * t) % n] = mean * A[t % 27]
                f[(-x + q * t) % n] = mean * B[t % 27]
        assert f[0] == one and all(f[i] * f[-i] == zero for i in range(1, n))
        assert all(sum((f[(x + q * t) % n] for t in range(81)), zero) == 81 * mean for x in range(q))
        assert fixed(f)
    print('PASS exact rank-33 witness, complementary mean-one vectors, and lifts n=81,243,729', flush=True)


if __name__ == '__main__':
    check_local_necessity()
    check_rank32()
    check_witnesses()
