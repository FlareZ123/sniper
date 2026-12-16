#!/usr/bin/env python3
"""Exact standard-library diagnostics for the even Boolean Catalan theorem.

This verifies the defining tensor identity on every standard basis vector
through n=8 and the explicit noncrossing basis through n=12. The all-n
proof is analytic; these finite checks are not substituted for that proof.
"""

from functools import lru_cache
from math import comb
import json


def upper_zeta(v, n):
    out = list(v)
    for i in range(n):
        bit = 1 << i
        for s in range(1 << n):
            if not s & bit:
                out[s] += out[s | bit]
    return out


def lower_zeta(v, n):
    out = list(v)
    for i in range(n):
        bit = 1 << i
        for s in range(1 << n):
            if s & bit:
                out[s] += out[s ^ bit]
    return out


def m_action(v, n):
    return [a + b for a, b in zip(upper_zeta(v, n), lower_zeta(v, n))]


def k_action(v, n):
    mask = (1 << n) - 1
    out = [0] * (1 << n)
    for s, value in enumerate(v):
        out[mask ^ s] = (-1 if s.bit_count() & 1 else 1) * value
    return out


@lru_cache(maxsize=None)
def noncrossing(vertices):
    if not vertices:
        return ((),)
    result = []
    for j in range(1, len(vertices), 2):
        for inside in noncrossing(vertices[1:j]):
            for outside in noncrossing(vertices[j + 1:]):
                result.append(((vertices[0], vertices[j]),) + inside + outside)
    return tuple(result)


def matching_vector(matching, n):
    v = [0] * (1 << n)
    for choices in range(1 << len(matching)):
        subset, sign = 0, 1
        for q, (i, j) in enumerate(matching):
            if (choices >> q) & 1:
                subset |= 1 << (n - 1 - i)
                sign = -sign
            else:
                subset |= 1 << (n - 1 - j)
        v[subset] = sign
    return v


def main():
    identity_columns = 0
    for n in (2, 4, 6, 8):
        for j in range(1 << n):
            v = [0] * (1 << n)
            v[j] = 1
            lhs = m_action(k_action(m_action(v, n), n), n)
            rhs = [a + 2 * b for a, b in zip(m_action(v, n), k_action(v, n))]
            assert lhs == rhs, ("MKM identity", n, j)
            identity_columns += 1

    rows = []
    for r in range(1, 7):
        n = 2 * r
        matchings = noncrossing(tuple(range(n)))
        expected = comb(n, r) // (r + 1)
        assert len(matchings) == expected
        leads = set()
        for matching in matchings:
            v = matching_vector(matching, n)
            assert upper_zeta(v, n) == v
            assert lower_zeta(v, n) == v
            support = [i for i, x in enumerate(v) if x]
            assert len(support) == 1 << r
            assert all(i.bit_count() == r and abs(v[i]) == 1 for i in support)
            lead = min(support)
            assert v[lead] == 1
            assert lead not in leads
            leads.add(lead)
            height = 0
            for i in range(n):
                height += -1 if (lead >> (n - 1 - i)) & 1 else 1
                assert height >= 0
            assert height == 0
        rows.append({"n": n, "catalan_basis_vectors": expected,
                     "common_fixed_and_distinct_Dyck_leads": True})
    print(json.dumps({"status": "PASS", "identity_columns": identity_columns,
                      "basis_checks": rows}, indent=2))


if __name__ == "__main__":
    main()
