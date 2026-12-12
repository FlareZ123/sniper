"""Exact rational regressions for affine profile decomposition and Poisson fibres.
The real-analytic concentration and rare-event estimates are proved in prose.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import factorial, log
from random import Random

rng = Random(561212)

def chi(c, x):
    return -1 if (c & x).bit_count() & 1 else 1

def conv(p, q):
    out = [F(0)] * len(p)
    for i, a in enumerate(p):
        if a:
            for j, b in enumerate(q):
                if b:
                    out[i ^ j] += a * b
    return out

def powers(p, nmax):
    out = [[F(1)] + [F(0)] * (len(p) - 1)]
    for _ in range(nmax):
        out.append(conv(out[-1], p))
    return out

def split(p, space, cap):
    """Leaves carry original (unnormalized) mass; return weighted split count."""
    mass = sum(p[x] for x in space)
    if not mass:
        return [], F(0)
    b = space[0]
    for c in range(len(p)):
        vals = [chi(c, x ^ b) for x in space]
        if min(vals) == max(vals):
            continue
        bias = sum(p[x] * chi(c, x ^ b) for x in space) / mass
        if abs(bias) > F(1, 2):
            if cap == 0:
                return [(space, mass, False)], F(0)
            pos = [x for x in space if chi(c, x) == 1]
            neg = [x for x in space if chi(c, x) == -1]
            assert len(pos) == len(neg) == len(space) // 2
            left, a = split(p, pos, cap - 1)
            right, b = split(p, neg, cap - 1)
            return left + right, mass + a + b
    return [(space, mass, True)], F(0)

def test_split():
    nodes = Fourier = 0
    for d in range(1, 6):
        n = 1 << d
        for trial in range(35):
            w = [rng.randrange(0, 10) ** (1 + trial % 3) for _ in range(n)]
            if not sum(w):
                w[0] = 1
            p = [F(x, sum(w)) for x in w]
            D = n * max(p)
            cap = trial % (d + 1)
            leaves, cost = split(p, list(range(n)), cap)
            assert sum(a for _, a, _ in leaves) == 1
            rebuilt = [F(0)] * n
            for space, a, good in leaves:
                for x in space:
                    rebuilt[x] += p[x]
                # Shift to the linear subspace, without changing probabilities.
                b = space[0]
                H = {x ^ b for x in space}
                assert 0 in H and all(x ^ y in H for x in H for y in H)
                q = [F(0)] * n
                for x in space:
                    q[x ^ b] = p[x] / a
                D1 = len(H) * max(q)
                assert D1 <= D / a and D1 >= 1
                nodes += 1
                if not good:
                    continue
                chars = {tuple(chi(c, x) for x in sorted(H)): c for c in range(n)}
                assert len(chars) == len(H)
                hats = [sum(q[x] * chi(c, x) for x in H) for c in chars.values()]
                nontrivial = [h for h in hats if h != 1]
                assert len(nontrivial) == len(H) - 1
                assert all(abs(h) <= F(1, 2) for h in nontrivial)
                assert sum(h*h for h in hats) == len(H)*sum(z*z for z in q)
                for k, pk in enumerate(powers(q, 6)[1:], 1):
                    assert sum(pk) == 1 and all(pk[x] == 0 for x in range(n) if x not in H)
                    assert max(pk) <= D1 / len(H)
                    for x in H:
                        if k >= 2:
                            assert abs(len(H)*pk[x]-1) <= F(1, 2)**(k-2)*(D1-1)
                            Fourier += 1
            assert rebuilt == p
            c0 = log(2) + .75 * log(.75) + .25 * log(.25)
            assert float(cost) * c0 <= log(float(D)) + 1e-10
    return nodes, Fourier

def test_fibres():
    checks = classes = 0
    for trial in range(24):
        d = 2 if trial % 3 else 3
        n = 1 << d
        q = 2 if d == 3 else 3
        cap = 6
        direct = {(0, 0): F(1)}
        all_classes = []
        for j in range(q):
            w = [rng.randrange(0, 6) for _ in range(n)]
            if not sum(w):
                w[0] = 1
            p = [F(x, sum(w)) for x in w]
            lam = F(rng.randrange(1, 8), rng.randrange(1, 5))
            arr = defaultdict(F)
            fibres = defaultdict(dict)
            for k, pk in enumerate(powers(p, cap)):
                for x, a in enumerate(pk):
                    if a:
                        mass = lam**k / factorial(k) * a
                        arr[k, x] = mass
                        fibres[k > 0, k % 4, x][k] = mass
            nxt = defaultdict(F)
            for (r, x), a in direct.items():
                for (s, y), b in arr.items():
                    if r+s <= cap:
                        nxt[r+s, x^y] += a*b
            direct = nxt
            all_classes.append(list(fibres.items()))
        reconstructed = defaultdict(F)
        for combo in product(*all_classes):
            pol = {0: F(1)}
            tgt = res = 0
            any_active = False
            for (active, residue, x), a in combo:
                tgt ^= x
                res = (res + residue) % 4
                any_active |= active
                nxt = defaultdict(F)
                for r, b in pol.items():
                    for s, c in a.items():
                        if r+s <= cap:
                            nxt[r+s] += b*c
                pol = nxt
            for r, a in pol.items():
                assert r % 4 == res and (r > 0) == any_active
                reconstructed[r, tgt] += a
                classes += 1
        assert reconstructed == direct
        checks += len(direct)
    return checks, classes

if __name__ == '__main__':
    a, b = test_split()
    c, d = test_fibres()
    print(f'PASS {a} decomposition leaves; {b} exact Fourier/mixing bounds; '
          f'{c} direct compound-Poisson entries; {d} fibre coefficient contributions')
