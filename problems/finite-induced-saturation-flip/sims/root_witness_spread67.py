"""Exact diagnostics for A67's minimum-degree root row-pool proof.

These test finite mask identities and abstract function collisions, NOT
existence of a saturated graph or the graph-level theorem in Lean.
"""
from itertools import combinations, product
from collections import Counter


def masks(t):
    return [s << (2*i) for i in range(2*t) for s in (1, 2, 3)]


def check_masks(t):
    ms = masks(t)
    n = 1 << (4*t)
    sums = [a ^ b for a, b in combinations(ms, 2)]
    assert len(set(sums)) == len(sums)
    # Truth tables as integer bitsets; the zero root is absent automatically.
    forms = {s: sum(1 << x for x in range(n) if (s & x).bit_count() & 1)
             for s in set(sums) | set(ms)}
    assert all(v.bit_count() == n//2 for v in forms.values())
    for a, b in combinations(sums, 2):
        assert (forms[a] & forms[b]).bit_count() == n//4
    triples = 0
    for a, b, c in combinations(sums, 3):
        av, bv, cv = forms[a], forms[b], forms[c]
        expected = 0 if a ^ b ^ c == 0 else n//8
        assert (av & ~bv & ~cv).bit_count() == expected
        assert (bv & ~av & ~cv).bit_count() == expected
        assert (cv & ~av & ~bv).bit_count() == expected
        triples += 1
    fours = 0
    for quad in combinations(ms, 4):
        a,b,c,d = quad
        assert a ^ b ^ c ^ d
        v = [forms[s] for s in quad]
        # At each row, sum of pairwise differences is K*(4-K).
        # Parity indicator is XOR of the four incidence bits.
        s = sum((x ^ y).bit_count() for x, y in combinations(v, 2))
        odd = (v[0] ^ v[1] ^ v[2] ^ v[3]).bit_count()
        assert s == 3*n and odd == n//2
        assert (s-odd)//2 == 5*n//4
        if t == 2:
            direct = sum(min(k, 4-k) for k in (
                sum((s & x).bit_count() & 1 for s in quad)
                for x in range(n)))
            assert direct == 5*n//4
        fours += 1
    print(f"t={t}: {len(sums)} injective pair sums, {triples} triples, {fours} four-mask checks")


def check_maps(q, missing):
    m = 2*q-2
    s = frozenset(range(m))
    z = frozenset(range(m-missing))
    qs = list(map(frozenset, combinations(s, q)))
    # Only the reference q-set must be contained in the function domain Z.
    maps = overlaps = 0
    for vals in product(*(tuple(s-{x}) for x in sorted(z))):
        w = dict(zip(sorted(z), vals))
        es = {frozenset((i,j)) for i,j in w.items()}
        adj = {i: {j for j in s if frozenset((i,j)) in es} for i in s}
        for t in qs:
            assert any(a in adj[b] or adj[a] & adj[b]
                       for a,b in combinations(t,2))
        ind = [t for t in qs if not any(e <= t for e in es)]
        for t in ind:
            if not t <= z:
                continue
            assert len({w[i] for i in t}) <= q-2
            for u in ind:
                a = t & u
                assert len({w[i] for i in a}) <= len(a)-2
                cnt = Counter(w[i] for i in a)
                assert sum(k*(k-1)//2 for k in cnt.values()) >= 2
                overlaps += 1
        maps += 1
    print(f"q={q}, missing={missing}: {maps} functions, {overlaps} independent overlaps")


def main():
    for t in (2,3):
        check_masks(t)
    for t in range(4,21):
        ms = masks(t)
        sums = [a ^ b for a,b in combinations(ms,2)]
        assert len(set(sums)) == len(sums)
    for q in (3,4):
        for missing in (0,1):
            check_maps(q,missing)
    print("All scoped exact diagnostics passed.")


if __name__ == "__main__":
    main()
