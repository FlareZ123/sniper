"""Exact regression for the arbitrary-delay four-interval classification.

No finite-prefix acceptance is used. Negative cases are checked at the
analytically prescribed coefficient; positive cases use formal state identities.
Python 3 standard library only.
"""

from collections import Counter
from functools import lru_cache


def clean(p):
    return {i: a for i, a in p.items() if a}


def add(*polys):
    out = Counter()
    for p in polys:
        out.update(p)
    return clean(out)


def mul(a, b):
    out = Counter()
    for i, x in a.items():
        for j, y in b.items():
            out[i + j] += x * y
    return clean(out)


def dilate(p, L):
    return {L * i: a for i, a in p.items()}


def quotient(L, e, r):
    return {
        0: 1, L: 1, e: -1, e + L: -1,
        2 * e: 1, 2 * e + L: 1,
        e - L + r: 1, e + r: 1, e + L + r: 1,
    }


def cantor(n, L):
    if n < 0 or n % L:
        return 0
    n //= L
    while n:
        n, d = divmod(n, L)
        if d > 1:
            return 0
    return 1


def pure_power(n, L):
    if n < 1:
        return False
    while n > 1 and n % L == 0:
        n //= L
    return n == 1


def negative_witness(L, e):
    if not cantor(e, L):
        return e
    if not cantor(e + L, L):
        return e + L
    if pure_power(e, L):
        return None
    t = 1
    q = e
    while q % L == 0:
        q //= L
        t *= L
    assert q % L == 1 and t >= L * L and t < e
    return e + t


def coefficient(U, L, n):
    # Independent recursive digit expansion, without the Cantor truncation.
    rows = [[] for _ in range(L)]
    for j, a in U.items():
        q, r = divmod(j, L)
        rows[r].append((q, a))

    @lru_cache(None)
    def b(k):
        if k < 0:
            return 0
        if k == 0:
            return 1
        q, r = divmod(k, L)
        return sum(a * b(q - j) for j, a in rows[r] if j <= q)

    return b(n)


def check_positive_states(L, h, r):
    e = L ** (h + 1)
    N = e - L + r
    U = quotient(L, e, r)
    f = [{0: 1, L ** (i + 1): -1, 2 * L ** (i + 1): 1}
         for i in range(h + 1)]
    products = []
    for S in range(1 << h):
        P = {0: 1}
        for i in range(h):
            if S & (1 << i):
                P = mul(P, f[i])
        products.append(P)
    for S, P in enumerate(products):
        if S & 1:
            R = {0: 1, 3 * L: 1}
            T = {N: 1, N + 2 * L: 1, N + 4 * L: 1}
        else:
            R = {0: 1, L: 1}
            T = {N: 1, N + L: 1, N + 2 * L: 1}
        shifted = S >> 1
        with_top = shifted | (1 << (h - 1))
        left = mul(P, U)
        right = add(mul(R, dilate(products[with_top], L)),
                    mul(T, dilate(products[shifted], L)))
        assert left == right, (L, h, r, S)
    return len(products)


def main():
    negative_cases = 0
    masks = 0
    power_delays = 0
    state_identities = 0
    rigidity_parameters = 0
    signed_binary_realizations = 0
    for L in range(3, 21):
        for e in range(3 * L, 4 * L * L + 1):
            n = negative_witness(L, e)
            if n is None:
                assert pure_power(e, L)
                power_delays += 1
            else:
                assert not pure_power(e, L) and n < 2 * e
            for r in range(1, L):
                U = quotient(L, e, r)
                # Direct mask multiplication is separate from the interval proof.
                p = mul(U, dict.fromkeys(range(L), 1))
                assert set(p.values()) == {1}
                assert len(p) == 5 * L and max(p) == 2 * e + 2 * L - 1
                masks += 1
                if n is not None:
                    assert coefficient(U, L, n) == -1, (L, e, r, n)
                    negative_cases += 1
        for h in range(1, 5):
            for r in range(1, L):
                state_identities += check_positive_states(L, h, r)

    # Large separated scales, beyond the contiguous small-delay sweep.
    for L in range(3, 31):
        for exponents in [(2, 4), (3, 7), (2, 3, 8), (2, 5, 9)]:
            e = sum(L ** k for k in exponents)
            n = negative_witness(L, e)
            assert n == e + L ** min(exponents)
            for r in {1, L // 2, L - 1}:
                assert coefficient(quotient(L, e, r), L, n) == -1
                negative_cases += 1
    # The general two-branch architecture: combine coincident monomials
    # before checking signs, so endpoint cancellations are handled exactly.
    for L in range(3, 9):
        A = dict.fromkeys(range(L), 1)
        for a in range(1, L + 3):
            for e in range(3 * a, 3 * a + 3):
                base = mul({0: 1, a: 1}, {0: 1, e: -1, 2 * e: 1})
                for N in range(1, 2 * e + a + 1):
                    U = add(base, {N: 1, N + a: 1, N + 2 * a: 1})
                    p = mul(A, U)
                    actual = (min(U.values()) < 0 and set(p.values()) == {1})
                    predicted = (a == L and e - L < N < e)
                    assert actual == predicted, (L, a, e, N)
                    rigidity_parameters += 1
                    signed_binary_realizations += actual
    print({"negative_witnesses": negative_cases,
           "binary_masks": masks,
           "pure_power_delay_controls": power_delays,
           "positive_state_polynomial_identities": state_identities,
           "general_architecture_parameters": rigidity_parameters,
           "signed_binary_realizations": signed_binary_realizations,
           "result": "PASS"})


if __name__ == "__main__":
    main()
