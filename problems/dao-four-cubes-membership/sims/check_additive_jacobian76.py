#!/usr/bin/env python3
"""Exact local scalar envelope for pairwise-coprime common septics.
Checks all relaxed local profiles under the true degree caps.
The geometric determinant bound is proved analytically, not inferred here.
"""
from itertools import product
from collections import Counter

def patterns(w, pmax):
    pos = [i for i in range(4) if w[i] > 0]
    if not pos:
        yield (), 0
        for p in range(1, pmax + 1):
            yield (p,), p - 1
        for p, q in product(range(1, pmax + 1), repeat=2):
            yield (p, q), p + q - 1
    elif len(pos) == 1:
        yield (), w[pos[0]] - 1
    else:
        u, v = (w[i] for i in pos)
        ps = [min(u, v)] if u != v else range(u, pmax + 1)
        for p in ps:
            if p <= pmax:
                yield (p,), max(u, v) + p - 1

def main():
    cnt = Counter()
    equal = Counter()
    for a in range(8):
        for ell in product(range(5), repeat=4):
            if min(ell) != 0:
                continue
            k = min(3*a + ell[0], *ell[1:])
            w = (3*a+ell[0]-k, *(e-k for e in ell[1:]))
            if sum(x == 0 for x in w) < 2:
                continue
            external = a == 0 and not any(ell)
            npos = sum(x > 0 for x in w)
            for ps, jb in patterns(w, 25-k):
                d = sum(p-1 for p in ps)
                sig = sum(p == 1 for p in ps)
                h = sum(max(p-2, 0) for p in ps)
                assert 2*d == sum(ps)-sig+h
                assert jb >= d
                if external:
                    assert k == 0
                    cnt['external-relaxed'] += 1
                    continue
                lam = 2*(jb-d)-4*a+2*k-sig
                assert lam >= 0, (a, ell, k, w, ps, jb, lam)
                cnt[f'internal-{npos}-positive'] += 1
                if k == 0 and lam == 0:
                    pure_A = a == 1 and not any(ell)
                    pure_L = a == 0 and sum(ell) == 1
                    assert pure_A or pure_L, (a, ell, w, ps, jb)
                    equal['pure-A' if pure_A else 'pure-L'] += 1
                if npos == 2 and a and w[0] > 0:
                    assert lam >= 1
                if npos == 2 and a == 0:
                    assert lam >= max(1, sum(ell)-1)
    print('Exact profiles:', sum(cnt.values()), dict(sorted(cnt.items())))
    print('Zero-slack primitive profiles:', dict(equal))
    print('PASS: additive local cost, global degree identity, equality rigidity')

if __name__ == '__main__':
    main()
