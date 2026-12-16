"""Exact rational diagnostic for finite switching and capped score identities.
No external libraries. Tests nonregular examples too; regularity is only needed
for the asymptotic mean and dU bound in the manuscript.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from math import comb
import random


def verify(k, E):
    E = tuple(frozenset(e) for e in E)
    assert len(set(E)) == len(E) and all(len(e) == k for e in E)
    assert all(len(e & f) <= 1 for e, f in combinations(E, 2))
    n = 1 + max(set.union(set(), *E))
    D = max(sum(v in e for e in E) for v in range(n))
    masks = tuple(sum(1 << v for v in e) for e in E)
    r = k - 1
    match = {}
    def visit(i, m, occ):
        match[m] = occ
        for j in range(i, len(E)):
            if not (occ & masks[j]):
                visit(j + 1, m | (1 << j), occ | masks[j])
    visit(0, 0, 0)
    add = {m: [i for i, mask in enumerate(masks) if not (occ & mask)]
           for m, occ in match.items()}
    degrees = {m: [sum(v in E[i] for i in add[m]) for v in range(n)] for m in match}
    P, C1, high = {}, {}, {L: {} for L in (2, 3, 5)}
    for m, occ in match.items():
        C1[m] = sum((mask & ~occ).bit_count() == 1 for mask in masks)
        assert C1[m] <= D * (n - occ.bit_count())
        P[m] = 0
        for L in high:
            high[L][m] = 0
        for i, e in enumerate(E):
            if not (m & (1 << i)):
                continue
            b = {v: [j for j, f in enumerate(E) if v in f and (masks[j] & occ) == 1 << v] for v in e}
            base = m ^ (1 << i)
            assert all(degrees[base][v] == 1 + len(b[v]) for v in e)
            for I in combinations(e, r):
                good = 0
                for js in product(*(b[v] for v in I)):
                    if any(masks[j] & masks[l] for j, l in combinations(js, 2)):
                        continue
                    good += 1
                    new = base | sum(1 << j for j in js)
                    assert new in match and (masks[i] & ~match[new]).bit_count() == 1
                    removed = [j for j in range(len(E)) if new & (1 << j) and masks[j] & masks[i]]
                    assert set(removed) == set(js)
                    assert (new ^ sum(1 << j for j in removed)) | (1 << i) == m
                P[m] += good
                for L in high:
                    if all(degrees[base][v] >= L for v in e):
                        high[L][m] += good
                        eta = Q(comb(r, 2) * (k-1), L-1)
                        prod = 1
                        for v in I:
                            prod *= len(b[v])
                        assert good >= (1-eta)*prod
    positive_disjoint = False
    for lam in (Q(1,2), Q(1), Q(2), Q(3,2)):
        q = {m: lam**m.bit_count() for m in match}
        expect = lambda f: sum(q[m]*f(m) for m in match)
        assert lam**(r-1)*expect(P.__getitem__) == expect(C1.__getitem__)
        for L in high:
            eta = Q(comb(r, 2) * (k-1), L-1)
            def products(m):
                return sum(__import__('math').prod(degrees[m][v]-1 for v in I)
                           for j in add[m] if all(degrees[m][v]>=L for v in E[j])
                           for I in combinations(E[j], r))
            assert lam * (1-eta)*expect(products) <= expect(high[L].__getitem__)
        for a in (Q(1), Q(3,2), Q(2), Q(5,2)):
            w = {m: {i: __import__('math').prod(a/max(a,degrees[m][v]) for v in E[i]) for i in add[m]} for m in match}
            W = {m: sum(w[m].values()) for m in match}
            R = {m: sum(w[m^(1<<i)][i] for i in range(len(E)) if m&(1<<i)) for m in match}
            Y = {m: lam*W[m]-R[m] for m in match}
            assert expect(Y.__getitem__) == 0
            assert expect(lambda m: (n-k*m.bit_count())*Y[m]) == k*expect(R.__getitem__)
            rhs = Q(0)
            for m in match:
                Wv = [sum(w[m][i] for i in add[m] if v in E[i]) for v in range(n)]
                assert max(Wv) <= a and sum(Wv) == k*W[m]
                assert len(add[m])-W[m] <= sum(max(Q(0),d-a) for d in degrees[m])
                overlap, cross = Q(0), Q(0)
                C = (1+k)**k - 1
                for i, j in product(add[m], repeat=2):
                    if masks[i]&masks[j]:
                        overlap += w[m][i]*w[m][j]
                    else:
                        u = w[m|(1<<j)][i]-w[m][i]
                        v = w[m|(1<<i)][j]-w[m][j]
                        assert 0<=u<=C*w[m][i]/a and 0<=v<=C*w[m][j]/a
                        if u*v:
                            positive_disjoint = True
                            assert any(masks[h]&masks[i] and masks[h]&masks[j] for h in add[m])
                        cross += u*v
                assert overlap <= k*a*W[m]
                assert cross <= C*C*k*k*len(add[m])
                rhs += q[m]*(lam*sum(x*x for x in w[m].values())+lam*lam*(overlap+cross))
            assert expect(lambda m: Y[m]**2) == rhs
    return len(match), positive_disjoint


def cases():
    for k in range(3, 8):
        yield k, [tuple(i*k+j for j in range(k)) for i in range(k)] + [tuple(i*k+j for i in range(k)) for j in range(k)]
    yield 3, [(i,j,i^j) for i in range(1,8) for j in range(i+1,8) if j<(i^j)]
    yield 3, [tuple((i,3+j,6+(i+j)%3)) for i in range(3) for j in range(3)]
    rng = random.Random(2709)
    for k in (3,4,5):
        for _ in range(4):
            n = k*k+1
            E = []
            for _ in range(250):
                e = frozenset(rng.sample(range(n),k))
                if all(len(e&f)<=1 for f in E):
                    E.append(e)
                if len(E)>=12:
                    break
            yield k,E

if __name__ == '__main__':
    total=positive=0
    for k,E in cases():
        m, p = verify(k,E)
        total += m
        positive += p
        print(f'k={k} edges={len(E)} matchings={m} nonzero_cross={p}',flush=True)
    assert positive > 0
    print(f'PASS: {total} matchings, {positive} examples with a nonzero disjoint correction')
