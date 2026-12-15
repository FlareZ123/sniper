"""Exact checks for the fixed-ternary-alphabet unique-sum construction."""
from collections import Counter
from itertools import combinations, combinations_with_replacement, product
from random import Random


def linear_spaces(k):
    seen = {frozenset({0})}
    todo = list(seen)
    while todo:
        W = todo.pop()
        for v in range(1 << k):
            if v not in W:
                T = W | frozenset(w ^ v for w in W)
                if T not in seen:
                    seen.add(T)
                    todo.append(T)
    return seen


def affine_vectors(k):
    spaces = {frozenset(x ^ w for w in W)
              for W in linear_spaces(k) for x in range(1 << k)}
    out = {}
    for S in spaces:
        cs = []
        for v in range(1, 1 << k):
            h = sum(1 - 2*((v & x).bit_count() & 1) for x in S)
            assert h in (-len(S), 0, len(S))
            cs.append(h // len(S))
        out[S] = tuple(cs)
    assert len(set(out.values())) == len(out)
    for S, a in out.items():
        if len(S) == 1:
            assert all(x != 0 for x in a)
            continue
        v = next(v for v in range(1, 1 << k)
                 if 0 < sum((v & x).bit_count() & 1 for x in S) < len(S))
        X = frozenset(x for x in S if not ((v & x).bit_count() & 1))
        Y = S - X
        assert len(X) == len(Y)
        assert X in out and Y in out and out[X] != out[Y]
        assert all(y + z == 2*x for x, y, z in zip(a, out[X], out[Y]))
    return list(out.values())


def encoded(A):
    # Digits 0..2; pair-sum digits 0..4, so base five is carry-free.
    return [sum((x + 1)*5**i for i, x in enumerate(a)) for a in A]


def counts(B):
    sums = Counter(a + b for a, b in combinations_with_replacement(B, 2))
    U = sum(c == 1 for c in sums.values())
    D = sum(sums[2*a] == 1 for a in B)
    return D, U - D


def check_products(A, max_t):
    B = encoded(A)
    D, E = counts(B)
    radix = 5**len(A[0])
    for t in range(1, max_t + 1):
        Bt = [sum(x*radix**i for i, x in enumerate(b))
              for b in product(B, repeat=t)]
        assert counts(Bt) == (D**t, t*E*D**(t-1))
    return D, E


def lower_certificate(A):
    A = set(A)
    witnesses = {}
    for y, z in combinations(A, 2):
        s = tuple(a + b for a, b in zip(y, z))
        if all(v % 2 == 0 for v in s):
            x = tuple(v//2 for v in s)
            if x in A:
                witnesses[x] = (y, z)
    D = A - witnesses.keys()
    assert D
    assert len(D) == counts(encoded(A))[0]
    compatible = {x: {d for d in D if all(a == 0 or a == b
                                         for a, b in zip(x, d))} for x in A}
    assert all(compatible.values())

    def certify(x):
        if x in D:
            return {x}
        y, z = witnesses[x]
        if len(compatible[y]) > len(compatible[z]):
            y, z = z, y
        assert not compatible[y] & compatible[z]
        assert compatible[y] | compatible[z] <= compatible[x]
        assert 2*len(compatible[y]) <= len(compatible[x])
        S = certify(y) | {min(compatible[z])}
        assert len(S) <= len(compatible[x]).bit_length()
        return S

    for x in A:
        S = certify(x)
        result = tuple(next(iter(c)) if len(c) == 1 else 0
                       for c in ({d[i] for d in S} for i in range(len(x))))
        assert result == x
    assert len(A) <= len(D)**len(D).bit_length()


def main():
    for k, expected, t in [(1, 3, 4), (2, 11, 3), (3, 51, 1), (4, 307, 1)]:
        A = affine_vectors(k)
        assert len(A) == expected
        D, E = check_products(A, t)
        assert D == 1 << k
        lower_certificate(A)
        print(f"k={k} M={len(A)} D={D} E={E}")
    # The source answer's monotone family, with the tensor argument added.
    mono = list(combinations_with_replacement((-1, 0, 1), 7))
    D, E = check_products(mono, 2)
    assert len(mono) == 36 and D == 8
    assert D**5 < len(mono)**3 and 3**3 < 2**5
    print(f"monotone M={len(mono)} D={D} E={E}")
    base = list(product((-1, 0, 1), repeat=2))
    for mask in range(1, 1 << len(base)):
        lower_certificate([x for i, x in enumerate(base) if mask >> i & 1])
    rng = Random(497878)
    for n in range(3, 6):
        base = list(product((-1, 0, 1), repeat=n))
        for _ in range(500):
            A = rng.sample(base, rng.randint(1, min(len(base), 80)))
            lower_certificate(A)
    print("lower-bound join certificates: 511 exhaustive + 1500 seeded + 4 affine")


if __name__ == '__main__':
    main()
