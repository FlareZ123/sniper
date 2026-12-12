#!/usr/bin/env python3
"""Exact small binary quadratic-relation census and hom transform checks.

No third-party packages. A relation tensor is a symmetric binary matrix,
packed in the upper triangular positions (i,j), i<=j. A subspace is the
sorted tuple of all its vectors; this avoids RREF-convention dependencies.
"""
from collections import Counter
from functools import lru_cache
from itertools import product


def span(vs):
    out = {0}
    for v in vs:
        if v not in out:
            out |= {w ^ v for w in out}
    return tuple(sorted(out))


def basis(S):
    B, T = [], {0}
    for v in S:
        if v not in T:
            B.append(v)
            T |= {w ^ v for w in T}
    return tuple(B)


def dim(S):
    return len(S).bit_length() - 1


@lru_cache(None)
def subspaces(n):
    level = {(0,)}
    ans = list(level)
    for _ in range(n):
        level = {tuple(sorted(set(S) | {v ^ w for w in S}))
                 for S in level for v in range(1, 1 << n) if v not in S}
        ans.extend(sorted(level))
    return tuple(ans)


@lru_cache(None)
def pairs(n):
    return tuple((i, j) for i in range(n) for j in range(i, n))


def quad(v, n):
    return sum(1 << k for k, (i, j) in enumerate(pairs(n))
               if (v >> i & 1) and (v >> j & 1))


def polar(v, w, n):
    return quad(v ^ w, n) ^ quad(v, n) ^ quad(w, n)


def lin(v, cols):
    ans = 0
    for i, c in enumerate(cols):
        if v >> i & 1:
            ans ^= c
    return ans


def gamma_cols(cols, n):
    return tuple(quad(cols[i], n) if i == j else polar(cols[i], cols[j], n)
                 for i, j in pairs(len(cols)))


def gamma_image(K, cols, n):
    return span(lin(v, gamma_cols(cols, n)) for v in basis(K))


def gamma_space(S, n):
    B = basis(S)
    return span(gamma_cols(B, n))


def support(K, n):
    cols = []
    for t in basis(K):
        C = [0] * n
        for k, (i, j) in enumerate(pairs(n)):
            if t >> k & 1:
                C[i] ^= 1 << j
                if i != j:
                    C[j] ^= 1 << i
        cols.extend(C)
    return span(cols)


@lru_cache(None)
def gl(n):
    maps = [()]
    for _ in range(n):
        maps = [C + (v,) for C in maps for v in range(1, 1 << n)
                if v not in span(C)]
    return tuple(maps)


@lru_cache(None)
def gl_gamma(n):
    return tuple(gamma_cols(C, n) for C in gl(n))


def orbit(K, n):
    return {tuple(sorted(lin(v, T) for v in K)) for T in gl_gamma(n)}


def decomposable(K, n):
    for S in subspaces(n):
        if len(S) in (1, 1 << n):
            continue
        for T in subspaces(n):
            if len(S) * len(T) != 1 << n or len(set(S) & set(T)) != 1:
                continue
            KS = set(K) & set(gamma_space(S, n))
            KT = set(K) & set(gamma_space(T, n))
            if len(KS) * len(KT) == len(K):
                return True
    return False


def census(n):
    all_K = set(subspaces(len(pairs(n))))
    full = {K for K in all_K if len(support(K, n)) == 1 << n}
    todo, reps = set(full), []
    while todo:
        K = min(todo)
        O = orbit(K, n)
        assert O <= full and K == min(O)
        todo -= O
        assert len(gl(n)) % len(O) == 0
        a = len(gl(n)) // len(O)
        reps.append((K, a, not decomposable(K, n)))
    counts = Counter(a for _, a, ind in reps if ind)
    return reps, len(all_K), len(full), counts


def coordinates(v, B):
    for u in range(1 << len(B)):
        if lin(u, B) == v:
            return u
    raise ValueError('vector not in span')


def induced(K, T, n):
    B = basis(T)
    cols = gamma_cols(B, n)
    inter = set(K) & set(span(cols))
    return tuple(sorted(coordinates(v, cols) for v in inter))


def hom_linear(K, a, J, d):
    return sum(set(gamma_image(K, C, d)) <= set(J)
               for C in product(range(1 << d), repeat=a))


def hom_by_support(K, a, J, d):
    # Partition by the kernel L of a linear map, then the image of the
    # contraction support of the quotient relation tensor.
    x, total = 1 << d, 0
    for L in subspaces(a):
        B, T = [], list(basis(L))
        for v in range(1, 1 << a):
            if v not in span(T):
                T.append(v)
                B.append(v)
        e = len(B)
        quotient_cols = tuple(coordinates(1 << i, T) >> dim(L) for i in range(a))
        KL = gamma_image(K, quotient_cols, e)
        S = support(KL, e)
        b = dim(S)
        KS = induced(KL, S, e)
        extensions = 1
        for j in range(b, e):
            extensions *= x - (1 << j)
        if not extensions:
            continue
        for Tgt in subspaces(d):
            if dim(Tgt) != b:
                continue
            JT = induced(J, Tgt, d)
            if len(support(JT, b)) != 1 << b:
                continue
            iso = sum(set(gamma_image(KS, C, b)) <= set(JT) for C in gl(b))
            total += extensions * iso
    return total


def group_law(v, w, n):
    # Upper-triangular normal-form cocycle; square and polarization tested.
    return sum(1 << k for k, (i, j) in enumerate(pairs(n))
               if (v >> j & 1) and (w >> i & 1))


def check_cocycle():
    checks = 0
    for n in range(1, 5):
        for v, w, u in product(range(1 << n), repeat=3):
            assert group_law(v, v, n) == quad(v, n)
            assert group_law(v, w, n) ^ group_law(w, v, n) == polar(v, w, n)
            assert group_law(v, w, n) ^ group_law(v ^ w, u, n) == \
                   group_law(w, u, n) ^ group_law(v, w ^ u, n)
            checks += 1
    return checks


def main():
    for n in (1, 2, 3):
        reps, total, full, cnt = census(n)
        print(f'dim={n} spaces={total} full={full} full_types={len(reps)} '
              f'indecomp={sum(cnt.values())} aut_distribution={dict(sorted(cnt.items()))}')
        if n == 1:
            assert cnt == Counter({1: 1})
        if n == 2:
            assert cnt == Counter({2: 2, 6: 3})
    checks = 0
    for a in range(3):
        for d in range(3):
            for K in subspaces(len(pairs(a))):
                for J in subspaces(len(pairs(d))):
                    assert hom_linear(K, a, J, d) == hom_by_support(K, a, J, d)
                    checks += 1
    print(f'hom-transform literal checks={checks}; cocycle checks={check_cocycle()}')


if __name__ == '__main__':
    main()
