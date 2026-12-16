"""Exact regression for the balanced seven-row central-gap classification.

Python standard library only. Accepted cases use invariant-cone identities;
excluded cases use the original signed coefficient recurrence at exact witnesses.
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


def section(p, r, L):
    return {(i-r)//L: a for i, a in p.items() if i % L == r}


def quotient(L, r, s):
    e = L * L
    return {0: 1, L: 1, 2*L: 1, e: -1,
            2*e-2*L: 1, 2*e-L: 1, 2*e: 1,
            e-L+r: 1, e+s: 1}


def coefficient(U, L, n):
    rows = [list(section(U, r, L).items()) for r in range(L)]

    @lru_cache(None)
    def b(k):
        if k < 0:
            return 0
        if k == 0:
            return 1
        q, r = divmod(k, L)
        return sum(a * b(q-j) for j, a in rows[r] if j <= q)

    return b(n)


def witness(L, r, s):
    d = r - s
    if d in (0, 2):
        return None
    if d >= 3:
        return L**3 + r*L
    assert d == 1
    if s <= L-4:
        return L**4 + r*L*L
    if s == L-3:
        return L**4 + 2*L**3 - L*L
    assert s == L-2
    return 3*L**4 + 2*L**3


def cone_check(U, L):
    # Directly extract transitions, then verify the stated nonnegative
    # decomposition. No iterated numerical coefficient horizon is used.
    f = {0: 1, 1: -1, 2: 1}
    S = section(U, 0, L)
    Q = mul(f, S)
    checks = 0
    for P in [{0: 1}, S, Q]:
        UP = mul(U, P)
        for j in range(L):
            sigma = section(P, j, L)
            assert sigma == f or all(a >= 0 for a in sigma.values())
            actual = section(UP, j, L)
            first = mul(S, sigma)
            remainder = add(actual, {i: -a for i, a in first.items()})
            assert all(a >= 0 for a in remainder.values()), (L, U, P, j)
            checks += 1
    return checks


def main():
    masks = positive = negative = transitions = 0
    by_case = Counter()
    for L in range(8, 41):
        accepted_at_L = 0
        for r in range(1, L):
            for s in range(1, r+1):
                U = quotient(L, r, s)
                p = mul(U, dict.fromkeys(range(L), 1))
                assert set(p.values()) == {1}
                assert len(p) == 7*L and max(p) == 2*L*L+L-1
                masks += 1
                n = witness(L, r, s)
                if n is None:
                    transitions += cone_check(U, L)
                    positive += 1
                    accepted_at_L += 1
                else:
                    assert coefficient(U, L, n) == -1, (L, r, s, n)
                    negative += 1
                    if r-s >= 3:
                        by_case['gap_at_least_three'] += 1
                    elif s <= L-4:
                        by_case['gap_one_interior'] += 1
                    elif s == L-3:
                        by_case['gap_one_upper_first'] += 1
                    else:
                        by_case['gap_one_upper_second'] += 1
        assert accepted_at_L == 2*L-4
    print({'binary_masks': masks, 'accepted_masks': positive,
           'negative_witnesses': negative,
           'cone_generator_transitions': transitions,
           'negative_cases': dict(by_case), 'result': 'PASS'})


if __name__ == '__main__':
    main()
