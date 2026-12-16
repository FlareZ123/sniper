"""Exact finite regression for sharp capped marginal correction.
No external libraries; integer transport masses, rational normalization.
"""
from fractions import Fraction as Q
from itertools import product
import random


def balanced_matrices(n, r):
    rows = [v for v in product(range(r + 1), repeat=n) if sum(v) == r]
    for rs in product(rows, repeat=n):
        if all(sum(row[j] for row in rs) == r for j in range(n)):
            yield sum(rs, ())


def check_small():
    rng = random.Random(10920261211)
    cases = 0
    for n, r, trials in [(2, 4, 400), (3, 2, 1000), (3, 3, 500), (4, 1, 400)]:
        feasible_unbounded = list(balanced_matrices(n, r))
        scale = n * r
        for _ in range(trials):
            witness = rng.choice(feasible_unbounded)
            cap = tuple(rng.randint(v, r) for v in witness)
            candidates = [m for m in feasible_unbounded if all(x <= y for x, y in zip(m, cap))]
            M = Q(n * max(cap), r)
            for k in range(10):
                f = tuple(rng.randint(0, v) for v in cap)
                if k == 0:
                    f = tuple(witness)
                D = Q(sum(abs(sum(f[n*i+j] for j in range(n)) - r) for i in range(n)) +
                      sum(abs(sum(f[n*i+j] for i in range(n)) - r) for j in range(n)), 2*scale)
                distance = Q(min(sum(abs(a-b) for a,b in zip(f,g)) for g in candidates), scale)
                assert distance**2 <= 8*M*D, (n,r,cap,f,D,distance)
                cases += 1
    return cases


def check_sharp_paths():
    tested = 0
    for N in range(4, 404, 2):
        a = Q(1,3)
        w = a/N
        H = 6
        rho = H*w
        b = a*(1-rho)
        d = 1-a-b
        assert b > 0 and H*a/2 == 1 and H*b/2 + rho == 1 and H*d >= 1
        t = H*w*w
        # Comparison f: shift on N-1 edges, plus last diagonal. The
        # only possible exact target cell masses have all diagonal entries t.
        f = {(i,i+1): t for i in range(N-1)}
        f[N-1,N-1] = t
        g = {(i,i): t for i in range(N)}
        r_f = [sum(v for (i,j),v in f.items() if i==k) for k in range(N)]
        c_f = [sum(v for (i,j),v in f.items() if j==k) for k in range(N)]
        assert r_f == [t]*N and c_f == [0] + [t]*(N-2) + [2*t]
        D = sum(abs(v-t) for v in c_f)/2
        dist = sum(abs(f.get(ij,0)-g.get(ij,0)) for ij in f.keys()|g.keys())
        assert D == t and dist == 2*(N-1)*t
        assert dist**2 == 4*(a-w)**2*H*D
        tested += 1
    return tested

if __name__ == '__main__':
    print('exact integer marginal-defect comparisons:', check_small())
    print('exact rational sharp paths:', check_sharp_paths())
