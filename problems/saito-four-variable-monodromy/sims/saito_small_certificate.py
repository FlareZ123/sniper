#!/usr/bin/env python3
"""Integer certificate of maximal-order classification for n <= 6.

The companion proof handles permutation maps analytically and proves the
finite lower-box reduction.  This program enumerates the remaining maps,
all compatible minimal prime-support antichains, and a covering of every
assignment of ordered representative primes by lower boxes.  It checks
nonnegative translated integer coefficients with positive constant, or
certifies the exact exceptional four-vertex hypergraph. No numeric bounds
on denominators or actual exponents are imposed.
"""
from itertools import permutations, product
from collections import Counter
from functools import lru_cache
from math import prod, comb, isqrt
import sys


def prime_list(k):
    out = []
    p = 2
    while len(out) < k:
        if all(p % q for q in out if q <= isqrt(p)):
            out.append(p)
        p += 1
    return out


def certify(n):
    zero = (0,) * n
    one = {zero: 1}
    primes = prime_list(comb(n, n // 2))
    perms = list(permutations(range(n)))

    def add(a, b, scale=1):
        c = a.copy()
        for e, v in b.items():
            c[e] = c.get(e, 0) + scale * v
            if c[e] == 0:
                del c[e]
        return c

    def mul(a, b):
        c = {}
        for e, v in a.items():
            for f, u in b.items():
                g = tuple(x + y for x, y in zip(e, f))
                c[g] = c.get(g, 0) + v * u
        return {e: v for e, v in c.items() if v}

    def var(i):
        return {tuple(int(i == j) for j in range(n)): 1}

    def mp(xs):
        c = one
        for x in xs:
            c = mul(c, x)
        return c

    def weights(f):
        # w_i = numerator_i / denominator_i; denominators are positive
        # for all a_i >= 2. First solve cycles, then their incoming trees.
        ws = {}
        for i in range(n):
            if i in ws:
                continue
            walk = []
            j = i
            while j not in ws and j not in walk:
                walk.append(j)
                j = f[j]
            if j not in ws:
                pos = walk.index(j)
                cy = walk[pos:]
                ell = len(cy)
                den = add(mp(var(z) for z in cy), one, -(-1)**ell)
                for k in range(ell):
                    num = {}
                    for t in range(ell):
                        term = mp(var(cy[(k+u) % ell]) for u in range(t+1, ell))
                        num = add(num, term, (-1)**t)
                    ws[cy[k]] = (num, den)
                walk = walk[:pos]
            for k in reversed(walk):
                p, q = ws[f[k]]
                ws[k] = (add(q, p, -1), mul(var(k), q))
        return [ws[i] for i in range(n)]

    def antichains(candidates, prefix=()):
        for i, e in enumerate(candidates):
            h = prefix + (e,)
            yield h
            yield from antichains([g for g in candidates[i+1:]
                                    if e & g not in (e, g)], h)

    def translate(p, lower):
        out = p
        for i, l in enumerate(lower):
            q = {}
            for e, v in out.items():
                m = e[i]
                for k in range(m + 1):
                    E = e[:i] + (k,) + e[i+1:]
                    q[E] = q.get(E, 0) + v * comb(m, k) * l**(m-k)
            out = {e: v for e, v in q.items() if v}
        return out

    def exceptional(f, H):
        # The three core hyperedges form p-r-s-q, with r -> p, s -> q.
        # Every other hyperedge is disjoint from these four vertices.
        edges = set(H)
        for p, r, s, q in permutations(range(n), 4):
            if f[r] != p or f[s] != q:
                continue
            core = {(1 << p) | (1 << r), (1 << r) | (1 << s),
                    (1 << s) | (1 << q)}
            mask = sum(1 << i for i in (p, r, s, q))
            if core <= edges and all(not (e & mask) for e in edges - core):
                return (p, r, s, q)
        return None

    def conjugate(f, p):
        return tuple(p[f[p.index(i)]] for i in range(n))

    seen = set()
    fs = []
    for f in product(range(n), repeat=n):
        if f in seen:
            continue
        fs.append(f)
        for p in perms:
            seen.add(conjugate(f, p))
    assert len(seen) == n**n
    assert len(fs) == (1, 3, 7, 19, 47, 130)[n-1]
    cnt = Counter()
    zero_types = set()
    for f in fs:
        # Lemma in the proof: all permutation maps have strict positivity.
        if len(set(f)) == n:
            cnt['permutation maps'] += 1
            continue
        cnt['other maps'] += 1
        auts = [p for p in perms if conjugate(f, p) == f]

        def canon(H):
            return min(tuple(sorted(sum(1 << p[i] for i in range(n) if e >> i & 1)
                                    for e in H)) for p in auts)

        Es = [e for e in range(1, 1 << n)
              if all(not (e >> j & 1) or e >> i & 1 for i, j in enumerate(f))]
        ws = weights(f)
        terms = [mp(ws[i][0 if T >> i & 1 else 1] for i in range(n))
                 for T in range(1 << n)]
        for H in antichains(Es):
            if canon(H) != H:
                continue
            cnt['antichains'] += 1
            P = {}
            for T in range(1 << n):
                if not any(T & e == e for e in H):
                    P = add(P, terms[T], (-1)**T.bit_count())
            r = len(H)
            assert r <= len(primes)
            losses = [tuple(t for t, e in enumerate(H)
                            if e >> i & 1 and (j == i or not(e >> j & 1)))
                      for i, j in enumerate(f)]
            passed = []

            @lru_cache(None)
            def evaluate(L):
                cnt['translated boxes'] += 1
                S = translate(P, L)
                if all(v >= 0 for v in S.values()) and S.get(zero, 0) > 0:
                    return True
                return False

            def walk(assigned, left):
                cnt['nodes'] += 1
                k = r - len(left)
                # Any not-yet-assigned prime is at least primes[k]. Reusing
                # that prime at every unassigned edge enlarges the box.
                q = primes[k] if left else 1
                cur = [p if p else q for p in assigned]
                L = tuple(max(2, prod(cur[t] for t in losses[i]) - int(f[i] == i))
                          for i in range(n))
                if any(all(a <= b for a, b in zip(K, L)) for K in passed):
                    cnt['dominated boxes'] += 1
                    return
                if evaluate(L):
                    passed.append(L)
                    cnt['strict boxes'] += 1
                    return
                if not left:
                    # No unproved leaf is allowed. The exceptional
                    # hypergraph factors analytically in the proof.
                    core = exceptional(f, H)
                    assert core is not None, (n, f, H, L, assigned)
                    cnt['exceptional boxes'] += 1
                    zero_types.add((f, H))
                    return
                p = primes[k]
                for j in left:
                    assigned[j] = p
                    walk(assigned, tuple(t for t in left if t != j))
                    assigned[j] = 0

            walk([0] * r, tuple(range(r)))
    print(n, dict(cnt), 'exceptional types', len(zero_types), flush=True)
    return cnt, zero_types


if __name__ == '__main__':
    ns = [int(x) for x in sys.argv[1:]] or list(range(1, 7))
    for n in ns:
        assert 1 <= n <= 6
        certify(n)
    print('PASS: every nonpermutation type covered by strict boxes or the proved exceptional shape')
